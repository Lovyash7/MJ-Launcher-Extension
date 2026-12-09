package git.artdeell.mojo.ext.browser;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import git.artdeell.mojo.LauncherActivity;
import git.artdeell.mojo.ext.browser.InstallDialog;
import git.artdeell.mojo.ext.browser.ModrinthClient;
import git.artdeell.mojo.ext.browser.PxDialog;
import git.artdeell.mojo.modding.modpacks.api.CurseforgeApi;
import git.artdeell.mojo.modding.modpacks.api.ModrinthApi;
import git.artdeell.mojo.modding.modpacks.models.ModDetail;
import git.artdeell.mojo.modding.modpacks.models.ModItem;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.apache.commons.io.IOUtils;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
final class InstallHelper {
    private static final ExecutorService IO = Executors.newCachedThreadPool();
    private static final Handler UI = new Handler(Looper.getMainLooper());

    private InstallHelper() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean dead(Activity activity) {
        return activity.isFinishing() || activity.isDestroyed();
    }

    private static void toast(Activity activity, String str) {
        if (!dead(activity)) {
            Toast.makeText(activity, str, 1).show();
        }
    }

    static JSONObject primaryFile(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("files");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            return null;
        }
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && optJSONObject.optBoolean("primary")) {
                return optJSONObject;
            }
        }
        return optJSONArray.optJSONObject(0);
    }

    static void install(Activity activity, JSONObject jSONObject, int i, String str, String str2, JSONObject jSONObject2, String str3, String str4) {
        if (primaryFile(jSONObject2) == null) {
            PxDialog.info(activity, Tr.t("Tidak ada file"), Tr.t("Versi ini tidak punya file untuk diunduh."));
        } else {
            InstallDialog.show(activity, jSONObject, i, jSONObject2, str3, str4, str);
        }
    }

    static void startModpack(Activity activity, JSONObject jSONObject, JSONObject jSONObject2, String str) {
        try {
            JSONObject primaryFile = primaryFile(jSONObject2);
            if (primaryFile == null) {
                throw new IOException(Tr.t("Versi ini tidak punya file"));
            }
            JSONObject optJSONObject = primaryFile.optJSONObject("hashes");
            String optString = optJSONObject != null ? optJSONObject.optString("sha1", null) : null;
            String optString2 = jSONObject2.optString("name", jSONObject2.optString("version_number"));
            boolean isCf = ContentApi.isCf(jSONObject);
            ModItem modItem = new ModItem(isCf ? 1 : 0, true, jSONObject.optString("project_id"), jSONObject.optString("title"), jSONObject.optString("description"), jSONObject.optString("icon_url"));
            String[] strArr = {optString2};
            String[] strArr2 = new String[1];
            if (str == null) {
                str = "";
            }
            strArr2[0] = str;
            ModDetail modDetail = new ModDetail(modItem, strArr, strArr2, new String[]{primaryFile.optString("url")}, new String[]{optString});
            Object curseforgeApi = isCf ? new CurseforgeApi(CfClient.key()) : new ModrinthApi();
            curseforgeApi.getClass().getMethod("handleModpackInstallation", Context.class, ModDetail.class, Integer.TYPE).invoke(curseforgeApi, activity, modDetail, 0);
            toast(activity, Tr.t("Instalasi modpack dimulai. Lihat progres di bagian bawah layar utama launcher."));
            Intent intent = new Intent(activity, (Class<?>) LauncherActivity.class);
            intent.addFlags(603979776);
            activity.startActivity(intent);
        } catch (Throwable th) {
            String t = Tr.t("Gagal memulai instalasi modpack");
            String message = th.getMessage();
            String str2 = th;
            if (message != null) {
                str2 = th.getMessage();
            }
            PxDialog.info(activity, t, String.valueOf(str2));
        }
    }

    private static final class Job {
        String label;
        boolean main;
        String name;
        String sha1;
        String url;

        private Job() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static JSONObject resolveDep(InstallDialog.Dep dep, boolean z, String str, String str2) throws Exception {
        if (z) {
            JSONObject bestFile = CfClient.bestFile(dep.projectId, str, str2);
            if (bestFile == null) {
                return null;
            }
            return primaryFile(bestFile);
        }
        if (dep.versionId != null && dep.versionId.length() > 0) {
            return primaryFile(ModrinthClient.versionById(dep.versionId));
        }
        JSONArray versions = ModrinthClient.versions(dep.projectId, str, str2);
        JSONObject jSONObject = null;
        for (int i = 0; i < versions.length(); i++) {
            JSONObject jSONObject2 = versions.getJSONObject(i);
            if (jSONObject == null) {
                jSONObject = jSONObject2;
            }
            if ("release".equals(jSONObject2.optString("version_type"))) {
                return primaryFile(jSONObject2);
            }
        }
        if (jSONObject != null) {
            return primaryFile(jSONObject);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void copyFile(File file, File file2) throws IOException {
        File parentFile = file2.getParentFile();
        if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException(Tr.t("Tidak bisa membuat folder ") + parentFile);
        }
        if (file2.exists() && !file2.delete()) {
            throw new IOException(Tr.t("Tidak bisa menimpa ") + file2.getName());
        }
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                byte[] bArr = new byte[16384];
                while (true) {
                    int read = fileInputStream.read(bArr);
                    if (read > 0) {
                        fileOutputStream.write(bArr, 0, read);
                    } else {
                        return;
                    }
                }
            } finally {
                fileOutputStream.close();
            }
        } finally {
            fileInputStream.close();
        }
    }

    static void run(final Activity activity, final JSONObject jSONObject, final int i, final JSONObject jSONObject2, final List<InstallDialog.Inst> list, final List<InstallDialog.Dep> list2, final String str, final String str2) {
        final boolean[] zArr = {false};
        final PxDialog.Progress progress = PxDialog.progress(activity, Tr.t("Mengunduh"), Tr.t("Menyiapkan..."), Tr.t("Batal"), new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallHelper.1
            @Override // java.lang.Runnable
            public void run() {
                zArr[0] = true;
            }
        });
        IO.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallHelper.2
            private long lastUi = 0;

            /* JADX INFO: Access modifiers changed from: private */
            public void setMsg(final String str3, final int i2) {
                long currentTimeMillis = System.currentTimeMillis();
                if (i2 < 0 || currentTimeMillis - this.lastUi >= 150) {
                    this.lastUi = currentTimeMillis;
                    InstallHelper.UI.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallHelper.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (!InstallHelper.dead(activity) && progress.isShowing()) {
                                if (str3 != null) {
                                    progress.setMessage(str3);
                                }
                                if (i2 >= 0) {
                                    progress.setPercent(i2);
                                }
                            }
                        }
                    });
                }
            }

            @Override // java.lang.Runnable
            public void run() {
                File file;
                boolean z = i == 4;
                String str3 = ContentApi.FOLDERS[i];
                boolean isCf = ContentApi.isCf(jSONObject);
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                ArrayList arrayList4 = new ArrayList();
                JSONObject primaryFile = InstallHelper.primaryFile(jSONObject2);
                Job job = new Job();
                job.main = true;
                job.url = primaryFile.optString("url");
                job.name = new File(primaryFile.optString("filename", "file")).getName();
                JSONObject optJSONObject = primaryFile.optJSONObject("hashes");
                job.sha1 = optJSONObject == null ? null : optJSONObject.optString("sha1", null);
                job.label = jSONObject.optString("title");
                arrayList4.add(job);
                for (InstallDialog.Dep dep : list2) {
                    if (zArr[0]) {
                        break;
                    }
                    setMsg(Tr.t("Mencari versi dependensi: ") + dep.title, -1);
                    try {
                        JSONObject resolveDep = InstallHelper.resolveDep(dep, isCf, str, str2);
                        if (resolveDep == null) {
                            arrayList3.add(dep.title + Tr.t(": tidak ada versi yang cocok untuk MC ") + str);
                        } else {
                            Job job2 = new Job();
                            job2.url = resolveDep.optString("url");
                            job2.name = new File(resolveDep.optString("filename", "file")).getName();
                            JSONObject optJSONObject2 = resolveDep.optJSONObject("hashes");
                            job2.sha1 = optJSONObject2 == null ? null : optJSONObject2.optString("sha1", null);
                            job2.label = dep.title;
                            arrayList4.add(job2);
                        }
                    } catch (Throwable th) {
                        arrayList3.add(dep.title + ": " + (th.getMessage() == null ? th.toString() : th.getMessage()));
                    }
                }
                for (int i2 = 0; i2 < arrayList4.size() && !zArr[0]; i2++) {
                    Job job3 = (Job) arrayList4.get(i2);
                    final String str4 = "(" + (i2 + 1) + "/" + arrayList4.size() + ") " + job3.name;
                    setMsg(str4, 0);
                    try {
                        file = new File(((InstallDialog.Inst) list.get(0)).gameDir, str3);
                    } catch (ModrinthClient.CancelledException e) {
                    } catch (Throwable th2) {
                        arrayList3.add(job3.label + ": " + (th2.getMessage() == null ? th2.toString() : th2.getMessage()));
                        if (job3.main) {
                            break;
                        }
                    }
                    if (!job3.main) {
                        boolean z2 = true;
                        Iterator it = list.iterator();
                        while (it.hasNext()) {
                            z2 = !new File(new File(((InstallDialog.Inst) it.next()).gameDir, str3), job3.name).exists() ? false : z2;
                        }
                        if (z2) {
                            arrayList2.add(job3.label + Tr.t(" (sudah ada)"));
                        }
                    }
                    File file2 = new File(file, z ? ".download-" + job3.name : job3.name);
                    ModrinthClient.download(job3.url, file2, job3.sha1, new ModrinthClient.Progress() { // from class: git.artdeell.mojo.ext.browser.InstallHelper.2.2
                        @Override // git.artdeell.mojo.ext.browser.ModrinthClient.Progress
                        public void onProgress(long j, long j2) {
                            if (j2 > 0) {
                                setMsg(str4, (int) ((100 * j) / j2));
                            }
                        }

                        @Override // git.artdeell.mojo.ext.browser.ModrinthClient.Progress
                        public boolean isCancelled() {
                            return zArr[0];
                        }
                    });
                    if (z) {
                        setMsg(Tr.t("Mengekstrak map: ") + job3.name, -1);
                        String str5 = job3.name;
                        int lastIndexOf = str5.lastIndexOf(46);
                        String substring = lastIndexOf > 0 ? str5.substring(0, lastIndexOf) : str5;
                        try {
                            Iterator it2 = list.iterator();
                            while (it2.hasNext()) {
                                InstallHelper.extractWorld(file2, new File(((InstallDialog.Inst) it2.next()).gameDir, "saves"), substring);
                            }
                            file2.delete();
                        } catch (Throwable th3) {
                            file2.delete();
                            throw th3;
                        }
                    } else {
                        int i3 = 1;
                        while (true) {
                            int i4 = i3;
                            if (i4 >= list.size()) {
                                break;
                            }
                            InstallHelper.copyFile(file2, new File(new File(((InstallDialog.Inst) list.get(i4)).gameDir, str3), job3.name));
                            i3 = i4 + 1;
                        }
                    }
                    arrayList.add(job3.label);
                }
                boolean z3 = zArr[0];
                final StringBuilder sb = new StringBuilder();
                if (z3) {
                    sb.append(Tr.t("Pemasangan dibatalkan.\n"));
                }
                if (!arrayList.isEmpty()) {
                    sb.append(Tr.t("Berhasil dipasang (")).append(arrayList.size()).append(Tr.t(") ke ")).append(list.size()).append(Tr.t(" instance:\n"));
                    Iterator it3 = arrayList.iterator();
                    while (it3.hasNext()) {
                        sb.append("• ").append((String) it3.next()).append(IOUtils.LINE_SEPARATOR_UNIX);
                    }
                }
                if (!arrayList2.isEmpty()) {
                    sb.append(Tr.t("Dilewati:\n"));
                    Iterator it4 = arrayList2.iterator();
                    while (it4.hasNext()) {
                        sb.append("• ").append((String) it4.next()).append(IOUtils.LINE_SEPARATOR_UNIX);
                    }
                }
                if (!arrayList3.isEmpty()) {
                    sb.append(Tr.t("Gagal:\n"));
                    Iterator it5 = arrayList3.iterator();
                    while (it5.hasNext()) {
                        sb.append("• ").append((String) it5.next()).append(IOUtils.LINE_SEPARATOR_UNIX);
                    }
                }
                final String t = (!arrayList3.isEmpty() || z3) ? Tr.t("Hasil pemasangan") : Tr.t("Selesai");
                InstallHelper.UI.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallHelper.2.3
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            progress.dismiss();
                        } catch (Throwable th4) {
                        }
                        if (!InstallHelper.dead(activity)) {
                            PxDialog.info(activity, t, sb.toString().trim());
                        }
                    }
                });
            }
        });
    }

    private static String sanitize(String str) {
        String trim = str.replaceAll("[\\\\/:*?\"<>|]", "_").trim();
        while (trim.startsWith(".")) {
            trim = trim.substring(1);
        }
        return trim.length() == 0 ? "world" : trim;
    }

    private static void deleteRecursive(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                deleteRecursive(file2);
            }
        }
        file.delete();
    }

    static String extractWorld(File file, File file2, String str) throws IOException {
        boolean z;
        File file3;
        int i;
        ZipFile zipFile = new ZipFile(file);
        int i2 = Integer.MAX_VALUE;
        try {
            Enumeration<? extends ZipEntry> entries = zipFile.entries();
            String str2 = null;
            while (entries.hasMoreElements()) {
                ZipEntry nextElement = entries.nextElement();
                String replace = nextElement.getName().replace(IOUtils.DIR_SEPARATOR_WINDOWS, IOUtils.DIR_SEPARATOR_UNIX);
                if (!nextElement.isDirectory() && replace.endsWith("level.dat")) {
                    String substring = replace.substring(0, replace.length() - "level.dat".length());
                    if (substring.length() == 0 || substring.endsWith("/")) {
                        i = 0;
                        for (int i3 = 0; i3 < substring.length(); i3++) {
                            if (substring.charAt(i3) == '/') {
                                i++;
                            }
                        }
                        if (i < i2) {
                            str2 = substring;
                            i2 = i;
                        }
                    }
                    i = i2;
                    i2 = i;
                }
            }
            if (str2 == null) {
                throw new IOException(Tr.t("File ini bukan world Minecraft (level.dat tidak ditemukan)"));
            }
            if (str2.length() != 0) {
                String substring2 = str2.substring(0, str2.length() - 1);
                str = substring2.substring(substring2.lastIndexOf(47) + 1);
            }
            String sanitize = sanitize(str);
            if (!file2.isDirectory() && !file2.mkdirs()) {
                throw new IOException(Tr.t("Tidak bisa membuat folder saves"));
            }
            File file4 = new File(file2, sanitize);
            int i4 = 2;
            while (file4.exists()) {
                try {
                    File file5 = new File(file2, sanitize + "-" + i4);
                    i4++;
                    file4 = file5;
                } catch (Throwable th) {
                    th = th;
                    z = false;
                    file3 = file4;
                }
            }
            if (!file4.mkdirs()) {
                throw new IOException(Tr.t("Tidak bisa membuat folder world"));
            }
            String str3 = file4.getCanonicalPath() + File.separator;
            Enumeration<? extends ZipEntry> entries2 = zipFile.entries();
            byte[] bArr = new byte[16384];
            while (entries2.hasMoreElements()) {
                ZipEntry nextElement2 = entries2.nextElement();
                String replace2 = nextElement2.getName().replace(IOUtils.DIR_SEPARATOR_WINDOWS, IOUtils.DIR_SEPARATOR_UNIX);
                if (replace2.startsWith(str2)) {
                    String substring3 = replace2.substring(str2.length());
                    if (substring3.length() != 0) {
                        File file6 = new File(file4, substring3);
                        if (!file6.getCanonicalPath().startsWith(str3)) {
                            throw new IOException(Tr.t("Isi zip tidak aman, dibatalkan"));
                        }
                        if (nextElement2.isDirectory()) {
                            file6.mkdirs();
                        } else {
                            File parentFile = file6.getParentFile();
                            if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
                                throw new IOException(Tr.t("Gagal membuat folder ") + parentFile);
                            }
                            InputStream inputStream = zipFile.getInputStream(nextElement2);
                            try {
                                FileOutputStream fileOutputStream = new FileOutputStream(file6);
                                while (true) {
                                    try {
                                        int read = inputStream.read(bArr);
                                        if (read <= 0) {
                                            break;
                                        }
                                        fileOutputStream.write(bArr, 0, read);
                                    } finally {
                                    }
                                }
                            } finally {
                                inputStream.close();
                            }
                        }
                    } else {
                        continue;
                    }
                }
            }
            z = true;
            try {
                String name = file4.getName();
                zipFile.close();
                return name;
            } catch (Throwable th2) {
                th = th2;
                file3 = file4;
                zipFile.close();
                if (!z && file3 != null) {
                    deleteRecursive(file3);
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            z = false;
            file3 = null;
        }
    }
}
