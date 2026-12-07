package git.artdeell.mojo.ext;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import git.artdeell.mojo.game.renderer.RenderSpec;
import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Scans installed renderer plugin APKs (FCL/Zalith plugin format V1 and V2) and exposes them as renderers. */
public final class ExtRenderers {
    public static final String PREFIX = "plugin:";
    private static final String CFG = "mj_ext_renderer_cfg";

    /** One configurable environment variable declared by a V2 plugin. */
    public static final class Def {
        public String type; // Selectable | Customizable | Toggleable
        public String key, title, value, defaultValue;
        public Boolean check;       // Selectable: null = always on
        public boolean toggle;      // Toggleable default
        public List<String> values = new ArrayList<String>(); // Selectable: all options (default first)
    }

    public static final class Info {
        public String id, displayName, description, glLib, eglLib, pkg, libDir, rendererId;
        public Map<String, String> env = new LinkedHashMap<String, String>();
        public List<Def> defs = new ArrayList<Def>();
    }

    private static List<Info> cache;
    private static Locale cacheLocale;

    private ExtRenderers() {}

    public static Context app() {
        try {
            Class<?> c = Class.forName("android.app.ActivityThread");
            Object a = c.getMethod("currentApplication").invoke(null);
            return (Application) a;
        } catch (Throwable t) {
            return null;
        }
    }

    public static synchronized List<Info> list() {
        if (cache == null || !Locale.getDefault().equals(cacheLocale)) scan();
        return cache;
    }

    public static synchronized int rescan() {
        scan();
        return cache.size();
    }

    private static boolean truthy(Object o) {
        return Boolean.TRUE.equals(o) || "true".equalsIgnoreCase(String.valueOf(o));
    }

    private static void scan() {
        List<Info> out = new ArrayList<Info>();
        Context ctx = app();
        if (ctx != null) {
            try {
                PackageManager pm = ctx.getPackageManager();
                List<ApplicationInfo> apps = pm.getInstalledApplications(PackageManager.GET_META_DATA);
                for (ApplicationInfo ai : apps) {
                    Bundle md = ai.metaData;
                    if (md == null) continue;
                    Info i = null;
                    try {
                        if (md.containsKey("fclPlugin_V2")) i = parseV2(pm, ai, md);
                    } catch (Throwable t) {
                        android.util.Log.e("ExtRenderers", "V2 parse failed for " + ai.packageName, t);
                    }
                    if (i == null && (truthy(md.get("fclPlugin")) || truthy(md.get("zalithRendererPlugin")))) {
                        i = parseV1(ai, md);
                    }
                    if (i != null) out.add(i);
                }
            } catch (Throwable t) {
                android.util.Log.e("ExtRenderers", "scan failed", t);
            }
        }
        cache = out;
        cacheLocale = Locale.getDefault();
    }

    private static String libName(String path) {
        if (path == null) return null;
        if (path.startsWith("**|")) path = path.substring(3);
        int s = path.lastIndexOf('/');
        return s >= 0 ? path.substring(s + 1) : path;
    }

