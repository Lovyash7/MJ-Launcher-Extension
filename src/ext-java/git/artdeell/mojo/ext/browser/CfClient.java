package git.artdeell.mojo.ext.browser;

import android.content.Context;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import git.artdeell.mojo.modding.modpacks.models.Constants;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
final class CfClient {
    static final String API = "https://api.curseforge.com/v1";
    private static final int GAME_MC = 432;
    private static final int[] CLASS_IDS = {6, 4471, 6552, 12, 17};
    private static final Pattern MC_VER = Pattern.compile("^(\\d+\\.\\d+(\\.\\d+)?(-(pre|rc)\\d+)?|\\d{2}w\\d{2}[a-z])$");
    private static String apiKey = null;

    private CfClient() {
    }

    static String key() {
        return apiKey;
    }

    static void init(Context context) {
        if (apiKey == null) {
            try {
                int identifier = context.getResources().getIdentifier("curseforge_api_key", TypedValues.Custom.S_STRING, context.getPackageName());
                if (identifier != 0) {
                    apiKey = context.getString(identifier);
                }
            } catch (Throwable th) {
            }
        }
    }

    private static String get(String str) throws IOException {
        if (apiKey == null || apiKey.length() == 0) {
            throw new IOException(Tr.t("Kunci API CurseForge tidak tersedia"));
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setRequestProperty("User-Agent", "MJLauncherExtension/1.0 (content browser)");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("x-api-key", apiKey);
        try {
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode != 200) {
                throw new IOException("HTTP " + responseCode + Tr.t(" dari CurseForge"));
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read > 0) {
                        byteArrayOutputStream.write(bArr, 0, read);
                    } else {
                        return byteArrayOutputStream.toString("UTF-8");
                    }
                }
            } finally {
                inputStream.close();
            }
        } finally {
            httpURLConnection.disconnect();
        }
    }

    private static JSONObject normalizeHit(JSONObject jSONObject) {
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("source", "curseforge");
            jSONObject2.put("project_id", String.valueOf(jSONObject.optLong("id")));
            jSONObject2.put("slug", jSONObject.optString("slug"));
            jSONObject2.put("title", jSONObject.optString("name"));
            jSONObject2.put("description", jSONObject.optString("summary"));
            JSONArray optJSONArray = jSONObject.optJSONArray("authors");
            jSONObject2.put("author", (optJSONArray == null || optJSONArray.length() <= 0) ? "" : optJSONArray.getJSONObject(0).optString("name"));
            jSONObject2.put("downloads", jSONObject.optLong("downloadCount"));
            JSONObject optJSONObject = jSONObject.optJSONObject("logo");
            String str = "";
            if (optJSONObject != null) {
                str = optJSONObject.optString("thumbnailUrl", optJSONObject.optString("url", ""));
            }
            jSONObject2.put("icon_url", str);
        } catch (Exception e) {
        }
        return jSONObject2;
    }

    static int loaderCode(String str) {
        if ("forge".equals(str)) {
            return 1;
        }
        if ("fabric".equals(str)) {
            return 4;
        }
        if ("quilt".equals(str)) {
            return 5;
        }
        if ("neoforge".equals(str)) {
            return 6;
        }
        return 0;
    }

    static JSONObject search(int i, String str, String str2, String str3, String str4, int i2) throws Exception {
        int i3 = 2;
        if ("downloads".equals(str4)) {
            i3 = 6;
        } else if ("updated".equals(str4)) {
            i3 = 3;
        } else if ("newest".equals(str4)) {
            i3 = 11;
        }
        StringBuilder append = new StringBuilder(API).append("/mods/search?gameId=").append(GAME_MC).append("&classId=").append(CLASS_IDS[i]).append("&pageSize=20&index=").append(i2).append("&sortOrder=desc&sortField=").append(i3);
        if (str != null && str.length() > 0) {
            append.append("&searchFilter=").append(ModrinthClient.enc(str));
        }
        if (str2 != null) {
            append.append("&gameVersion=").append(ModrinthClient.enc(str2));
        }
        int loaderCode = (i == 0 || i == 1) ? loaderCode(str3) : 0;
        if (loaderCode != 0) {
            append.append("&modLoaderType=").append(loaderCode);
        }
        JSONObject jSONObject = new JSONObject(get(append.toString()));
        JSONArray optJSONArray = jSONObject.optJSONArray("data");
        JSONArray jSONArray = new JSONArray();
        if (optJSONArray != null) {
            for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                jSONArray.put(normalizeHit(optJSONArray.getJSONObject(i4)));
            }
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("pagination");
        int optInt = optJSONObject != null ? optJSONObject.optInt("totalCount", jSONArray.length() + i2) : jSONArray.length() + i2;
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("hits", jSONArray);
        jSONObject2.put("total_hits", optInt);
        return jSONObject2;
    }

    static JSONObject project(String str) throws Exception {
        JSONObject jSONObject = new JSONObject(get("https://api.curseforge.com/v1/mods/" + ModrinthClient.enc(str))).getJSONObject("data");
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("slug", jSONObject.optString("slug"));
        jSONObject2.put("title", jSONObject.optString("name"));
        jSONObject2.put("description", jSONObject.optString("summary"));
        jSONObject2.put("downloads", jSONObject.optLong("downloadCount"));
        jSONObject2.put("followers", jSONObject.optLong("thumbsUpCount"));
        jSONObject2.put("updated", jSONObject.optString("dateModified"));
        JSONArray jSONArray = new JSONArray();
        JSONArray optJSONArray = jSONObject.optJSONArray("categories");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                jSONArray.put(optJSONArray.getJSONObject(i).optString("name"));
            }
        }
        jSONObject2.put("categories", jSONArray);
        JSONObject optJSONObject = jSONObject.optJSONObject("links");
        if (optJSONObject != null) {
            jSONObject2.put("link_project", optJSONObject.optString("websiteUrl", ""));
            jSONObject2.put("source_url", optJSONObject.optString("sourceUrl", ""));
            jSONObject2.put("issues_url", optJSONObject.optString("issuesUrl", ""));
            jSONObject2.put("wiki_url", optJSONObject.optString("wikiUrl", ""));
        }
        try {
            jSONObject2.put("body", new JSONObject(get("https://api.curseforge.com/v1/mods/" + ModrinthClient.enc(str) + "/description")).optString("data", ""));
        } catch (Throwable th) {
            jSONObject2.put("body", "");
        }
        return jSONObject2;
    }

    private static String cdnUrl(long j, String str) {
        return "https://edge.forgecdn.net/files/" + (j / 1000) + "/" + (j % 1000) + "/" + ModrinthClient.enc(str).replace("+", "%20");
    }

    static JSONObject normalizeFile(JSONObject jSONObject) throws Exception {
        String str;
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("name", jSONObject.optString("displayName", jSONObject.optString("fileName")));
        jSONObject2.put("version_number", jSONObject.optString("fileName"));
        int optInt = jSONObject.optInt("releaseType", 1);
        if (optInt == 1) {
            str = "release";
        } else {
            str = optInt == 2 ? "beta" : "alpha";
        }
        jSONObject2.put("version_type", str);
        jSONObject2.put("date_published", jSONObject.optString("fileDate"));
        jSONObject2.put("downloads", jSONObject.optLong("downloadCount"));
        JSONArray jSONArray = new JSONArray();
        JSONArray jSONArray2 = new JSONArray();
        JSONArray optJSONArray = jSONObject.optJSONArray("gameVersions");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                String optString = optJSONArray.optString(i);
                if (MC_VER.matcher(optString).matches()) {
                    jSONArray.put(optString);
                } else {
                    String lowerCase = optString.toLowerCase();
                    if (lowerCase.equals("forge") || lowerCase.equals("fabric") || lowerCase.equals("quilt") || lowerCase.equals("neoforge")) {
                        jSONArray2.put(lowerCase);
                    }
                }
            }
        }
        jSONObject2.put("game_versions", jSONArray);
        jSONObject2.put("loaders", jSONArray2);
        String optString2 = jSONObject.isNull("downloadUrl") ? "" : jSONObject.optString("downloadUrl", "");
        if (optString2.length() == 0) {
            optString2 = cdnUrl(jSONObject.optLong("id"), jSONObject.optString("fileName"));
        }
        JSONObject jSONObject3 = new JSONObject();
        jSONObject3.put("url", optString2);
        jSONObject3.put("filename", jSONObject.optString("fileName"));
        jSONObject3.put("primary", true);
        JSONObject jSONObject4 = new JSONObject();
        JSONArray optJSONArray2 = jSONObject.optJSONArray("hashes");
        if (optJSONArray2 != null) {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject jSONObject5 = optJSONArray2.getJSONObject(i2);
                if (jSONObject5.optInt("algo") == 1) {
                    jSONObject4.put("sha1", jSONObject5.optString("value"));
                }
            }
        }
        jSONObject3.put("hashes", jSONObject4);
        JSONArray jSONArray3 = new JSONArray();
        jSONArray3.put(jSONObject3);
        jSONObject2.put("files", jSONArray3);
        JSONArray jSONArray4 = new JSONArray();
        JSONArray optJSONArray3 = jSONObject.optJSONArray("dependencies");
        if (optJSONArray3 != null) {
            for (int i3 = 0; i3 < optJSONArray3.length(); i3++) {
                JSONObject jSONObject6 = optJSONArray3.getJSONObject(i3);
                if (jSONObject6.optInt("relationType") == 3) {
                    JSONObject jSONObject7 = new JSONObject();
                    jSONObject7.put("project_id", String.valueOf(jSONObject6.optLong("modId")));
                    jSONObject7.put("dependency_type", Constants.MODRINTH_FILE_ENV_REQUIRED);
                    jSONArray4.put(jSONObject7);
                }
            }
        }
        jSONObject2.put("dependencies", jSONArray4);
        return jSONObject2;
    }

    static JSONArray versions(String str, int i) throws Exception {
        JSONArray optJSONArray;
        JSONArray jSONArray = new JSONArray();
        for (int i2 = 0; i2 < 500 && (optJSONArray = new JSONObject(get("https://api.curseforge.com/v1/mods/" + ModrinthClient.enc(str) + "/files?pageSize=50&index=" + i2)).optJSONArray("data")) != null && optJSONArray.length() != 0; i2 += 50) {
            for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
                JSONObject jSONObject = optJSONArray.getJSONObject(i3);
                if (i != 1 || !jSONObject.optBoolean("isServerPack")) {
                    jSONArray.put(normalizeFile(jSONObject));
                }
            }
            if (optJSONArray.length() < 50) {
                break;
            }
        }
        return jSONArray;
    }

    static JSONObject bestFile(String str, String str2, String str3) throws Exception {
        StringBuilder append = new StringBuilder(API).append("/mods/").append(ModrinthClient.enc(str)).append("/files?pageSize=30");
        if (str2 != null) {
            append.append("&gameVersion=").append(ModrinthClient.enc(str2));
        }
        int loaderCode = loaderCode(str3);
        if (loaderCode != 0) {
            append.append("&modLoaderType=").append(loaderCode);
        }
        JSONArray optJSONArray = new JSONObject(get(append.toString())).optJSONArray("data");
        JSONObject jSONObject = null;
        if (optJSONArray != null) {
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= optJSONArray.length()) {
                    break;
                }
                JSONObject normalizeFile = normalizeFile(optJSONArray.getJSONObject(i2));
                if (jSONObject == null) {
                    jSONObject = normalizeFile;
                }
                if (!"release".equals(normalizeFile.optString("version_type"))) {
                    i = i2 + 1;
                } else {
                    return normalizeFile;
                }
            }
        }
        return jSONObject;
    }

    private static String post(String str, String str2) throws IOException {
        if (apiKey == null || apiKey.length() == 0) {
            throw new IOException(Tr.t("Kunci API CurseForge tidak tersedia"));
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setRequestMethod("POST");
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setRequestProperty("User-Agent", "MJLauncherExtension/1.0 (content browser)");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("Content-Type", "application/json");
        httpURLConnection.setRequestProperty("x-api-key", apiKey);
        try {
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(str2.getBytes("UTF-8"));
                outputStream.close();
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode != 200) {
                    throw new IOException("HTTP " + responseCode + Tr.t(" dari CurseForge"));
                }
                InputStream inputStream = httpURLConnection.getInputStream();
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[8192];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read > 0) {
                            byteArrayOutputStream.write(bArr, 0, read);
                        } else {
                            return byteArrayOutputStream.toString("UTF-8");
                        }
                    }
                } finally {
                    inputStream.close();
                }
            } catch (Throwable th) {
                outputStream.close();
                throw th;
            }
        } finally {
            httpURLConnection.disconnect();
        }
    }

    private static String classLabel(int i) {
        if (i == 4471) {
            return "Modpack";
        }
        if (i == 6552) {
            return "Shader";
        }
        if (i == 12) {
            return "Resource Pack";
        }
        if (i == 17) {
            return "Map";
        }
        return "Mod";
    }

    static JSONArray projectsInfo(List<String> list) throws Exception {
        JSONObject jSONObject = new JSONObject();
        JSONArray jSONArray = new JSONArray();
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            jSONArray.put(Long.parseLong(it.next()));
        }
        jSONObject.put("modIds", jSONArray);
        JSONArray optJSONArray = new JSONObject(post("https://api.curseforge.com/v1/mods", jSONObject.toString())).optJSONArray("data");
        JSONArray jSONArray2 = new JSONArray();
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject jSONObject2 = optJSONArray.getJSONObject(i);
                JSONObject normalizeHit = normalizeHit(jSONObject2);
                normalizeHit.put("type_label", classLabel(jSONObject2.optInt("classId", 6)));
                jSONArray2.put(normalizeHit);
            }
        }
        return jSONArray2;
    }
}
