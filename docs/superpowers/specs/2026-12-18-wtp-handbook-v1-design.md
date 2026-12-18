# Design Specification — Penyempurnaan WTP Technical & Operational Handbook (Menuju Edisi 1.0 Lengkap) & Pembaruan Wawasan Agent Global

- **Tanggal:** 18 Desember 2026
- **Penyusun / Pemilik Buku:** Sigit Setyawan — Chemist Engineer, Cirebon Power Services
- **Lingkup Proyek:**
  1. Pembaruan wawasan agent global (OpenCode & Gemini) terkait Master Archive O&M Manual konstruksi Chemist & Environment di Drive Z.
  2. Ekstraksi modular 6 dokumen konstruksi kunci WTP (`P1GB`) dari Drive Z ke `~/references/om-manual/wtp/` + ringkasan benchmark WTP dari `The Nalco Water Handbook (4th Ed.)` ke `~/references/standards/nalco-4th-ed-wtp-extract.md`.
  3. Penyempurnaan menyeluruh konten `wtp-handbook` (BAB I–VI, Lampiran A–G, konsep **Benchmark Berimbang** `CPS Design vs Aktual vs EPRI 1019635 • Kucera 2015 • Nalco 4th Ed.`, dan sinkronisasi dokumen arsitektur 6 BAB) menuju Edisi 1.0 Lengkap tanpa *placeholder*.

---

## 1. Latar Belakang & Tujuan

Evaluasi konten terhadap 21 bab dan 7 lampiran `wtp-handbook` menunjukkan fondasi yang sudah sangat solid (~80–85% matang) pada arsitektur 6 BAB × 4 lapisan pengetahuan, integritas teknis (`ALIGN`/`VER`), dan integrasi data historis 10 tahun lapangan CPS. Namun ditemukan dua akar kesenjangan utama:

1. **Pustaka Markdown lokal `~/references/om-manual/wtp/` baru mencakup 2 file** (`01-technical-data-sheet.md` dan `02-om-manual.md` Vol. 1 of 27), sedangkan belasan lampiran konstruksi resmi (`Equipment List`, `Instrument Set Point List Rev.3 As-Built`, `Control Valve List Rev.2`, `Valve List Rev.3`, `Control Loop & Logic Diagram Rev.1`, `Appendix S — RO Projections`, `Appendix Q — MB Calculation`, `Appendix M — Chemical Consumption List P1GB`, dan `Appendix N1 — Hydranautics TSB107.18`) tersedia lengkap di Drive Z (`/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/12.1 WTP OM/12.1.1 WTP/O&M Water Treatment System REV 0/`) namun belum diekstrak.
2. **Ketimpangan kelengkapan konten buku:** 3 lampiran (`app-b`, `app-c`, `app-e`) masih berupa *placeholder* kosong "Tahap 2B", `app-a` belum mencakup RO/MBP/Storage, BAB VI masih tipis (38–58 baris/file termasuk ringkasan CS-06 dan tangki penyimpanan), serta BAB III–V belum memiliki kedalaman Tag KKS, tabel *alarm/trip/interlock PLC*, dan *worked examples* setara BAB II (`P1PU`).

**Tujuan Desain Ini:**
- Mengunci pengetahuan lokasi Master Archive O&M Manual konstruksi Chemist & Environment pada seluruh agent global (OpenCode & Gemini).
- Membangun arsip Markdown lokal modular dan akurat untuk seluruh data konstruksi kunci `P1GB` serta ekstraksi benchmark WTP terverifikasi dari `The Nalco Water Handbook (4th Ed.)` melengkapi `EPRI 1019635` dan `Kucera (2015)`.
- Menuntaskan seluruh bab dan lampiran `wtp-handbook` hingga siap rilis Edisi 1.0 dengan 0 *placeholder*, 100% angka terverifikasi sumber resmi, pemisahan tegas antara basis desain konstruksi vs kondisi operasi aktual CPS, serta **konsep *Benchmark* Berimbang di setiap BAB proses** (*Plant Design CPS vs Aktual Lapangan vs Standar Industri: `EPRI 1019635`, `Kucera (2015)`, dan `Nalco Water Handbook 4th Ed.`*).

---

## 2. Arsitektur & Komponen Perubahan

Pekerjaan dibagi ke dalam **3 unit kerja terisolasi** yang saling berurutan (*staged*):

### Unit 1 — Pembaruan Wawasan Agent Global (OpenCode & Gemini)

