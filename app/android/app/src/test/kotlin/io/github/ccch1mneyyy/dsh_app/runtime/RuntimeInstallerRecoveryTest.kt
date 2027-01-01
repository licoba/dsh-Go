package io.github.ccch1mneyyy.dsh_app.runtime

import android.content.ContextWrapper
import java.io.File
import java.io.IOException
import java.nio.file.Files
import org.json.JSONArray
import org.json.JSONObject
import org.junit.After
import org.junit.Assert.*
import org.junit.Test

class RuntimeInstallerRecoveryTest {
    private val files = Files.createTempDirectory("installer-recovery").toFile()
    private val base = File(files, "runtime")
    private val directories = setOf("opt/dsh", "opt/node", "opt/dsh-go", "etc/dsh-app", "usr/local/lib/node_modules/pnpm")
    private val spec = EngineUpgradeSpec("a".repeat(64), "24.04.5", ENGINE_PATHS)
    private class SpaceCheckReached : AssertionError("archive-space reservation reached")
    private val spaceCheck = SpaceCheckReached()
    // Observe the real installer's archive reservation without pretending to fill a disk.
    private val spaceFiles = object : File(files.path) {
        override fun getUsableSpace(): Long = throw spaceCheck
    }
    private val context = object : ContextWrapper(null) {
        override fun getFilesDir(): File = spaceFiles
    }

    @After fun cleanup() { files.deleteRecursively() }

    private fun write(path: String, text: String) {
        val file = File(base, path)
        file.parentFile!!.mkdirs()
        file.writeText(text)
    }

    private fun tree(name: String, version: String) {
        for (path in ENGINE_PATHS) {
            write("$name/$path" + if (path in directories) "/version" else "", version)
        }
    }

    private fun installed(version: String) {
        base.deleteRecursively()
        tree("rootfs", version)
        write("rootfs.version", version)
        write("rootfs/root/workspace/notes.txt", "user notes")
    }

    private fun interruptUpgrade(version: String, step: String) {
        tree("staging", version)
        val interrupted = IOException("interrupted at $step")
        assertSame(interrupted, assertThrows(IOException::class.java) {
            EngineUpgrade(base, sync = {}, afterStep = { if (it == step) throw interrupted })
                .activate(version, spec)
        })
    }

    private fun installer(version: String, metadata: JSONObject = JSONObject()) = RuntimeInstaller(
        context, RuntimeManifest.fromJson(metadata.put("runtimeVersion", version)
            .put("rootfs", "rootfs-arm64-v8a.tar.xz")), onLog = {}, sync = {},
    )

    private fun expectArchiveReservation(version: String) {
        assertSame(spaceCheck, assertThrows(SpaceCheckReached::class.java) {
            installer(version).install { _, _ -> }
        })
    }

    @Test fun compatibleGuestKeepsItsActualVersionAcrossApkUpdates() {
        installed("old")
        val upgrade = JSONObject().put("schema", 1).put("baseId", spec.baseId)
            .put("ubuntuVersion", spec.ubuntuVersion).put("paths", JSONArray(ENGINE_PATHS))
        val previous = JSONObject().put("abi", "arm64-v8a").put("upgrade", upgrade)
            .put("runtimeVersion", "old").put("dshVersion", "0.3.0-rc.2")
            .put("nodeVersion", "24.22.1").put("prootVersion", "5.1.106.106")
        write("rootfs/etc/dsh-app/runtime.json", previous.toString())
        for (path in listOf("opt/node/bin/node", "opt/dsh/node_modules/@deepseek-ai/dsh/lib/bin.js",
            "etc/dsh-app/dsh-web.patch.yml")) write("rootfs/$path", "present")
        val bundled = JSONObject(previous.toString()).put("forkCompatibilityEpoch", 1)
            .put("prootVersion", "5.1.107.107").put("nodeVersion", "24.23.0").put("dshVersion", "0.3.1")
        val current = installer("new", bundled)
        assertTrue(current.isCurrent())
        assertEquals("old", current.installedVersion())
        assertEquals("user notes", File(base, "rootfs/root/workspace/notes.txt").readText())

        for ((key, changed) in listOf("dshVersion" to "0.4.0", "nodeVersion" to "25.0.0",
            "abi" to "x86_64", "forkCompatibilityEpoch" to 2)) {
            assertFalse(key, installer("new", JSONObject(bundled.toString()).put(key, changed)).isCurrent())
        }
        val otherBase = JSONObject(bundled.toString())
        otherBase.getJSONObject("upgrade").put("baseId", "b".repeat(64))
        assertFalse(installer("new", otherBase).isCurrent())

        val node = "rootfs/opt/node/bin/node"
        assertTrue(File(base, node).delete())
        assertFalse(current.isCurrent())
        write(node, "present")
        interruptUpgrade("earlier-apk", "journal")
        assertFalse(current.isCurrent())
    }

    @Test fun incompleteLegacySwapBlocksBeforeDiscardingStagingOrReadingAnotherArchive() {
        installed("old")
        write("staging/opt/dsh/version", "extracted")
        write("home.carry/workspace/notes.txt", "carried notes")
        repeat(2) {
            val failure = assertThrows(RuntimeUpgradeBlocked::class.java) {
                installer("new").install { _, _ -> fail("must not start extraction") }
            }
            assertEquals("runtime_upgrade_blocked:legacy_interrupted", failure.message)
            assertEquals("extracted", File(base, "staging/opt/dsh/version").readText())
            assertEquals("carried notes", File(base, "home.carry/workspace/notes.txt").readText())
            assertEquals("user notes", File(base, "rootfs/root/workspace/notes.txt").readText())
        }
    }

    @Test fun committedLegacySwapReservesSpaceWithoutDeletingTheRetiredTreeDuringPreflight() {
        installed("old")
        write("rootfs/etc/dsh-app/runtime.json", JSONObject().put("runtimeVersion", "old").toString())
        write("rootfs.old/usr/bin/retired-tool", "retired user tool")
        expectArchiveReservation("new")
        assertEquals("retired user tool", File(base, "rootfs.old/usr/bin/retired-tool").readText())
    }

    @Test fun aPublishedJournalForThisApkFinishesWithoutReservingAnotherArchive() {
        for (step in listOf("journal", "marker")) {
            installed("old")
            interruptUpgrade("new", step)
            val installer = installer("new")
            assertFalse(installer.isCurrent())
            installer.install { _, _ -> }
            assertTrue(installer.isCurrent())
            assertEquals("new", File(base, "rootfs/opt/dsh/version").readText())
            assertEquals("user notes", File(base, "rootfs/root/workspace/notes.txt").readText())
            for (path in listOf("engine.upgrade", "engine.done", "staging")) {
                assertFalse("leftover $path after $step", File(base, path).exists())
            }
        }
    }

    @Test fun sameVersionRepairWithoutAJournalStillReservesAnArchive() {
        installed("new")
        expectArchiveReservation("new")
    }

    @Test fun unpublishedPreparationDoesNotSkipSameVersionRepair() {
        installed("new")
        interruptUpgrade("new", "prepared")
        expectArchiveReservation("new")
    }

    @Test fun aJournalFromAnEarlierApkStillNeedsTheCurrentArchive() {
        installed("old")
        interruptUpgrade("previous", "journal")
        expectArchiveReservation("new")
        assertEquals("previous", File(base, "rootfs.version").readText())
        assertFalse(File(base, "engine.upgrade").exists())
    }
}
