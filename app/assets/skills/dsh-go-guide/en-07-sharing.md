# Sharing and replay

Share a chat as a link, an image, a file or text. Chat files and links you receive replay in the app, and you can pick up the conversation from there.

## Share

In the row under an AI reply, tap:

<!-- nav: commonShare -->
`Share`

Touching and holding a chat in the chat list, or choosing **Share** in a delivered file's menu, opens the same panel. From the chat list, it starts at **Entire chat**.

1. Choose what to share: **This reply**, **Selected** messages or the **Entire chat**. For selected messages, tap **Edit** to add or remove; touch, hold and drag to pick a run at once.
2. Choose what to include: **Thinking**, **Tool calls** and **Images** (all on by default). This one setting applies to every option below; the preview card updates, and the line under it shows the message count and that secrets are hidden.
3. Choose how to share: **Link**, **Image**, **File** or **Text**.

### Chat recap

Choose **Entire chat**, then tap **Recap** beside the message count. The recap uses only messages loaded when you open it. It shows the message count, the time span when available, and excerpts from the first prompt and latest reply. If older messages are still loading, reopen the recap after they arrive.

With **Tool calls** on, the recap counts tool calls, shell calls, successful write and edit calls, and failed calls. These counts don’t tell you how many files changed or whether the task succeeded. The app builds the recap locally, applies the usual redaction rules and leaves out reasoning, attachments, tool arguments and outputs. Review the excerpts before saving or sharing the preview as a Markdown file.

### Image

Pick a template and whether to show the **Question** and **Model and steps**, then **Save image** or **Share**.

### File

Choose a **Chat file** (`.dshgo`, to replay and continue in DSH Go), a **Web page** (opens in any browser, even offline) or Markdown (plain text, readable anywhere). **Preview** it if you like, then **Save** (to Download/DSH-Go) or **Share**.

### Text

With **This reply**, sends the reply as written; with selected messages or the entire chat, sends a Markdown transcript.

Links and files can be up to 4 MB; select less if it's over.

Sharing always masks keys, tokens and passwords in URLs, and replaces your user name in home folders with `~`, the same way for every option. Anyone with the link, image, file or text can see what's in it. Stopping sharing doesn't remove copies people already saved. Pictures a reply refers to are drawn only in an image; files, web pages and links show their alt text.

## Replay and continue

Open a `.dshgo` file or DSH Go share link with DSH Go to replay it:

- It plays automatically. Pause, drag the progress bar, and switch between 1×, 2× and 4×. When it ends, tap **Replay**.
- Tap **Full chat** to see the whole conversation at once.
- Tap **Continue chat** to start a new chat with this replay attached as a Markdown transcript (one summary line per tool call, without thinking or tool output) and a line ready in the composer. Check it, then send. Files and tool state from the original chat aren't restored.

**Continue chat** isn't shown in the preview of your own share. If the current DSH Remote host does not support file uploads, the transcript is dropped. Otherwise it is uploaded to the current workspace when you send, subject to the normal attachment limit and the host's actual limits.
