package git.artdeell.mojo.ext.browser;

import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
final class ContentApi {
    static final String SRC_CURSEFORGE = "curseforge";
    static final String SRC_MODRINTH = "modrinth";
    static final int T_MAP = 4;
    static final int T_MOD = 0;
    static final int T_MODPACK = 1;
    static final int T_RP = 3;
    static final int T_SHADER = 2;
    static final String[] IDS = {"mod", "modpack", "shader", "resourcepack", "world"};
    static final String[] LABELS = {"Mod", "Modpack", "Shader", "Resource Pack", "Map"};
    static final String[] FOLDERS = {"mods", null, "shaderpacks", "resourcepacks", "saves"};

    private ContentApi() {
    }

    static boolean isCf(JSONObject jSONObject) {
        return SRC_CURSEFORGE.equals(jSONObject.optString("source"));
    }

    static boolean typeOnSource(String str, int i) {
        return (SRC_MODRINTH.equals(str) && i == 4) ? false : true;
    }

    static boolean usesLoader(int i) {
        return i == 0 || i == 1;
    }

    static JSONObject search(String str, int i, String str2, String str3, String str4, String str5, int i2) throws Exception {
        if (SRC_CURSEFORGE.equals(str)) {
            return CfClient.search(i, str2, str3, str4, str5, i2);
        }
        JSONObject search = ModrinthClient.search(IDS[i], str2, str3, usesLoader(i) ? str4 : null, str5, i2);
        JSONArray optJSONArray = search.optJSONArray("hits");
        if (optJSONArray != null) {
            for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
                optJSONArray.getJSONObject(i3).put("source", SRC_MODRINTH);
            }
        }
        return search;
    }

    static JSONObject project(int i, JSONObject jSONObject) throws Exception {
        String optString = jSONObject.optString("project_id");
        return isCf(jSONObject) ? CfClient.project(optString) : ModrinthClient.project(optString);
    }

    static JSONArray versions(int i, JSONObject jSONObject) throws Exception {
        String optString = jSONObject.optString("project_id");
        return isCf(jSONObject) ? CfClient.versions(optString, i) : ModrinthClient.allVersions(optString);
    }
}
