# AGENTS.md — WTP Technical & Operational Handbook (CPS P1GB & P1PU)

## Prinsip Utama
1. **Arsitektur Process-Flow BAB + 5 Lapisan di Dalamnya**:
   - Struktur utama buku mengikuti alur proses WTP (**BAB I–V** + **Lampiran A–G**).
   - Di dalam **setiap BAB proses**, konten disusun eksplisit dalam 5 lapisan: (1) *General Knowledge* (EPRI), (2) *Technical Design Knowledge* (9 dimensi desain CPS), (3) *Operation & Maintenance Knowledge* (*start-up*, normal + *performance monitoring*, *shutdown/standby*, *intermittent actions*: *acid cleaning/backwash/CIP/regeneration*), (4) *Troubleshooting*, dan (5) *Case Study*.
   - Terapkan secara proporsional (jangan memaksakan sub-bab O&M/cleaning pada topik yang tidak memilikinya, seperti karakteristik air laut).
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
