package git.artdeell.mojo.ext.browser;

import git.artdeell.mojo.ext.ExtRenderers;
import java.util.Locale;
import java.util.Scanner;
import org.json.JSONObject;

/* loaded from: classes3.dex */
public final class Tr {
    private static JSONObject table;

    public static String t(String str) {
        try {
            String language = Locale.getDefault().getLanguage();
            if (!"in".equals(language) && !"id".equals(language)) {
                JSONObject jSONObject = table;
                if (jSONObject == null) {
                    Scanner scanner = new Scanner(ExtRenderers.app().getAssets().open("browser_i18n/en.json"), "UTF-8");
                    scanner.useDelimiter("\\A");
                    String next = scanner.next();
                    scanner.close();
                    jSONObject = new JSONObject(next);
                    table = jSONObject;
                }
                return jSONObject.optString(str, str);
            }
        } catch (Throwable unused) {
        }
        return str;
    }
}
