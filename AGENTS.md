# AGENTS.md — WTP Technical & Operational Handbook (CPS `P1GB`)

Panduan penulisan & tata kelola buku Quarto di `~/books/wtp-handbook/`. Wajib dibaca sebelum menyusun atau merevisi bab mana pun.

## 1. Identitas, Nada & Gaya Bahasa
- **Judul**: WTP Technical & Operational Handbook — CPS `P1GB` (1 × 660 MW)
- **Bahasa**: Bahasa Indonesia teknis yang formal, objektif, dan profesional; pertahankan istilah teknis baku dalam bahasa Inggris (*backwash, air scour, fouling, scaling, salt rejection, recovery, ΔP, SDI, ORP, CIP*).
- **Aksesibilitas Pembaca**: Setiap bab unit proses dibuka dengan paragraf pengantar konseptual yang jernih (tanpa label informal seperti *"Untuk Pemula/KP"*) agar mudah diikuti oleh pembaca lintas level—mulai dari engineer, chemist, operator senior, hingga peserta praktik lapangan—sembari tetap menjaga wibawa dokumen teknis. Istilah teknis penting didaftarkan ke `appendices/app-d-glossary.qmd`.
- **Etika Komparasi Referensi (WAJIB)**: Jangan menggunakan bahasa yang terkesan menjatuhkan atau menyalahkan antar dokumen (O&M Manual, TDS, maupun EPRI). Gunakan frasa objektif dan konstruktif, misalnya: *"EPRI menetapkan batas kemurnian yang lebih ketat"*, *"sebagai pengayaan terhadap spesifikasi desain O&M"*, atau *"catatan penyelarasan yang perlu diverifikasi terhadap kondisi aktual"*.

## 2. Aturan Sumber & Sitasi (WAJIB)
- **Zero angka & klaim tanpa verifikasi**: Setiap angka desain, setpoint, dimensi, batas kontrol, maupun klaim faktual/perbandingan industri HARUS diverifikasi langsung dari file sumber di `~/references/`. Jangan menggeneralisasi konteks geografis EPRI (yang berbasis pembangkit Amerika Serikat) seolah-olah berlaku umum di Indonesia tanpa menyebut konteks aslinya.
- **Format sitasi wajib**:
  - Plant TDS: `[TDS Rev.1B, Sec. X / hal. Y]`
  - Plant O&M: `[O&M WTP Vol.1, hal. X]`
  - Standar EPRI: `[EPRI 1019635, Sec. X.Y / Table X-Y, hal. X-Y]`
  - Catatan lapangan: `[CPS Note: nama-file.md]`
- **Hierarki otoritas**: Untuk setpoint operasi harian, **TDS/O&M Plant (`P1GB`) > EPRI 1019635**. Bila ada selisih (antara TDS, O&M, PLC aktual, dan EPRI), tampilkan keduanya secara transparan dan catat dalam callout `warning` + daftarkan di Bab 12 (`12-troubleshooting-gap-register.qmd`).

## 3. Sistem Callout 3-Lapisan
- `::: {.callout-note title="Plant Design Basis — CPS P1GB"}` → Spesifikasi TDS/O&M, KKS, setpoint.
- `::: {.callout-tip title="Standar & Teori — EPRI 1019635"}` → Prinsip kerja, batas kontrol & best practice EPRI.
- `::: {.callout-warning title="Catatan Penyelarasan & Verifikasi Teknis"}` → Penyelarasan angka/parameter antara TDS, O&M, kondisi aktual, dan EPRI secara objektif.
- `::: {.callout-caution title="Peringatan Operasi & Interlock"}` → Proteksi kritis, risiko trip/kerusakan.

## 4. Peta Sumber per Bab (*Source Mapping Matrix*)

Semua path standar berada di `~/references/standards/epri-2010-makeup-water/`, plant basis di `~/references/om-manual/wtp/`, dan catatan di `~/notes/01-engineering/water-treatment/`.

