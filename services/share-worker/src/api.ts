const API_HEADERS: Record<string, string> = {
  'Cache-Control': 'no-store',
  'X-Content-Type-Options': 'nosniff',
  'Content-Security-Policy': "default-src 'none'; frame-ancestors 'none'; sandbox",
  'Cross-Origin-Resource-Policy': 'same-origin',
  'Referrer-Policy': 'no-referrer',
  'X-Robots-Tag': 'noindex',
};

/** A coarse class for a runtime failure that is safe to log; never the exception text. */
export function failureCategory(cause: unknown): 'overloaded' | 'transient' | 'remote' | 'runtime' {
  const failure = cause as { overloaded?: unknown; retryable?: unknown; remote?: unknown } | null;
  return failure?.overloaded === true ? 'overloaded'
    : failure?.retryable === true ? 'transient' : failure?.remote === true ? 'remote' : 'runtime';
}

export function json(status: number, body: unknown, extra: Record<string, string> = {}): Response {
  return jsonText(status, JSON.stringify(body), extra);
}

/** A JSON document that has already been encoded, such as a signed card. */
export function jsonText(status: number, text: string, extra: Record<string, string> = {}): Response {
  return new Response(text, {
    status,
    headers: { ...API_HEADERS, 'Content-Type': 'application/json; charset=utf-8', ...extra },
  });
}

/** The body, or null once it grows past [limit]. */
export async function readCapped(request: Request, limit: number): Promise<Uint8Array | null> {
  if (!request.body) return new Uint8Array(0);
  const reader = request.body.getReader();
  const chunks: Uint8Array[] = [];
  let total = 0;
  for (;;) {
    const { done, value } = await reader.read();
    if (done) break;
    total += value.byteLength;
    if (total > limit) {
      await reader.cancel().catch(() => {});
      return null;
    }
    chunks.push(value);
  }
  const out = new Uint8Array(total);
  let at = 0;
  for (const c of chunks) {
    out.set(c, at);
    at += c.byteLength;
  }
  return out;
}

/** A body whose length is already known, read straight into one buffer: a
 *  large upload is held once, not as chunks plus their concatenation. Longer
 *  than [size]: null. Not finished within [withinMs]: 'timeout'. Shorter: the
 *  bytes that came. */
export async function readExactly(request: Request, size: number, withinMs: number): Promise<Uint8Array | null | 'timeout'> {
  const out = new Uint8Array(size);
  if (!request.body) return out.subarray(0, 0);
  const reader = request.body.getReader();
  const copy = async (): Promise<Uint8Array | null> => {
    let at = 0;
    for (;;) {
      const { done, value } = await reader.read();
      if (done) return out.subarray(0, at);
      if (value.byteLength > size - at) {
        await reader.cancel().catch(() => {});
        return null;
      }
      out.set(value, at);
      at += value.byteLength;
    }
  };
  // One race for the whole copy: racing each read would keep every chunk
  // reachable from the deadline promise until the end.
  let timer: ReturnType<typeof setTimeout> | undefined;
  const late = new Promise<'timeout'>(resolve => { timer = setTimeout(() => resolve('timeout'), withinMs); });
  try {
    const result = await Promise.race([copy(), late]);
    if (result === 'timeout') await reader.cancel().catch(() => {});
    return result;
  } finally { if (timer !== undefined) clearTimeout(timer); }
}