    private static String title(Resources res, Bundle md, JSONObject o, String fallback) {
        try {
            JSONObject t = o.optJSONObject("title");
            if (t != null) {
                int id = md.getInt(t.getString("key"), 0);
                if (id != 0) return res.getString(id);
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private static Info parseV2(PackageManager pm, ApplicationInfo ai, Bundle md) throws Exception {
        // plugin texts follow the launcher language
        Context me = app();
        Configuration cfg = new Configuration(me.getResources().getConfiguration());
        cfg.setLocale(Locale.getDefault());
        Resources res = me.createPackageContext(ai.packageName, 0).createConfigurationContext(cfg).getResources();
        String json = res.getString(md.getInt("fclPlugin_V2"));
        JSONObject o;
        try {
            o = new JSONObject(json);
        } catch (Throwable t) {
            o = new JSONObject(json.replace("\\\"", "\""));
        }
        Info i = new Info();
        i.pkg = ai.packageName;
        i.id = PREFIX + ai.packageName;
        i.displayName = o.getString("displayName");
        i.description = md.getString("des");
        i.rendererId = o.optString("rendererId", null);
        i.glLib = libName(o.optString("rendererGLPath", null));
        i.eglLib = libName(o.optString("rendererEGLPath", null));
        i.libDir = ai.nativeLibraryDir;
        if (i.rendererId != null && i.rendererId.length() > 0) i.env.put("POJAV_RENDERER", i.rendererId);
        JSONArray env = o.optJSONArray("env");
        for (int n = 0; env != null && n < env.length(); n++) {
            JSONObject e = env.getJSONObject(n);
            String type = e.optString("type");
            String key = e.getString("key");
            if (type.endsWith("NormalEnv")) {
                i.env.put(key, e.optString("value"));
                continue;
            }
            Def d = new Def();
            d.key = key;
            d.title = title(res, md, e, key);
            if (type.endsWith("SelectableEnv")) {
                d.type = "Selectable";
                d.check = e.isNull("check") ? null : Boolean.valueOf(e.optBoolean("check", true));
                JSONObject items = e.getJSONObject("items");
                d.defaultValue = items.getString("defaultValue");
                d.values.add(d.defaultValue);
                JSONArray vs = items.optJSONArray("values");
                for (int k = 0; vs != null && k < vs.length(); k++) {
                    String v = vs.getString(k);
                    if (!d.values.contains(v)) d.values.add(v);
                }
            } else if (type.endsWith("CustomizableEnv")) {
                d.type = "Customizable";
                d.defaultValue = e.isNull("defaultValue") ? "" : e.optString("defaultValue", "");
            } else if (type.endsWith("ToggleableEnv")) {
                d.type = "Toggleable";
                d.value = e.optString("value", "1");
                d.toggle = e.optBoolean("toggle", false);
            } else continue;
            i.defs.add(d);
        }
        return i;
    }

    private static Info parseV1(ApplicationInfo ai, Bundle md) {
        String r = md.getString("renderer");
        if (r == null || r.length() == 0) return null;
        String[] p = r.split(":");
        if (p.length < 2) return null;
        Info i = new Info();
        i.pkg = ai.packageName;
        i.id = PREFIX + ai.packageName;
        i.displayName = p[0];
        i.glLib = libName(p[1]);
        i.eglLib = p.length > 2 ? libName(p[2]) : null;
        i.libDir = ai.nativeLibraryDir;
        i.description = md.getString("des");
        parseEnv(md.getString("pojavEnv"), i.env);
        // These point at the plugin itself in Pojav-style plugins; Mojo's own GLES provider sets the real ones.
        i.env.remove("LIBGL_EGL");
        i.env.remove("LIBGL_GLES");
        i.env.remove("POJAVEXEC_EGL");
        i.env.remove("DLOPEN");
        return i;
    }

    private static void parseEnv(String s, Map<String, String> env) {
        if (s == null) return;
        String lastKey = null;
        for (String tok : s.split(":")) {
            int eq = tok.indexOf('=');
            if (eq > 0) {
                lastKey = tok.substring(0, eq);
                env.put(lastKey, tok.substring(eq + 1));
            } else if (lastKey != null && tok.length() > 0) {
                env.put(lastKey, env.get(lastKey) + ":" + tok);
            }
        }
    }

    public static Info find(String id) {
        if (id == null || !id.startsWith(PREFIX)) return null;
        for (Info i : list()) if (i.id.equals(id)) return i;
        return null;
    }

    public static RenderSpec getSpec(String id) {
        Info i = find(id);
        return i == null ? null : new ExtRenderSpec(i);
    }

    public static void appendTo(Context ctx, List<String> ids, List<String> names) {
        for (Info i : list()) {
            ExtRenderSpec s = new ExtRenderSpec(i);
            if (!s.compatibleDevice(ctx)) continue;
            ids.add(i.id);
            names.add(i.displayName + " (plugin)");
        }
    }

    // ---- per-renderer user settings (SharedPreferences keys) ----
    public static String k(String prefix, String id, String key) {
        return prefix + id + "|" + key;
    }

    /** Applies the plugin-declared options chosen by the user. */
    public static void applyDefs(Info i, Map<String, String> env) {
        SharedPreferences sp = prefs();
        for (Def d : i.defs) {
            if ("Selectable".equals(d.type)) {
                boolean on = d.check == null || sp.getBoolean(k("ck_", i.id, d.key), d.check.booleanValue());
                if (on) env.put(d.key, sp.getString(k("sv_", i.id, d.key), d.defaultValue));
            } else if ("Customizable".equals(d.type)) {
                String v = sp.getString(k("cu_", i.id, d.key), d.defaultValue);
                if (v != null && v.trim().length() > 0) env.put(d.key, v.trim());
            } else if ("Toggleable".equals(d.type)) {
                if (sp.getBoolean(k("tg2_", i.id, d.key), d.toggle)) env.put(d.key, d.value);
            }
        }
    }

    public static void clearDefs(Info i) {
        SharedPreferences.Editor e = prefs().edit();
        for (Def d : i.defs) {
            e.remove(k("ck_", i.id, d.key)).remove(k("sv_", i.id, d.key))
                    .remove(k("cu_", i.id, d.key)).remove(k("tg2_", i.id, d.key));
        }
        e.apply();
    }

    /** Called from GameRenderer.setupEnvironment: user's extra environment variables (any renderer). */
    public static void applyUserConfig(Context ctx, Map<String, String> env, RenderSpec spec) {
        if (spec == null) return;
        tune(spec.tag(), env);
        try {
            String raw = prefs().getString("env_" + spec.tag(), "");
            for (String line : raw.split("\n")) {
                line = line.trim();
                int eq = line.indexOf('=');
                if (eq > 0) env.put(line.substring(0, eq).trim(), line.substring(eq + 1).trim());
            }
        } catch (Throwable t) {
            android.util.Log.e("ExtRenderers", "applyUserConfig failed", t);
        }
    }

    /** Commonly used PojavLauncher/Zalith performance defaults for Mojo's built-in renderers (never overrides). */
    private static void tune(String tag, Map<String, String> env) {
        if (tag == null) return;
        if (tag.equals("opengles2")) { // GL4ES
            putIfAbsent(env, "LIBGL_NORMALIZE", "1");
            putIfAbsent(env, "LIBGL_MIPMAP", "3");
            putIfAbsent(env, "LIBGL_NOINTOVLHACK", "1");
        } else if (tag.startsWith("vulkan_") || tag.startsWith("mesa_desktop")) { // Zink / Mesa
            putIfAbsent(env, "mesa_glthread", "true");
        }
    }

    private static void putIfAbsent(Map<String, String> env, String k, String v) {
        if (!env.containsKey(k)) env.put(k, v);
    }

    public static SharedPreferences prefs() {
        return app().getSharedPreferences(CFG, Context.MODE_PRIVATE);
    }

    public static boolean fileExists(Info i, String lib) {
        return lib != null && new File(i.libDir, lib).exists();
    }
}