| Bab | File Buku | Plant Basis (`om-manual/wtp/`) | EPRI 1019635 (`epri-2010-makeup-water/`) | Catatan CPS (`~/notes/`) |
|---|---|---|---|---|
| 01 | `chapters/01-overview-makeup-limits.qmd` | `01-technical-data-sheet.md` (Design Basis), `02-om-manual.md` (System Overview) | `01-makeup-limits-and-guideline-overview.md`, `02-makeup-treatment-process-selection-and.md` | — |
| 02 | `chapters/02-seawater-characteristics.qmd` | `01-technical-data-sheet.md` (SWSP & Raw Water), `02-om-manual.md` (Inlet Sea Water Quality) | `02-makeup-treatment-process-selection-and.md` (Sec. 2) | `seawater-turbidity-media-filter.md` |
| 03 | `chapters/03-chlorination-bio-control.qmd` | `Hypochlorination Manual` *(pending)*, `02-om-manual.md` (NaOCl Dosing & Chlorine Limits) | `03-biological-control-and-oxidation.md`, `06-removal-of-oxidants-and-oxidation-byproducts.md` | — |
| 04 | `chapters/04-coagulation-pcf.qmd` | `01-technical-data-sheet.md` (Static Mixer, PCF), `02-om-manual.md` (Coagulation & PCF) | `04-clarification-and-chemical-softening.md`, `07-membrane-ultrafiltration-and-microfiltration.md` | — |
| 05 | `chapters/05-granular-media-dmf-psf.qmd` | `01-technical-data-sheet.md` (DMF & PSF), `02-om-manual.md` (hal. 87, 100–101) | `05-granular-media-filtration.md`, `appendix-a-requirements-for-chemicals-and-media-used-in.md` | `media-filter-plant-basis.md`, `media-filter-backwash-standard.md`, `dmf-media-design-epri.md` |
| 06 | `chapters/06-basin-dechlor-cartridge.qmd` | `01-technical-data-sheet.md` (FWB, SBS, CF), `02-om-manual.md` (Dechlorination & Cartridge) | `06-removal-of-oxidants-and-oxidation-byproducts.md`, `07-membrane-ultrafiltration-and-microfiltration.md` | — |
| 07 | `chapters/07-swro.qmd` | `01-technical-data-sheet.md` (SWRO 3 Train), `02-om-manual.md` (SWRO Operation & CIP) | `08-reverse-osmosis-and-nanofiltration.md`, `16-membrane-selection-and-system-evaluation.md`, `appendix-f-two-pass-reverse-osmosis-system.md` | `osmotic-pressure.md`, `swro-membrane-swc3-vs-swc5ld.md` |
| 08 | `chapters/08-bwro-degas.qmd` | `01-technical-data-sheet.md` (BWRO 2 Train), `02-om-manual.md` (BWRO Operation) | `08-reverse-osmosis-and-nanofiltration.md`, `12-degasification.md`, `appendix-f-two-pass-reverse-osmosis-system.md` | — |
| 09 | `chapters/09-mbp-regeneration.qmd` | `01-technical-data-sheet.md` (MBP 2×50%), `02-om-manual.md` (MBP & Regeneration) | `10-ion-exchange.md`, `15-resin-selection-guidelines.md`, `appendix-a-requirements-for-chemicals-and-media-used-in.md` | `resin-life-time.md` |
| 10 | `chapters/10-demin-storage.qmd` | `01-technical-data-sheet.md` (Demin Tank), `02-om-manual.md` (Storage & Distribution) | `14-treated-water-storage.md` | — |
| 11 | `chapters/11-performance-monitoring.qmd` | `02-om-manual.md` (Sampling & Monitoring), `~/agent-tools/cps-wtp-analysis/` | `17-performance-monitoring-guidance.md` | — |
| 12 | `chapters/12-troubleshooting-gap-register.qmd` | Kompilasi gap seluruh bab + `02-om-manual.md` (Troubleshooting) | Kompilasi troubleshooting EPRI | `~/notes/07-cases/` |

## 5. Build & Distribusi
Jalankan dari root proyek (`~/books/wtp-handbook/`):
```bash
bash scripts/build.sh          # Build HTML + PDF (Typst) + mirror ke D:\agent-output\books\wtp-handbook\
bash scripts/build.sh --docx   # Tambahkan juga output DOCX
```
