package git.artdeell.mojo.ext;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import java.util.Locale;

/** String lookup that follows the launcher's language (Locale.getDefault is set by the launcher itself). */
public final class L {
    private L() {}

    public static String s(Context c, String key, Object... args) {
        try {
            Context base = c != null ? c : ExtRenderers.app();
            Configuration cfg = new Configuration(base.getResources().getConfiguration());
            cfg.setLocale(Locale.getDefault());
            Resources res = base.createConfigurationContext(cfg).getResources();
            int id = res.getIdentifier(key, "string", base.getPackageName());
            if (id == 0) id = res.getIdentifier(key, "string", "git.artdeell.mjlaunch");
            if (id == 0) return key;
            String t = res.getString(id);
            return args.length > 0 ? String.format(t, args) : t;
        } catch (Throwable t) {
            return key;
        }
    }
}
