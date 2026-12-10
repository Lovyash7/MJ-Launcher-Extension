package git.artdeell.mojo.ext.browser;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.util.List;
import kotlin.UByte;
import kotlin.text.Typography;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
final class ModrinthClient {
    static final String API = "https://api.modrinth.com/v2";
    static final String UA = "MJLauncherExtension/1.0 (content browser)";

    interface Progress {
        boolean isCancelled();

        void onProgress(long j, long j2);
    }

    static final class CancelledException extends IOException {
        CancelledException() {
            super("cancelled");
        }
    }

    private ModrinthClient() {
    }

    static String enc(String str) {
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Exception e) {
            return str;
        }
    }

    private static HttpURLConnection open(String str, String str2) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setRequestProperty("User-Agent", UA);
        httpURLConnection.setRequestProperty("Accept", str2);
        httpURLConnection.setInstanceFollowRedirects(true);
        return httpURLConnection;
    }

    static String get(String str) throws IOException {
        HttpURLConnection open = open(str, "application/json");
        try {
            int responseCode = open.getResponseCode();
            if (responseCode != 200) {
                throw new IOException("HTTP " + responseCode);
            }
            InputStream inputStream = open.getInputStream();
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
            open.disconnect();
        }
    }

    static JSONArray gameVersions() throws Exception {
        return new JSONArray(get("https://api.modrinth.com/v2/tag/game_version"));
    }

    static JSONObject search(String str, String str2, String str3, String str4, String str5, int i) throws Exception {
        StringBuilder append = new StringBuilder("[[\"project_type:").append(str).append("\"]");
        if (str3 != null) {
            append.append(",[\"versions:").append(str3).append("\"]");
        }
        if (str4 != null) {
            append.append(",[\"categories:").append(str4).append("\"]");
        }
        append.append("]");
        StringBuilder append2 = new StringBuilder().append("https://api.modrinth.com/v2/search?query=");
        if (str2 == null) {
            str2 = "";
        }
        return new JSONObject(get(append2.append(enc(str2)).append("&facets=").append(enc(append.toString())).append("&index=").append(enc(str5)).append("&limit=20&offset=").append(i).toString()));
    }

    static JSONArray versions(String str, String str2, String str3) throws Exception {
        StringBuilder append = new StringBuilder(API).append("/project/").append(enc(str)).append("/version");
        char c = '?';
        if (str3 != null) {
            append.append('?').append("loaders=").append(enc("[\"" + str3 + "\"]"));
            c = Typography.amp;
        }
        if (str2 != null) {
            append.append(c).append("game_versions=").append(enc("[\"" + str2 + "\"]"));
        }
        return new JSONArray(get(append.toString()));
    }

    static JSONObject versionById(String str) throws Exception {
        return new JSONObject(get("https://api.modrinth.com/v2/version/" + enc(str)));
    }

    static JSONObject project(String str) throws Exception {
        return new JSONObject(get("https://api.modrinth.com/v2/project/" + enc(str)));
    }

    static JSONArray allVersions(String str) throws Exception {
        return new JSONArray(get("https://api.modrinth.com/v2/project/" + enc(str) + "/version?include_changelog=false"));
    }

    static JSONArray projects(List<String> list) throws Exception {
        StringBuilder sb = new StringBuilder("[");
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < list.size()) {
                if (i2 > 0) {
                    sb.append(',');
                }
                sb.append(Typography.quote).append(list.get(i2)).append(Typography.quote);
                i = i2 + 1;
            } else {
                sb.append(']');
                return new JSONArray(get("https://api.modrinth.com/v2/projects?ids=" + enc(sb.toString())));
            }
        }
    }

    private static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & UByte.MAX_VALUE);
            if (hexString.length() == 1) {
                sb.append('0');
            }
            sb.append(hexString);
        }
        return sb.toString();
    }

    static void download(String str, File file, String str2, Progress progress) throws Exception {
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException(Tr.t("Tidak bisa membuat folder ") + parentFile);
        }
        File file2 = new File(parentFile, file.getName() + ".part");
        HttpURLConnection open = open(str, "*/*");
        try {
            int responseCode = open.getResponseCode();
            if (responseCode != 200) {
                throw new IOException("HTTP " + responseCode);
            }
            long contentLength = open.getContentLength();
            MessageDigest messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.SHA_1);
            InputStream inputStream = open.getInputStream();
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                byte[] bArr = new byte[16384];
                long j = 0;
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read > 0) {
                        if (progress != null && progress.isCancelled()) {
                            throw new CancelledException();
                        }
                        fileOutputStream.write(bArr, 0, read);
                        messageDigest.update(bArr, 0, read);
                        j += read;
                        if (progress != null) {
                            progress.onProgress(j, contentLength);
                        }
                    } else {
                        fileOutputStream.flush();
                        if (str2 != null && str2.length() > 0 && !str2.equalsIgnoreCase(hex(messageDigest.digest()))) {
                            throw new IOException(Tr.t("Checksum file tidak cocok, unduhan dibatalkan"));
                        }
                        if (file.exists() && !file.delete()) {
                            throw new IOException(Tr.t("Tidak bisa menimpa file lama"));
                        }
                        if (!file2.renameTo(file)) {
                            throw new IOException(Tr.t("Gagal menyimpan file"));
                        }
                        open.disconnect();
                        return;
                    }
                }
            } finally {
                try {
                    fileOutputStream.close();
                } catch (IOException e) {
                }
                inputStream.close();
            }
        } catch (Throwable th) {
            open.disconnect();
            file2.delete();
            throw th;
        }
    }
}
