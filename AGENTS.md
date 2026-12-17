# AGENTS.md — WTP Technical & Operational Handbook (CPS `P1GB` & `P1PU`)

Panduan cepat proyek Quarto Book di `~/books/wtp-handbook/`. **Wajib dibaca bersama `GEMINI.md` dan seluruh kebijakan di folder `docs/`** (yang merupakan salinan sinkron dari standar seri buku `~/books/_shared/docs/`):

- `GEMINI.md` — Instruksi utama proyek & *safety guardrails*
- `docs/BOOK_ARCHITECTURE.md` — Arsitektur 5 BAB utama & penempatan konten
- `docs/TECHNICAL_SOURCE_POLICY.md` — Hierarki otoritas sumber & klasifikasi 9 kategori angka
- `docs/WRITING_STANDARDS.md` — Bahasa Indonesia teknis formal, 5 callout, tabel, & diagram
- `docs/EDITORIAL_WORKFLOW.md` — Tahapan kerja terkontrol (Stage A–F) & *Definition of Done*
- `docs/CHAPTER_TEMPLATE.md` — Kerangka standar bab unit proses

## Ringkasan Aturan Kritis
1. **Pisahkan 5 Domain Pengetahuan**:
   - **BAB I (`part-1-general/`)**: Teori ilmiah & prinsip teknik umum (EPRI 1019635) — tanpa setpoint/KKS CPS.
   - **BAB II (`part-2-design/`)**: *Site & Technical Design Knowledge* CPS `P1GB` & `P1PU` (9 dimensi desain teknik).
   - **BAB III (`part-3-operation/`)**: *Operation & Maintenance Knowledge* (normal, startup/shutdown, cleaning/backwash/CIP/regenerasi, monitoring).
   - **BAB IV (`part-4-troubleshooting-cases/`)**: Metodologi diagnostik, matriks troubleshooting lintas unit, & studi kasus nyata CPS.
   - **BAB V (`part-5-references/`)**: Register batas terkontrol, KKS, bahan kimia/media, *Verification Register*, *Quick Ref Card*, Glosarium, & *Source Register*.
2. **Zero Angka & Prosedur Mengarang**: Bedakan eksplisit *Design value*, *Guaranteed value*, *Normal operating target*, *Operating limit*, *Alarm setpoint*, *Trip/interlock setpoint*, *Observed value*, *Calculated value*, dan *Recommendation*. Jika sumber belum tersedia, tandai **Perlu verifikasi**.
3. **Zero Duplikasi**: Tulis penjelasan lengkap sekali di lokasi otoritatifnya, lalu hubungkan lewat *cross-reference* Quarto (`@sec-...`).
4. **Etika Komparasi & Konteks Geografis**: Jangan menggunakan bahasa menjatuhkan antar referensi; sebut konteks `(US)` bila merujuk survei EPRI Amerika Serikat.

## Build & Publish
```bash
bash scripts/build.sh            # Build HTML + mirror ke D:\agent-output\books\wtp-handbook\
bash scripts/build.sh --publish  # Build HTML + mirror + deploy ke https://tigisnawaytes.github.io/wtp-handbook/
bash scripts/build.sh --pdf      # Tambahkan render PDF (Typst)
```