Memastikan seluruh sesi agent di OpenCode maupun Gemini secara otomatis mengetahui bahwa folder `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual\` (`/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/`) adalah **referensi lengkap O&M Manual konstruksi departemen Chemist & Environment**.

| File Target | Perubahan Spesifik |
|---|---|
| `~/.config/opencode/AGENTS.md` | Perkaya bagian `## Master Archive O&M Manual Plant CPS (Drive Z:)` dengan pernyataan eksplisit sebagai **referensi lengkap O&M Manual konstruksi Chemist & Environment**, tambahkan daftar dokumen kunci di `12.1.1 WTP` (Equipment List, Setpoint List Rev.3, Control Valve/Valve List, Control Loop & Logic Diagram Rev.1, RO Projections, MB Calc, Chemical Consumption List, Hydranautics TSB107.18), serta aturan wajib memeriksa arsip Drive Z sebelum menandai data plant sebagai `Perlu verifikasi`. |
| `~/.config/opencode/architecture.md` | Sinkronkan entri referensi `~/references/om-manual/` dan Master Archive Drive Z `12. OM Manual` agar konsisten dengan `AGENTS.md`. |
| `~/.gemini/GEMINI.md` | Tambahkan entri baru pada bagian `## Konteks Komputer & Protokol Sistem` yang mencatat lokasi Windows (`Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual\`) dan WSL (`/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/`) sebagai referensi lengkap O&M Manual konstruksi Chemist & Environment (WTP, WWTP, Hypochlorinator, Chemical Dosing, CPP, Lab, Environment/CEMS, Cooling Tower, PCF, Ash Pond) beserta lokasi versi Markdown lokal (`~/references/om-manual/INDEX.md`). |

---

### Unit 2 — Ekstraksi Pustaka Referensi Lokal Modular (`~/references/om-manual/wtp/`)

Mengekstrak dokumen resmi konstruksi `P1GB` dari `/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/12.1 WTP OM/12.1.1 WTP/O&M Water Treatment System REV 0/` menjadi **6 file Markdown terkurasi** dan memperbarui indeks pusatnya:

| File Output di `~/references/om-manual/wtp/` | Sumber PDF Resmi Drive Z | Isi Terkurasi & Batas Cakupan |
|---|---|---|
| `03-equipment-list.md` | `T07119-XV00-P1GB-120001-Equipment List_WTP rev0 9of 27.pdf` (5 hal.) | 100% daftar Tag KKS peralatan, nama peralatan, kuantitas, dan catatan (*scope Doosan*, dll.) terkelompok per sub-sistem proses. |
| `04-instrument-setpoint-list.md` | `T07119-YL21-P1GB-120001-Instrument Set Point List_WTP Rev3 9 of 27.pdf` (6 hal., *As-Built*) | 100% dari 94 instrumen: P&ID ref, Tag KKS, deskripsi, tipe instrumen, I/O, fungsi (`I/C/R/A/Z`), *operating range*, satuan, batas `HH/H/L/LL`, dan *setpoint* (termasuk tangki `BWST #A/#B`, `FWST`, dan `Demin Tank #A/#B`). |
| `05-control-valve-and-logic-summary.md` | `T07119-XN00-P1GB-120002- COntrol Valve List Rev2 9 of 27.pdf` (7 hal.), `T07119-YF00-P1GB-120001_CONTROL LOOP & LOGIC DIAGRAM_Attach 1 of 27 (prima).pdf` (Rev.1), & `Valve List Rev3` (port kunci) | 100% dari 114 *control valve* (SOV/FCV/PCV beserta *Fail Close/Fail Lock*, ukuran, material); ringkasan terverifikasi logika *sequence* & *interlock* PLC (DMF/PSF *BackwashModeStep* + *ServiceModeStep* Step 2 *Rinse*, *auto-dump* `P1GBK33AA051`, trip `SWRO HPP` & `BWRO HPP`, *permissive* pompa kimia/MBP/Neutralization Pit); serta ringkasan *sampling needle valves* profiling RO (`P1GBF10/20/30AA601–610` & `P1GBF40/50AA601–603`). |
| `06-ro-projections-and-cip-tsb107.md` | `Appendix S - RO PROJECTIONS 15 of 27.pdf` (12 hal.) & `Appendix N1 - Membrane Cleaning Procedure1 15 of 27.pdf` (15 hal., Hydranautics `TSB107.18`) | Tabel proyeksi desain resmi Hydranautics Cirebon SWRO (`SWC3+`, `10×6`, `13,6 LMH`) & BWRO (`ESPA2`, `2×4+1×4`, `32,5 LMH`) pada suhu `25 / 30 / 31,5 °C` (ion balance, tekanan, *flux* per elemen, *beta*, saturasi `CaSO₄/BaSO₄/SiO₂/LSI`); serta ringkasan lengkap `TSB107.18` (matriks troubleshooting Table 1, 7 formulasi kimia CIP Table 2–3, batas suhu-pH spesifik `SWC` & `ESPA2` Table 4, flow/volume Table 5–6, dan prosedur CIP). |
| `07-mb-calculation.md` | `Appendix Q - MB CALC 15 of 27.pdf` (2 hal., Wabag–Rohm & Haas) | Analisis air influen (`0,202 meq/L`, `24 µS/cm`), parameter resin `Amberjet 1000H` (`650 L`, `0,92 eq/L`) & `Amberjet 4200Cl` (`1.300 L`, `0,50 eq/L`), laju `14 BV/h`, regeneran `5,0% HCl` & `4,0% NaOH (32 °C)`, volume dilusi/displacement/fast rinse (`44,1 m³`)/backwash (`5,9 m³`), dan tinggi bed *shrunk/swollen/end-of-run*. |
| `08-chemical-consumption-p1gb.md` | `Appendix M - Chemical Consumption 15 of 27.pdf` (`T07119-XL00-P1GB-120007 Rev.0`, 3 hal.) | Tabel utuh konsumsi 10 sistem dosing kimia `P1GB` (dosis ppm, konsentrasi dosing, `kg/h`, konsentrasi komersial, konsumsi harian/bulanan/tahunan), takaran kimia 1 siklus CIP RO per train, dan konsumsi regenerasi MBP (`196,97 kg HCl 33%` & `270,83 kg NaOH 48% Rayon Grade`). *(Catatan: dipastikan memakai dokumen `P1GB`, bukan file `P1GN` milik WWTP.)* |

**Pembaruan `~/references/om-manual/INDEX.md` & Indeks Benchmark Standar (`~/references/standards/`):**
- Tambahkan tabel ke-6 file baru pada seksi `## WTP — Water Treatment Plant (P1GB)` di `~/references/om-manual/INDEX.md`, dan perbarui catatan peringatan *rinse* DMF/PSF dengan klarifikasi dari Logic Diagram Rev. 1 (Step 2 pada `ServiceModeStep`).
- Daftarkan **`Kucera (2015)`** (`kucera-2015-reverse-osmosis/INDEX.md`) dan **`The Nalco Water Handbook (4th Ed.)`** (`/mnt/d/Handbook/The Nalco water handbook 4th edition.pdf` — ekstrak ringkasan benchmark terverifikasi Ch. 3, 5, 6, 7, 8, & 19 ke `~/references/standards/nalco-4th-ed-wtp-extract.md` menggunakan `PyPDF2` agar seluruh sitasi angka/halaman Nalco 100% terverifikasi langsung dari PDF asli) pada `~/references/standards/INDEX.md`.

---

### Unit 3 — Penyempurnaan Konten `wtp-handbook` & Konsep Benchmark Berimbang (Menuju Edisi 1.0 Lengkap)

Seluruh penyuntingan mengikuti prinsip integritas teknis `AGENTS.md` & `docs/WRITING_STANDARDS.md`: memisahkan 9 klasifikasi nilai numerik, mempertahankan 5 format *callout* standar, menghindari markup *italic/code* pada `# H1`, dan membedakan tegas basis desain konstruksi vs kondisi operasi aktual CPS.

#### Invarian Arsitektur Wajib (Susunan BAB & 4 Lapisan Tidak Diubah)
- **Dilarang mengubah susunan BAB, jumlah file, maupun urutan navigasi di `_quarto.yml`** (tetap persis 21 bab pada BAB I–VI + 7 Lampiran A–G sebagaimana kondisi saat ini).
- **Struktur 4 lapisan pengetahuan pada setiap BAB proses wajib dipertahankan persis seperti sebelumnya:**
  1. **Bab Lapisan 1 — General Knowledge** (teori dasar, mekanisme proses, dan standar industri `EPRI 1019635`, `Kucera 2015`, `Nalco 4th Ed.`).
  2. **Bab Lapisan 2 — Technical Design Knowledge** (9 dimensi desain plant CPS + sub-bab *Benchmark* Desain CPS vs Aktual vs Standar Industri ditempatkan di dalam bab ini).
  3. **Bab Lapisan 3 — Operation & Maintenance Knowledge** (*Start-up*, operasi normal & *performance monitoring*, *shutdown/standby/preservation*, serta *intermittent actions*: *acid cleaning*, *jar test*, *backwash*, CIP, regenerasi, *chemical cleaning*).
  4. **Bab Lapisan 4 — Troubleshooting & Case Study** (matriks troubleshooting terpadu + studi kasus aktual CPS `CS-xx`).
- Seluruh pengayaan (Tag KKS, setpoint/interlock PLC, proyeksi RO, kalkulasi MB, *worked examples*, dan tabel benchmark multi-standar) disisipkan **ke dalam lapisan/file yang sesuai** tanpa memecah, menggabungkan, atau menggeser urutan bab eksisting.

#### 3.0 Kerangka Wajib: Benchmark Berimbang Lintas BAB (*CPS Design vs Aktual vs EPRI • Kucera • Nalco*)
Agar buku tetap memiliki keseimbangan pedagogis antara **teori/standar industri** dan **realitas desain/operasi CPS** (melanjutkan model benchmark BAB I secara konsisten di seluruh tema proses yang sudah dibagi), setiap BAB proses (**BAB II–VI**) wajib memuat **sub-bab & tabel *Benchmark* Terstruktur** yang membandingkan secara konstruktif:
1. **Basis Desain Konstruksi CPS** (`TDS Rev.1B`, `O&M Manual`, `Appendix S/Q/M`, `Setpoint Rev.3`),
2. **Kondisi Operasi Aktual Lapangan CPS** (data historis & praktik harian), dan
3. **Standar & *Best Practice* Industri** sesuai tema masing-masing BAB:

| Tema BAB | Rujukan Benchmark `EPRI 1019635` | Rujukan Benchmark `Kucera (2015)` (*RO*) | Rujukan Benchmark `Nalco Water Handbook (4th Ed.)` | Fokus Parameter yang Di-Benchmark |
|---|---|---|---|---|
| **BAB I** (*Air Baku & Target Kemurnian*) | `Sec. 1 (Table 1-4)` & `Sec. 2` *(sudah ada)* | `Ch. 7` (*RO Feed Water Quality Guidelines*) | `Ch. 2–3` (*Desalination; River Meets Ocean*) & `Ch. 4–5` (*Impurities & Macrofouling*) | Target kemurnian *makeup*, dinamika muara sungai–laut dangkal Cirebon, dan ambang umpan RO. |
| **BAB II** (*Hipoklorinasi `P1PU`*) | `Sec. 3` (*Biological Control, On-Site Electrochlorination, THM*) | `Ch. 8.3` (*Chlorination & Oxidant Limits prior to RO*) | `Ch. 5` (*Macrofouling*) & `Ch. 19` (*Oxidizing Biocides & Macrofouling Control*) | Dosis CLDC (`0,2–0,4 mg/L`), konsentrasi sel (`~2.000 mg/L`), waktu kontak, efisiensi arus & energi, serta pencegahan *macrofouling* vs risiko THM/membran RO. |
| **BAB III** (*Pre-Treatment*) | `Sec. 4` (*In-Line Coagulation*), `Sec. 5` (*Granular Media Filtration*), `Sec. 6` (*Dechlorination*), `Sec. 7` (*Cartridge Filter*) | `Ch. 7–8` (*Feed Water SDI/Turbidity/Fe, Coagulation, Media Filter, Dechlorination `1,8–3×`, Cartridge `5 µm`*) | `Ch. 6` (*Clarification, Direct/In-Line Filtration, Zeta Potential, Media Beds & Backwash*) & `Ch. 24` (*Dechlorination*) | Laju filtrasi `10 m/h`, *in-line* vs konvensional, bed depth & *freeboard*, laju *backwash* `30 m/h` vs aktual `22 m/h`, *air scour* `55 Nm³/h·m²`, rasio SBS, dan batas ΔP *cartridge filter* `0,5 bar`. |
| **BAB IV** (*Desalinasi SWRO & BWRO*) | `Sec. 8` (*Flux Table 8-7*, *I&C Table 8-8*, *CIP Tables 8-10..14*), `Sec. 16`, `App. F` (*Two-Pass RO*) | `Ch. 6, 9, 10, 11–14` (*Skid Design, Flux/Recovery/Beta, Normalization, CIP Sizing/6-Step, Lay-Up, Probing/Autopsy*) | `Ch. 8` (*Membrane Separation — RO/NF Design, Recovery, Scaling & Cleaning*) | *Average flux* SWRO `13,6 LMH` & BWRO `32,5 LMH`, *recovery* `35% / 85%`, *beta* `1,04 / 1,32`, *CIP tank/pump sizing*, *acid/antiscalant dosing*, dan *CIP trigger* `10–15%`. |
| **BAB V** (*Demineralisasi MBP*) | `Sec. 10` (*Ion Exchange Dosage, Cleaning Table 10-5, Diagnostics Tables 10-7/10-8*) & `Sec. 15` (*Resin Selection & UPS*) | `Ch. 15–17` (*Pengaruh `CO₂` permeate RO terhadap beban polisher*) | `Ch. 7` (*Ion Exchange: Mixed-Bed Demineralizing, Expected Length of Service, Annual Resin Analysis, Annual Regen Profile*) | *Linear velocity* `21 m/h` (`14 BV/h`), rasio kation:anion `1:2`, *regenerant dosage* `100 kg/m³` (`5% HCl` & `4% NaOH @ 32 °C`), *fast rinse* `44,1 m³`, batas ΔP `0,7–0,8 bar`, umur resin (`≤ 5 thn` anion vs `10–15 thn` kation), & program uji lab tahunan. |
| **BAB VI** (*Storage, Monitoring & KPI*) | `Sec. 14` (*Treated Water Storage*), `Sec. 17` (*Performance Monitoring Tables 17-3..7*), `App. E` (*Emergency Water*) | `Ch. 11 & 14` (*RO Trending & Systematic Diagnostics*) | `Ch. 7–8` (*Monitoring Service Performance*) & `Ch. 21` (*Water Management Programs*) | Proteksi tangki demin (`CO₂/O₂`), kecukupan 19 *online analyzer* + *grab sample validation*, dan protokol *start-up* kontingensi pasca-MOH. |

#### 3.1 BAB I & BAB II — Fondasi & Hipoklorinasi (`01`, `02`, `03`, `04`)
- **`01-overview-makeup-limits.qmd` & Aset Diagram P&ID SVG (`WTP Overall Flow Process.svg`):**
  - Salin `/mnt/d/agent-input/books Asset/WTP-Hanbook/WTP Overall Flow Process.svg` (`1579 × 1091 px`, ekspor draw.io) ke `wtp-handbook/assets/wtp-overall-flow-process.svg` dan tampilkan pada sub-bab **Diagram Alur Proses Besar (`P1GB`)** di `01-overview-makeup-limits.qmd` (berdampingan atau melengkapi diagram alur ringkas, dengan caption + sumber *Author-created PFD schematic via draw.io*).
  - Aktifkan **`lightbox: auto`** pada bagian `format: html:` di `_quarto.yml` dan tambahkan kelas CSS `.wtp-svg-diagram` (kanvas putih bersih + `color-scheme: light` di `styles/book-components.scss`) agar diagram draw.io yang memakai `light-dark(...)` + `<foreignObject>` tetap beresolusi tajam, dapat di-zoom layar penuh (klik), dan kontras sempurna baik di mode Light maupun Dark. *(Catatan: dicatat juga pada laporan uji agar 2 label minor di file draw.io — `Filtered Water Based` → `Filtered Water Basin` dan `BWRO Feed Pump` — dapat diperbaiki langsung oleh pemilik buku di draw.io kapan saja.)*
  - Koreksi minor deskripsi *Potable Water System* (`hal. 59`): selaraskan basis desain Wabag (*remineralization/pH adjustment* dengan `Ca(OH)₂`, `Na₂CO₃`, dan `HCl` per `Chemical Consumption List P1GB`) sekaligus berikan rujukan eksplisit ke kondisi aktual lapangan bahwa **remineralisasi *potable water* dan *service water* tidak dilakukan di plant aktual** (`ALIGN-08`, @sec-demin-storage).
- **`02-seawater-characteristics.qmd`:** Tambahkan pengayaan benchmark `Nalco Ch. 3` (*Water Quality When River Meets Ocean*) dan `Kucera Ch. 7` (*Water Quality Guidelines* untuk umpan RO: SDI, turbidity, TOC, Fe) untuk memperjelas gap air laut muara Sungai Kanci–Citemu terhadap kriteria desain standar umpan SWRO.
- **`03-biocontrol-macrofouling-chemistry.qmd` & `04-p1pu-technical-design.qmd`:** Tambahkan sintesis komparatif `Nalco Ch. 5 & 19` (*Macrofouling & Oxidizing Biocides*) dan `Kucera Ch. 8.3` (*Oxidant impact on RO*), serta **tabel Benchmark Desain `P1PU` vs `EPRI Sec. 3` & `Nalco Ch. 19`** (dosis CLDC, konsentrasi generator, *contact time*, energi spesifik, & batas pelepasan residu).

#### 3.2 BAB III — Pre-Treatment (`08`, `09`, `10`)
- **`08-pretreatment-technical-design.qmd`:**
  - Isi Tag KKS *Static Mixer* (`P1GBK06AM001` — menutup `VER-02`), *Media Traps* DMF (`P1GBB10–40AT001`) & PSF (`P1GBB50–80AT001`), *Filter Backwash Pumps* (`P1GBR12/13AP001`), *Air Scouring Blowers* (`P1GBC10/11AN001`), *Backwash WW Sump* (`P1GBR10BB001`) & *Transfer Pumps* (`P1GBR40/41AP001`), serta agitator & SOV utama.
  - Perbarui kotak verifikasi `VER-03`: dokumentasikan bahwa *Forward Rinse* **terpasang pada logika PLC** (`T07119-YF00-P1GB-120001 Rev.1`, Sheet 5 & 14) sebagai **Step 2 (`2 RINSE MODE`) di dalam `ServiceModeStep`** yang membuka *Drain/Rinse Valve* (`P1GBB14–44AA051` / `P1GBB54–84AA051`) sebelum *Service Outlet Valve* (`P1GBB13–43AA051` / `P1GBB53–83AA051`) terbuka di Step 3. *(Selisih kedalaman bed `1.000` vs `1.150 mm` dan rezim media `mesh 8×16` tetap tercatat sebagai catatan penyelarasan aktif.)*
  - Tambahkan tabel **Alarm, Setpoint & Interlock PLC Pre-Treatment** (dari `Instrument Set Point List Rev.3 As-Built` & `Logic Diagram Rev.1`): turbidity SWSP `H = 14 NTU`, PSF outlet `H = 2 NTU`, ΔP DMF/PSF `H = 1,0 kg/cm²`, FWB level `HH = 3.500 / H = 3.000 / L = 500 mm`, Backwash WW Sump `HH = 3.500 / L = 500 mm`, ORP `SP = +300 mV / H = +400 mV`, ΔP Cartridge Filter `H = 0,5 kg/cm²`, dan *Y-strainer* SWSP `H = 0,5 kg/cm²`.
  - Tambahkan **Sub-bab & Tabel Benchmark Desain Pre-Treatment CPS vs Standar Industri (`EPRI Sec. 4–7` • `Kucera Ch. 7–8` • `Nalco Ch. 6 & 24`)**: membandingkan *in-line coagulation*, kecepatan filtrasi `10 m/h`, *bed depth/freeboard*, *backwash rate* (`30 m/h` desain vs `22 m/h` aktual vs *envelope* EPRI/Nalco), *air scour*, rasio dosis SBS (`4 ppm` vs `1,46×` stoikiometri / `1,8–3,0×` Hydranautics & Kucera), dan *cartridge filter* `5 µm` (`0,5 bar`).
- **`07-pretreatment-general-principles.qmd`:** Perkaya penjelasan *Direct/In-Line Filtration* dan *Zeta Potential* dari `Nalco Ch. 6` serta kriteria kualitas air umpan RO dari `Kucera Ch. 7–8` agar Lapisan 1 berimbang.
- **`09-pretreatment-operation-maintenance.qmd`:**
  - Tambahkan sub-bab **Contoh Perhitungan Praktis (*Worked Example 1*): Laju Pompa Dosing Pre-Treatment (`FeCl₃`, Polymer, dan SBS)** yang menghitung laju aliran `kg/h` dan `L/h` dari debit air baku `270 m³/h`, dosis desain (`12 ppm FeCl₃ 10%`, `0,5 ppm Polymer 0,1%`, `4 ppm SBS 10%`), serta validasi silang terhadap `Chemical Consumption List P1GB` (`32,15 kg/h`, `133,94 kg/h`, `10,40 kg/h`) dan kapasitas pompa terpasang (`40 L/h`, `210 L/h`, `13,5 L/h`).
  - Lengkapi penjelasan transisi urutan PLC dari *BackwashModeStep* (17 mnt) ke *ServiceModeStep* (Refill → Rinse → Service).
- **`10-pretreatment-troubleshooting-case.qmd`:**
  - Sinkronkan referensi `VER-03` dan tambahkan tag SOV *off-spec divert* (`P1GBK33AA051`) pada skenario ORP High / klorin bebas lolos.

#### 3.3 BAB IV — Desalinasi RO (`12`, `13`, `14`)
- **`12-ro-technical-design.qmd`:**
  - Lengkapi seluruh Tag KKS peralatan: *Acid Dosing Tank/Pumps SWRO* (`P1GBN15BB001`, `P1GBN16AP001/002`), *Static Mixer SWRO Inlet/Outlet* (`P1GCK30AM001`, `P1GCF35AM001`), *SWRO HP Pumps* (`P1GBK34/35/36AP001`), *SWRO Units* (`P1GBF10/20/30BB001`), *ERD Turbochargers* (`P1GBF10/20/30AZ001`), *Caustic Antar-Pass* (`P1GBN41BB001`, `P1GBN42AP001/002`), *BWRO HP Pumps* (`P1GBK44/45/46AP001`), *BWRO Units* (`P1GBF40/50BB001`), *Permeate Water Pumps* (`P1GBK54/55AP001`), serta *RO Cleaning Skid* (`P1GBP20BB001`, `P1GBP21/22AP001`, `P1GBP20AH001`, `P1GBP20AM001`, `P1GBP40AT001`).
  - Tambahkan tabel **Ringkasan Proyeksi Desain Resmi Hydranautics (`Appendix S`, 25 / 30 / 31,5 °C)** untuk SWRO (`SWC3+`: *feed pressure* `63,4 / 62,0 / 61,7 bar`, *avg flux* `13,6 LMH`, *beta* `1,04`, *permeate TDS* `305–372 mg/L`, `BaSO₄` jenuh `556–642%` yang menjelaskan fungsi krusial *antiscalant* `SHMP 4,5 ppm`) dan BWRO (`ESPA2`: *feed pressure* `12,0 / 10,8 / 10,5 bar`, *avg flux* `32,5 LMH`, *beta* `1,32`, *permeate TDS* `5,7–7,1 mg/L`).
  - Dokumentasikan desain ***Acid Dosing for SWRO*** (`28,2 ppm HCl 33%` untuk menurunkan pH umpan `7,9 → 7,5`) disertai catatan penyelarasan **`ALIGN-10`** (status operasi aktual *acid dosing* perlu dikonfirmasi terhadap praktik antiscalant harian CPS).
  - Tambahkan tabel **Alarm, Setpoint & Interlock PLC SWRO/BWRO/CIP** (`Instrument Set Point List Rev.3` & `Logic Diagram Rev.1` Sheet 19–21, 25–26, 28, 37): *auto-divert* `P1GBK32/33AA051` bila `SWRO feed pH L = 7,5` / `Cond H = 75.000 µS/cm` / `ORP H = 400 mV`; *auto-trip* `SWRO HPP` bila `Suction PS LL = 0,5 kg/cm²g` / `ORP H = 400 mV` / `SWRO Permeate Cond H = 650 µS/cm`; *reject FCV* (`P1GBF13/23/33AA081` SP `58 m³/h`; `P1GBF42/52AA081` SP `2,6 m³/h`); `BWRO Cond H = 20 µS/cm`; `ΔP BWRO H = 2,5 kg/cm²`; suhu tangki CIP `H = 40 °C` (`P1GBP20CT501`).
  - Perbarui bagian `VER-04` menjadi status terverifikasi (`Resolved`), dan tambahkan **Tabel Benchmark Desain SWRO & BWRO CPS vs Standar Industri (`EPRI Sec. 8 & App. F` • `Kucera Ch. 6, 9, 10, 13` • `Nalco Ch. 8`)**: membandingkan *average flux* (`13,6 LMH` SWRO & `32,5 LMH` BWRO), *recovery* (`35% / 85%`), faktor *beta* (`1,04 / 1,32`), *CIP skid sizing* (`4,07 m³` / `85 m³/h`), *array* `10×6` & `2×4+1×4`, serta kontrol *scaling/fouling*.
- **`13-ro-operation-cip.qmd`:**
  - Tambahkan **Worked Example 2 (Perhitungan Praktis Normalisasi Kinerja RO — NPF & NSP)** menggunakan kondisi operasi tipikal SWRO Cirebon (`30 °C` vs `34 °C`, perubahan tekanan umpan & konduktivitas) agar operator/engineer melihat secara konkret bagaimana kenaikan suhu menutupi *fouling* pada data mentah.
  - Perkaya seksi CIP dengan tabel resmi **Hydranautics `TSB107.18` (`Appendix N1`)** — khususnya **Table 4 batas suhu–pH spesifik `SWC4+/SWC5/SWC5-LD` dan `ESPA2`** (menggantikan contoh Dow-FilmTec saja) serta **takaran bahan kimia CIP 1 siklus 1 train CPS (`Appendix M P1GB`)** (`21,24 kg HCl 33%` / `77 kg Citric Acid`, `77 kg STPP + 31,8 kg Na-EDTA`, `1 kg Na-DDBS`, `7,4 kg NaOH 48%`).
- **`14-ro-troubleshooting-case.qmd`:**
  - Lengkapi prosedur *Vessel Profiling* dengan **Tag KKS port *needle sample valve* aktual CPS**: SWRO Train A/B/C masing-masing 10 titik (`P1GBF10/20/30AA601` s.d. `AA610`) dan BWRO Train A/B masing-masing 3 titik (`P1GBF40/50AA601` s.d. `AA603`), serta rujuk `Hydranautics TSB107.18 Table 1` sebagai komplemen `Kucera Table 14.1`.

#### 3.4 BAB V — Demineralisasi MBP (`16`, `17`, `18`)
- **`16-mbp-technical-design.qmd`:**
  - Lengkapi seluruh Tag KKS peralatan sistem MBP & regenerasi (`P1GBF60/70AT001`, `P1GBN01BB001`, `P1GBN29BB001`, `P1GBN29AT501` *CO₂ Absorber*, `P1GBN01/22AT501` *Fume Absorbers*, `P1GBN07/34BB001`, `P1GBN08/35AP001–002`, `P1GBN02/30AP001–002`, `P1GBC30/31AN001`, `P1GBP61/62AP001`, `P1GBR70BB001`, `P1GBR71/72AP001`, serta SOV utama regenerasi).
  - Tambahkan tabel **Parameter Desain Kalkulasi Wabag–Rohm & Haas (`Appendix Q — Annexure III`)** (beban ionik influen `0,202 meq/L` / `24 µS/cm`, *operating capacity* `0,92 eq/L` kation & `0,50 eq/L` anion, *flow-rate* `14 BV/h`, konsentrasi regeneran `5,0% HCl` & `4,0% NaOH @ 32 °C`, rasio stoikiometri `297%` & `503%`, volume air dilusi `1,1/3,0 m³`, *displacement* `2,0/3,9 m³`, *fast rinse* `44,1 m³`, *backwash* `5,9 m³`, dan tinggi bed *shrunk/swollen/end-of-run*) serta jelaskan secara transparan selisih kecil *operating capacity* `TDS Rev.1B` (`0,79 / 0,55 eq/L`) vs `Appendix Q` (`0,92 / 0,50 eq/L`).
  - Tambahkan tabel **Alarm, Setpoint & Interlock PLC MBP** (`Instrument Set Point List Rev.3` & `Logic Diagram Rev.1`): konduktivitas MBP A/B `H = 0,1 µS/cm` (`P1GBF62/72CQ001`, *trip/alarm* `IZA`), Silika outlet `H = 5 ppb` (`P1GBK63CQ001` — lebih ketat dari jaminan `10 ppb`!), pH outlet `L = 6 / H = 8` (`P1GBK63CQ002`), ΔP MBP `H = 0,7 kg/cm²` (`P1GBF62/72CP080`), *Regen Pump FCV* `SP = 16 m³/h` (`P1GBP81CF001`/`AA081`), serta level *Acid/Caustic Storage & Injection Tanks*.
  - Tambahkan **Tabel Benchmark Desain & Manajemen Resin MBP CPS vs Standar Industri (`EPRI Sec. 10 & 15` • `Nalco Ch. 7`)**: membandingkan *linear velocity* (`21 m/h` / `14 BV/h`), rasio kation:anion (`1:2`), *regenerant dosage* (`100 kg/m³` pada `5% HCl` & `4% NaOH @ 32 °C`), *fast rinse* (`44,1 m³`), batas ΔP (`0,7–0,8 bar`), *expected length of service*, serta *annual resin analysis & regeneration profile* (`Nalco Ch. 7`).
- **`17-mbp-operation-regeneration.qmd`:**
  - Lengkapi tabel 6 tahap regenerasi dengan **Tag KKS SOV kunci**, konsentrasi dilusi (`5% HCl` & `4% NaOH`), serta volume air desain tiap tahap dari `Appendix Q`.
  - Tambahkan **Worked Example 3 (Verifikasi Konsumsi Regeneran & Simulasi *Throughput* Siklus $Q = E/L$)**: hitung langkah demi langkah konversi `65 kg HCl 100%` → `196,97 kg HCl 33%` dan `130 kg NaOH 100%` → `270,83 kg NaOH 48%` (`Appendix M P1GB`), ditambah perhitungan pengaruh kenaikan konduktivitas influen BWRO terhadap *throughput* MBP.
- **`18-mbp-troubleshooting-case.qmd`:**
  - Rujuk tag KKS *online silica analyzer* (`P1GBK63CQ001`, alarm `H = 5 ppb`) sebagai *early warning* sebelum mencapai batas jaminan `10 ppb`.

#### 3.5 BAB VI — Penyimpanan, Monitoring & Studi Kasus Terpadu (`19`, `20`, `21`)
- **`19-demin-storage-distribution.qmd`:**
  - Lengkapi tabel **Sistem Penyimpanan & Distribusi CPS** dengan Tag KKS dan batas level `HH/H/L/LL` resmi *As-Built* (`Instrument Set Point List Rev.3`):
    - **BWST #A (`P1GHB10CL001`, `0–8.000 mm`) & #B (`P1GHB20CL001`, `0–12.000 mm`)**: `HH = 7.450 / H = 7.350 / L = 2.600 / LL = 700 mm`.
    - **FWST (`P1GKB10CL001`, `0–12.000 mm`)**: `HH = 7.600 / H = 7.500 / L = 575 / LL = 450 mm`.
    - **Demin Water Tank #A & #B (`P1GHC10/20CL001`, `0–19.000 mm`)**: `HH = 11.290 / H = 11.190 / L = 850 / LL = 490 mm`.
    - *(Volume fisik tangki Scope Doosan yang tidak tercantum di dokumen Wabag tetap ditandai secara jujur sebagai `Perlu verifikasi (dokumen sipil/BOP Doosan)`.)*
  - Perdalam seksi **Potable Water System (`P1GKB20AP001/002`, `P1GKB20AM001`)**: dokumentasikan konfigurasi desain konstruksi (`Ca(OH)₂ 86 ppm`, `Na₂CO₃ 52 ppm`, `HCl 80 ppm`, `NaOCl 3 ppm`, serta analyzer `P1GKB21CQ001–003`) diikuti *callout* tegas kondisi aktual terkonfirmasi pemilik buku (**`ALIGN-08`**: **remineralisasi *potable water*, remineralisasi *service water*, dan klorinasi *potable water* tidak dilakukan/tidak beroperasi di plant aktual**).
  - Tambahkan seksi **Sistem Netralisasi Air Limbah WTP (*Neutralization Pit* `P1GBR70BB001`)**: spesifikasi (`130,05 m³`, *Air Grid* `P1GBC30BR001`, *Neutralization Pumps* `P1GBR71/72AP001` `46 m³/h`), interlock level `P1GBR70CL001` (`HH = 3.000 / H = 2.900 / L = 500 mm`), dan kontrol pH resirkulasi vs pembuangan (`P1GBR83CQ001`, `SP = 7`, batas `6–8`, SOV `P1GBR85AA051` vs `P1GBR84AA051`).
- **`20-performance-monitoring-kpi.qmd`:**
  - Tambahkan tabel **Peta *Online Analyzer* WTP CPS (`P1GB`)** (19 analyzer dari `Instrument Set Point List Rev.3` beserta Tag KKS, range, setpoint/alarm, dan prinsip validasi silang *grab sample*).
  - Tambahkan **Matriks Jadwal Sampling & Pemeliharaan Analitik Rutin** (Operator per shift vs Chemist harian/mingguan/tahunan) lengkap dengan **Benchmark Program Monitoring CPS vs `EPRI Sec. 17` • `Kucera Ch. 11` • `Nalco Ch. 7–8 & 21`**.
- **`21-integrated-troubleshooting-cases.qmd`:**
  - Perluas **Studi Kasus CS-06 (*Start-Up* WTP Pasca-MOH 2022 & 2024)** menjadi 4 sub-kasus bernilai teknis tinggi bersumber langsung dari `~/notes/07-cases/`:
    1. **CS-06A (MOH Jun 2022 — SWMP & Kondisioning SDI):** Turbidity `< 5 NTU`, tetapi butuh **~16 jam** pengkondisian untuk menurunkan `SDI` dari `~6` (membran uji kuning akibat sisa mikroorganisme DMF/PSF) menjadi `< 5`.
    2. **CS-06B (MOH Jun 2022 — Operasi Darurat BWRO Air Gunung):** Koloidal tinggi (risiko cepat *block*), namun *dissolved solids* rendah — tabel data analisis aktual (*Inlet Silica* `900 ppm` → *Outlet BWRO* `pH 5,65`, `SC 5,24 µS/cm`, `Silica 1.191 ppb` → *Outlet MBP* `pH 6,48`, `SC 0,052 µS/cm`, `Silica 2 ppb`).
    3. **CS-06C (MOH Jun 2024 — *Start-Up* Manual Hipoklorinasi `P1PU`):** FCV tanpa feedback auto → start manual via bypass `13 m³/h`, ramp-up arus ke `800 A`, 2 pompa *normal dosing* → tabel verifikasi residu (`Intake 0,53 / SWSP 0,46 / Blowdown 0,51 ppm FRC`) → rekomendasi prosedur start: kondisikan klorinasi air laut `> 0,2 ppm` di SWSP sebelum start pre-treatment agar pengkondisian SDI lebih cepat.
    4. **CS-06D (MOH Jun 2024 — Konduktivitas Tinggi *Demin Tank*):** Tangki terisi hampir penuh (`level ~11 m` mendekati batas `H = 11.190 mm`), tetapi saat hendak dipakai terbaca **`25 µS/cm`** sehingga air harus dibuang → rekomendasi wajib cek konduktivitas pada **setiap tahapan level pengisian**.

#### 3.6 Lampiran A–G & Sinkronisasi Dokumen Arsitektur
- **`lampiran/app-a-controlled-limits.qmd`:** Hapus teks "Tahap 2B"; tambahkan seksi **3. Batas Operasi, Alarm & Trip SWRO & BWRO**, **4. Batas Operasi, Alarm & Trip MBP**, serta **5. Batas Level Tangki Penyimpanan & Neutralization Pit** (`Rev.3 As-Built`).
- **`lampiran/app-b-kks-equipment.qmd`:** Hapus kerangka *placeholder*; isi penuh **Register Equipment & Tag KKS Terpadu** untuk `P1PU` (Hipoklorinasi) dan `P1GB` (terkelompok rapi: Suplai & Pre-Treatment, SWRO & ERD, BWRO & CIP, MBP & Regenerasi, Chemical Dosing, Potable Water & Neutralization Pit, Tangki Penyimpanan & Panel PLC/MCC).
- **`lampiran/app-c-chemicals-media.qmd`:** Hapus kerangka *placeholder*; isi penuh **1. Tabel Spesifikasi & Konsumsi Bahan Kimia Operasi/CIP/Regenerasi** (`Appendix M P1GB` + `P1PU`), **2. Spesifikasi Media Filter & Resin Penukar Ion** (`TDS Rev.1B`, `Appendix Q`, & catatan aktual lapangan), serta **3. Ringkasan Material Konstruksi Utama & Kompatibilitas Fluida**.
- **`lampiran/app-d-verification-register.qmd`:**
  - Perbarui **`ALIGN-08`** mencakup konfirmasi pemilik buku bahwa **remineralisasi *potable water*, remineralisasi *service water*, dan klorinasi *potable water* tidak dilakukan di plant aktual**.
  - Tambahkan **`ALIGN-10`** (status operasi aktual *Acid Dosing SWRO* `28,2 ppm HCl` vs praktik antiscalant harian) dan **`ALIGN-11`** (selisih *operating capacity* resin MBP antara `TDS Rev.1B` `0,79/0,55 eq/L` vs `Appendix Q` `0,92/0,50 eq/L`).
  - Perbarui status **`VER-02`**, **`VER-03`**, dan **`VER-04`** menjadi **`Resolved`** (dengan catatan tersisa hanya hal yang memang di luar dokumen Wabag: spesifikasi detail volume fisik tangki *Scope Doosan* dan datasheet vendor PCF tersendiri bila suatu saat diperlukan).
- **`lampiran/app-e-quick-ref-card.qmd`:** Hapus kerangka *placeholder*; isi penuh **Quick Reference Card Operator Lapangan** yang ringkas, mudah dipindai (*scannable*), terdiri dari: (1) Tabel Setpoint Operasi Normal & Alarm Kritis per zona (`P1PU` → `Demin Tank`), (2) Daftar **Kondisi *Stop / Trip* Wajib** (callout merah), dan (3) **Matriks Respons Cepat 1 Menit** saat anomali lapangan.
- **`lampiran/app-g-source-register.qmd`:** Daftarkan seluruh dokumen resmi Drive Z baru yang dikutip (`Equipment List`, `Instrument Setpoint List Rev.3`, `Control Valve List`, `Logic Diagram Rev.1`, `Appendix S`, `Appendix Q`, `Appendix M`, `Hydranautics TSB107.18`) serta tambahkan **`The Nalco Water Handbook (4th Ed.)`** (`/mnt/d/Handbook/The Nalco water handbook 4th edition.pdf` + `~/references/standards/nalco-4th-ed-wtp-extract.md`) pada seksi Standar & Referensi Industri.
- **`AGENTS.md` & `docs/BOOK_ARCHITECTURE.md`:** Sinkronkan seluruh penyebutan usang "BAB I–V" / "arsitektur 5 BAB" menjadi **BAB I–VI (6 BAB)**.

---

## 3. Penanganan Ketidaksesuaian Data & Integritas Teknis

1. **Pemisahan Desain Konstruksi vs Aktual Lapangan:** Tidak ada desain konstruksi yang dihapus hanya karena tidak dioperasikan; sebaliknya keduanya dicatat berdampingan secara transparan (contoh: sistem remineralisasi *potable/service* & `NaOCl potable` tetap didokumentasikan tag KKS desainnya dari `Equipment List` & `Appendix M`, namun diberi penanda eksplisit `ALIGN-08` bahwa tidak dioperasikan di plant aktual).
2. **Pencegahan Kontaminasi Dokumen WWTP (`P1GN`):** Dalam folder `12.1.1 WTP`, file `Appendix L - Chemical Consumption.pdf` dan `Appendix M - Chemical Consumption List.pdf` ternyata bernomor dokumen `T07119-XL00-P1GN-120007` (WWTP). Seluruh angka kimia WTP wajib diambil **hanya** dari `Appendix M - Chemical Consumption 15 of 27.pdf` (`T07119-XL00-P1GB-120007`).
3. **Nol Angka Rekaan:** Untuk *Worked Examples 1–3*, seluruh angka masukan diambil dari basis desain resmi (`TDS Rev.1B`, `Appendix S`, `Appendix Q`, `Appendix M`) dan diberi label eksplisit *Calculated value*.

---

## 4. Rencana Verifikasi & Kriteria Selesai

| No | Pemeriksaan | Kriteria Lulus |
|---:|---|---|
| 1 | Wawasan Agent Global | `~/.config/opencode/AGENTS.md`, `~/.config/opencode/architecture.md`, dan `~/.gemini/GEMINI.md` memuat lokasi `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual` sebagai referensi lengkap O&M Manual konstruksi Chemist & Environment. |
| 2 | Pustaka Lokal `~/references/` | 6 file Markdown baru (`03` s.d. `08`) di `~/references/om-manual/wtp/`, `~/references/standards/nalco-4th-ed-wtp-extract.md`, serta `INDEX.md` di kedua folder diperbarui. |
| 3 | Benchmark Berimbang Lintas BAB | Setiap BAB proses (**BAB II–VI**) memuat sub-bab & tabel benchmark terverifikasi (*CPS Design vs Aktual vs EPRI 1019635 • Kucera 2015 • Nalco 4th Ed.*) tanpa angka rekaan. |
| 4 | Pembersihan Placeholder | `grep -rn "Tahap 2B\|Kerangka Terstruktur" wtp-handbook/` mengembalikan **0 hasil**. |
| 5 | Konsistensi 6 BAB | `AGENTS.md`, `docs/BOOK_ARCHITECTURE.md`, dan seluruh bab konsisten merujuk **BAB I–VI**. |
| 6 | Validasi Cross-Reference, Aset SVG & Build Quarto | `bash scripts/build.sh` di `wtp-handbook/` sukses penuh (exit code 0) tanpa *unresolved `@sec-...` reference*, `assets/wtp-overall-flow-process.svg` ter-render mulus dengan *lightbox* zoom & kanvas kontras Light/Dark mode, dan seluruh diagram Mermaid bebas error. |
