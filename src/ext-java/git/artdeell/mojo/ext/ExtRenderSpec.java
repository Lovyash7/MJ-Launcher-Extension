package git.artdeell.mojo.ext;

import android.content.Context;
import git.artdeell.mojo.game.renderer.impl.GLESRenderSpec;
import git.artdeell.mojoexec.MojoExec;
import java.io.File;
import java.util.Map;

/**
 * Plugin renderer. Extends Mojo's GLESRenderSpec so it is loaded exactly like OpenLTW:
 * Mojo's GLES provider supplies LIBGL_EGL / LIBGL_GLES (the system drivers) and the namespace setup.
 */
public class ExtRenderSpec extends GLESRenderSpec {
    private final ExtRenderers.Info info;

    public ExtRenderSpec(ExtRenderers.Info info) {
        this.info = info;
    }

    public boolean compatibleDevice(Context c) {
        return ExtRenderers.fileExists(info, info.glLib) || ExtRenderers.fileExists(info, info.eglLib);
    }

    public int displayName() {
        return 0;
    }

    /** The library Mojo hands to its EGL loader: the plugin's EGL library (same file as GL for most plugins). */
    public String library() {
        String mode = "auto";
        try {
            mode = ExtRenderers.prefs().getString("lib_" + info.id, "auto");
        } catch (Throwable ignored) {
        }
        boolean eglOk = ExtRenderers.fileExists(info, info.eglLib) && !"libEGL.so".equals(info.eglLib);
        boolean glOk = ExtRenderers.fileExists(info, info.glLib);
        if ("gl".equals(mode) && glOk) return info.glLib;
        if ("egl".equals(mode) && eglOk) return info.eglLib;
        if (eglOk) return info.eglLib;
        return glOk ? info.glLib : info.eglLib;
    }

    private String abs(String lib) {
        return new File(info.libDir, lib).getAbsolutePath();
    }

    /** Mojo's loader could not find the plugin library by bare name (log: "library not found"), so try the full path first. */
    public boolean setupRenderer() {
        String name = library();
        int v = glesVersion();
        android.util.Log.i("ExtRenderSpec", "loading " + abs(name) + " (GLES " + v + ")");
        if (MojoExec.prepareEgl(abs(name), false, true, v)) return true;
        if (MojoExec.prepareEgl(name, false, true, v)) return true;
        return MojoExec.prepareEgl(abs(name), true, true, v);
    }

    public String librarySearchPath() {
        return info.libDir;
    }

    public String name() {
        return info.displayName;
    }

    public String tag() {
        return info.id;
    }

    protected int glesVersion() {
        try {
            return ExtRenderers.prefs().getInt("gles_" + info.id, 3);
        } catch (Throwable t) {
            return 3;
        }
    }

    public void setupEnvironment(Context c, Map<String, String> env) {
        super.setupEnvironment(c, env); // GLES provider (LIBGL_EGL/LIBGL_GLES), flags, LIBGL_NOERROR
        // These Mesa/gl4es tuning flags are meant for OpenLTW only; plugin renderers have their own settings.
        env.remove("force_glsl_extensions_warn");
        env.remove("allow_higher_compat_version");
        env.remove("allow_glsl_extension_directive_midshader");
        env.remove("LIBGL_VGPU_DUMP");
        env.remove("LIBGL_NOERROR");
        env.putAll(info.env);
        ExtRenderers.applyDefs(info, env);
        String lib = String.valueOf(info.glLib).toLowerCase();
        if (lib.contains("mobileglues") && !env.containsKey("MG_DIR_PATH")) {
            try {
                File dir = new File(c.getExternalFilesDir(null), "MG");
                dir.mkdirs();
                env.put("MG_DIR_PATH", dir.getAbsolutePath());
            } catch (Throwable ignored) {
            }
        }
    }
}
