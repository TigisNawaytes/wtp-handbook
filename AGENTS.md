# AGENTS.md — WTP Technical & Operational Handbook (CPS P1GB & P1PU)

## Prinsip Utama
1. **Arsitektur Process-Flow BAB + Pola 4 Bab per Lapisan (Model Acuan = BAB II)**:
   - Struktur utama buku mengikuti alur proses WTP (**BAB I–VI**, 6 BAB + **Lampiran A–G**).
   - **WAJIB mengikuti pola BAB II untuk setiap BAB proses (BAB II, III, IV, dst.)**: pecah tiap BAB proses menjadi **4 file/bab berurutan berdasarkan lapisan pengetahuan**:
     1. **Bab 1 (General Knowledge)**: Teori dasar, mekanisme proses, dan standar `EPRI 1019635`.
     2. **Bab 2 (Technical Design Knowledge)**: 9 dimensi desain plant CPS (`TDS`, `O&M`, PFD, kapasitas, hidrolika, material, *chemical dosing*, I&C/interlock, *operating envelope*, keterbatasan).
     3. **Bab 3 (Operation & Maintenance Knowledge)**: *Start-up*, normal + *performance monitoring*, *shutdown/standby/preservation*, serta *intermittent actions* (*acid cleaning*, *jar test*, *backwash*, CIP, regenerasi, penggantian elemen).
     4. **Bab 4 (Troubleshooting & Case Study)**: Matriks troubleshooting terpadu + studi kasus operasional nyata CPS (`CS-xx`).
   - **Pengecualian proporsional**: Hanya BAB fondasi/pengantar yang secara alamiah tidak memiliki O&M/cleaning (mis. BAB I air baku) atau BAB lintas-unit (BAB V) yang tidak dipaksakan 4 bab. Dilarang menggabungkan seluruh lapisan menjadi satu file per sub-unit pada BAB proses.
2. **Integritas Teknis**:
   - Dilarang mengarang angka desain, tag KKS, setpoint alarm/trip, atau langkah SOP.
   - Wajib membedakan klasifikasi 9 jenis nilai numerik (*Design, Guaranteed, Normal operating target, Operating limit, Alarm, Trip, Observed, Calculated, Recommendation*).
   - Bila informasi O&M/TDS tidak tersedia, tandai eksplisit **`Perlu verifikasi`** dan catat di `lampiran/app-d-verification-register.qmd`, serta sampaikan kepada pemilik buku.
3. **Bahasa & Gaya Penulisan**:
   - Bahasa Indonesia teknis formal (pertahankan istilah teknik Inggris baku).
   - Perbandingan antar referensi (O&M vs EPRI) harus konstruktif (mis. *"target kemurnian EPRI lebih ketat"*), tidak saling menjatuhkan.
   - Jangan gunakan markup `*italic*` atau `` `code` `` pada judul `# H1` agar sidebar Quarto bersih.
   - Identitas penulis: **Sigit Setyawan — Chemist Engineer, Cirebon Power Services**.
4. **Build & Publish**:
   - Default HTML-first: `bash scripts/build.sh` (atau `bash scripts/build.sh --publish` untuk deploy ke `gh-pages` + mirror ke `/mnt/d/agent-output/books/wtp-handbook/`).
5. **Lokasi Pustaka Sumber**:
   - **Markdown lokal (siap baca)**: `~/references/om-manual/` (`wtp/`, `wwtp/`, `hypo/`) dan `~/references/standards/epri-2010-makeup-water/`.
   - **Master Archive PDF O&M Plant CPS (Drive Z:)**: `/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/` (`12.1 WTP OM/{12.1.1 WTP, 12.1.2 WWTP, 12.1.3 HYPOCHLORINATOR PLANT, 12.1.4 CHEMICAL DOSING (CW COND)}`, `PCF/`, `P&ID WTP Rev 7.pdf`, `12.2 CPP/`, `12.3 LAB/`, `12.5 ENVIRONMENT/`, `12.6 Cooling Tower/`, `WWTP ash pond/`).
6. **Aturan Rinci**: Rujuk `GEMINI.md` dan seluruh dokumen di `docs/` (serta standar lintas buku di `/home/clevraven90/books/_shared/docs/`).
