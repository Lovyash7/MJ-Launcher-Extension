# MJLauncher Extension (fork tidak resmi dari MojoLauncher)

Fork tidak resmi dari [MojoLauncher](https://github.com/MojoLauncher/MojoLauncher) (berbasis PojavLauncher).
Proyek ini **tidak berafiliasi** dengan tim MojoLauncher, Mojang, atau Microsoft. Minecraft adalah merek dagang Mojang AB.
Berdasarkan build `MJLauncher justicia-20261028 (f6c5ae4)`.

## Fitur tambahan
- **Renderer plugin eksternal**: mendeteksi plugin renderer terpasang (format FCL/Zalith V1 dan V2, mis. MobileGL, MobileGlues).
- **Konfigurasi Renderer**: tombol di samping pilihan Renderer, hanya muncul untuk renderer yang punya opsi sendiri.
- **Kecepatan** (Pengaturan > Barang Eksperimental): 25%–100%, memperlambat animasi, dialog, transisi, dan scroll launcher.
- **Skin dan cape akun offline** (Pengaturan): skin 64x64/64x32 (HD sampai 512), cape 64x32 (HD sampai 1024x512), PNG maks 1 MB. Memakai server lokal + authlib-injector bawaan. Hanya terlihat oleh pemain sendiri.
- RAM bawaan lebih besar untuk HP RAM besar, heap awal JVM dibatasi 1 GB, dan laporan penyebab proses terakhir mati (`last_exit_reason.txt`).
- Semua teks tambahan mengikuti bahasa launcher (Inggris bawaan; Indonesia, Spanyol, Portugis-BR, Prancis, Jerman, Rusia, Mandarin, Turki, Vietnam tersedia; bahasa lain memakai Inggris).
- Package berbeda (`git.artdeell.mjlaunch.ext`) sehingga bisa dipasang berdampingan dengan MojoLauncher asli (data terpisah).

## Catatan
- APK ditandatangani dengan kunci debug (bukan kunci resmi MojoLauncher).
- Belum diuji menyeluruh di banyak perangkat. Gunakan dengan risiko sendiri.
- Renderer plugin **tidak disertakan**; pasang sendiri dari sumber resminya.

## Lisensi dan kode sumber
MojoLauncher berlisensi **GNU LGPL v3.0** (lihat `LICENSE`). Fork ini mengikuti lisensi yang sama.
Folder `src/` berisi perubahan terhadap build asli:
- `src/ext-java/` : kode Java tambahan (paket `git.artdeell.mojo.ext`).
- `src/patches/changes-to-decoded-apk.diff` : seluruh perubahan terhadap hasil dekompilasi (apktool) build asli, termasuk smali, resource, dan manifest.
Kode asli ada di https://github.com/MojoLauncher/MojoLauncher.

## Kredit
MojoLauncher/artdeell dan kontributor, PojavLauncher, authlib-injector, serta penulis plugin renderer (MobileGL, MobileGlues).
