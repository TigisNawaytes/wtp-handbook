# WTP Technical & Operational Handbook v1.0 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Menyelesaikan penyempurnaan menyeluruh *WTP Technical & Operational Handbook* (`wtp-handbook`) menuju Edisi 1.0 Lengkap (0 *placeholder*, *Benchmark* Berimbang `EPRI 1019635` • `Kucera 2015` • `Nalco 4th Ed.` di seluruh BAB tanpa mengubah susunan 6 BAB × 4 lapisan, integrasi & uji `WTP Overall Flow Process.svg`), membangun arsip Markdown lokal modular `~/references/om-manual/wtp/` dari dokumen konstruksi resmi Drive Z, dan menyimpan wawasan Master Archive `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual` pada agent global OpenCode & Gemini.

**Architecture:** Pekerjaan dilaksanakan dalam 10 tugas berurutan yang terisolasi: (1) pembaruan memori agent global di `~/.config/opencode/` dan `~/.gemini/GEMINI.md`; (2–3) ekstraksi terverifikasi 6 dokumen konstruksi `P1GB` dari Drive Z dan benchmark WTP dari *The Nalco Water Handbook (4th Ed.)* ke `~/references/`; (4–9) pembaruan konten bertahap pada 21 bab + 7 lampiran + aset SVG + dokumen arsitektur di `wtp-handbook/` sambil menjaga invarian urutan `_quarto.yml` dan pola 4 lapisan; (10) audit akhir 0 *placeholder*, validasi *cross-reference*, dan uji *build* HTML Quarto (`bash scripts/build.sh`).

**Tech Stack:** Quarto Book (HTML/Mermaid/SCSS/Lightbox), Markdown, Python 3 (`PyPDF2` untuk ekstraksi halaman *Nalco 4th Ed.*), `read_file` PDF reader (untuk PDF konstruksi Drive Z), Git.

---

## Peta Struktur File

| Area | File Dibuat / Dimodifikasi | Tanggung Jawab |
|---|---|---|
| Global Agent | `~/.config/opencode/AGENTS.md`, `~/.config/opencode/architecture.md`, `~/.gemini/GEMINI.md` | Mencatat `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual` sebagai referensi lengkap O&M Manual konstruksi Chemist & Environment. |
| Referensi Plant | `~/references/om-manual/wtp/03-equipment-list.md` s.d. `08-chemical-consumption-p1gb.md` + `~/references/om-manual/INDEX.md` | Arsip Markdown modular data konstruksi `P1GB` dari Drive Z. |
| Referensi Standar | `~/references/standards/nalco-4th-ed-wtp-extract.md` + `~/references/standards/INDEX.md` | Ekstraksi terverifikasi benchmark WTP dari *Nalco Water Handbook 4th Ed.* (`Ch. 3, 5, 6, 7, 8, 19, 24`). |
| Aset & Styling | `wtp-handbook/assets/wtp-overall-flow-process.svg`, `wtp-handbook/_quarto.yml`, `wtp-handbook/styles/book-components.scss` | Integrasi diagram P&ID SVG draw.io, `lightbox: auto`, & kanvas kontras Light/Dark mode. |
| BAB I–II | `wtp-handbook/bab-1-fondasi/01-*.qmd`, `02-*.qmd`; `wtp-handbook/bab-2-hypochlorination/03-*.qmd`, `04-*.qmd` | Sisip SVG + `ALIGN-08` + Benchmark `Nalco/Kucera/EPRI` BAB I–II. |
| BAB III | `wtp-handbook/bab-3-pretreatment/07-*.qmd` s.d. `10-*.qmd` | KKS, tutup `VER-02/03`, tabel interlock PLC, *Worked Example 1*, & Benchmark Pre-Treatment. |
| BAB IV | `wtp-handbook/bab-4-desalinasi-ro/11-*.qmd` s.d. `14-*.qmd` | KKS, *Acid Dosing* (`ALIGN-10`), proyeksi `Appendix S`, interlock (`VER-04`), `TSB107.18` CIP, *sample valves*, *Worked Example 2*, & Benchmark RO. |
| BAB V | `wtp-handbook/bab-5-demineralisasi-mbp/15-*.qmd` s.d. `18-*.qmd` | KKS, kalkulasi `Appendix Q` (`ALIGN-11`), interlock MBP (`SiO₂ 5 ppb`), *Worked Example 3*, & Benchmark MBP. |
| BAB VI | `wtp-handbook/bab-6-storage-monitoring/19-*.qmd` s.d. `21-*.qmd` | KKS & level BWST/FWST/Demin Tank, Potable (`ALIGN-08`), Neutralization Pit, 19 Analyzer + Sampling Matrix + Benchmark, & `CS-06` penuh. |
| Lampiran & Docs | `wtp-handbook/lampiran/app-a..e, app-g`; `wtp-handbook/AGENTS.md`, `wtp-handbook/docs/BOOK_ARCHITECTURE.md` | Isi penuh Lampiran A/B/C/E, update D/G, hapus semua placeholder, sinkronkan 6 BAB. |

---

### Task 1: Perbarui Wawasan Agent Global (OpenCode & Gemini)

**Files:**
- Modify: `/home/clevraven90/.config/opencode/AGENTS.md`
- Modify: `/home/clevraven90/.config/opencode/architecture.md`
- Modify: `/home/clevraven90/.gemini/GEMINI.md`

- [ ] **Step 1: Periksa bagian Master Archive pada `~/.config/opencode/AGENTS.md` dan `~/.config/opencode/architecture.md`**

Run: `grep -n -C 5 "12. OM Manual" ~/.config/opencode/AGENTS.md ~/.config/opencode/architecture.md || true`
Expected: Menampilkan lokasi eksisting seksi `Master Archive O&M Manual Plant CPS (Drive Z:)` di `AGENTS.md` (sekitar baris 90–100) dan mengecek apakah sudah tercantum di `architecture.md`.

- [ ] **Step 2: Perbarui `~/.config/opencode/AGENTS.md`**

Edit seksi `## Master Archive O&M Manual Plant CPS (Drive Z:)` agar memuat pernyataan tegas:
- Folder `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual\` (`/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/`) adalah **referensi lengkap O&M Manual konstruksi dari departemen Chemist & Environment**.
- Daftar file kunci dalam `12.1 WTP OM/12.1.1 WTP/O&M Water Treatment System REV 0/` (`Equipment List`, `Instrument Set Point List Rev3 As-Built`, `Valve List Rev3`, `Control Valve List Rev2`, `Control Loop & Logic Diagram Rev1`, `Appendix S RO Projections`, `Appendix Q MB Calc`, `Appendix M Chemical Consumption P1GB`, `Appendix N1 Hydranautics TSB107.18`).
- Aturan wajib bagi agent: selalu periksa folder Drive Z ini (atau konversinya di `~/references/om-manual/`) sebelum menandai suatu data teknis plant sebagai `Perlu verifikasi`.

- [ ] **Step 3: Perbarui `~/.config/opencode/architecture.md`**

Tambahkan atau sinkronkan catatan Master Archive Drive Z `12. OM Manual` (referensi lengkap O&M Manual konstruksi Chemist & Environment) beserta tautan ke `~/references/om-manual/` pada bagian peta referensi teknis.

- [ ] **Step 4: Perbarui `~/.gemini/GEMINI.md`**

Tambahkan butir eksplisit di bawah `## Konteks Komputer & Protokol Sistem (~/.config/opencode/AGENTS.md)`:
```markdown
  - Master Archive O&M Manual Konstruksi (Chemist & Environment): `Z:\E&C DATA\18. COMMISSIONING FOLDER\12. OM Manual\` (WSL: `/mnt/z/E&C DATA/18. COMMISSIONING FOLDER/12. OM Manual/`) — referensi lengkap O&M Manual konstruksi WTP (`P1GB`), WWTP (`P1GN`), Hypochlorinator (`P1PU`), Chemical Dosing, CPP (`P1LD`), Lab, Environment/CEMS, Cooling Tower, PCF, Ash Pond, & P&ID Rev 7 (versi Markdown terkonversi di `~/references/om-manual/INDEX.md`). Selalu cek arsip Drive Z ini sebelum menandai data plant sebagai `Perlu verifikasi`.
```

- [ ] **Step 5: Verifikasi sinkronisasi ketiga file**

Run: `grep -n "12. OM Manual" ~/.config/opencode/AGENTS.md ~/.config/opencode/architecture.md ~/.gemini/GEMINI.md`
Expected: Ketiga file menampilkan entri `12. OM Manual` dengan keterangan referensi lengkap O&M Manual konstruksi Chemist & Environment.

---

### Task 2: Ekstrak 6 File Referensi Konstruksi WTP (`P1GB`) ke `~/references/om-manual/wtp/`

**Files:**
- Create: `/home/clevraven90/references/om-manual/wtp/03-equipment-list.md`
- Create: `/home/clevraven90/references/om-manual/wtp/04-instrument-setpoint-list.md`
- Create: `/home/clevraven90/references/om-manual/wtp/05-control-valve-and-logic-summary.md`
- Create: `/home/clevraven90/references/om-manual/wtp/06-ro-projections-and-cip-tsb107.md`
- Create: `/home/clevraven90/references/om-manual/wtp/07-mb-calculation.md`
- Create: `/home/clevraven90/references/om-manual/wtp/08-chemical-consumption-p1gb.md`
- Modify: `/home/clevraven90/references/om-manual/INDEX.md`

- [ ] **Step 1: Buat `03-equipment-list.md`**

Transkripsikan 100% seluruh baris dari `T07119-XV00-P1GB-120001-Equipment List_WTP rev0 9of 27.pdf` (hal. 3–5, seluruh peralatan dari `P1GBK02/03AP001` sampai `P1BGS02`), dikelompokkan rapi per sub-sistem proses dengan header metadata nomor dokumen, revisi, dan tanggal.

- [ ] **Step 2: Buat `04-instrument-setpoint-list.md`**

Transkripsikan 100% seluruh 94 baris instrumen dari `T07119-YL21-P1GB-120001-Instrument Set Point List_WTP Rev3 9 of 27.pdf` (hal. 5–6 *As-Built*), mencakup `Sr.No`, `PID No.`, `Tag No.`, `SIG`, `Description`, `INST`, `I/O`, `Function`, `Operating Range`, `Unit`, `HH`, `H`, `L`, `LL`, dan `Setpoint`.

- [ ] **Step 3: Buat `05-control-valve-and-logic-summary.md`**

Ekstrak:
1. Seluruh 114 *control valve* (SOV & Modulating FCV/PCV) dari `T07119-XN00-P1GB-120002- COntrol Valve List Rev2 9 of 27.pdf` (hal. 5–7) lengkap dengan `Tag No.`, `Description`, `Type`, `Size`, `Material`, `Class`, dan `Fail Position` (`F.C.` / `F.L.`).
2. Ringkasan logika interlock & sequence PLC terverifikasi dari `T07119-YF00-P1GB-120001_CONTROL LOOP & LOGIC DIAGRAM_Attach 1 of 27 (prima).pdf` (Rev. 1, termasuk Sheet 1–16 DMF/PSF *BackwashModeStep* & *ServiceModeStep* Step 2 *Rinse*, Sheet 17 Backwash/Blower, Sheet 19–23 SWRO/BWRO/Permeate/Regen/Neut/Mixing Blower, Sheet 25–39 CIP & Chemical Dosing, dan baca Sheet 49–55 MBP Regeneration Logic pada halaman 60–67 PDF untuk memastikan seluruh valve sequence MBP tercatat akurat!).
3. Ringkasan *needle sample valves* profiling RO (`P1GBF10/20/30AA601–610` & `P1GBF40/50AA601–603`) dari `Valve List Rev3` (hal. 16).

- [ ] **Step 4: Buat `06-ro-projections-and-cip-tsb107.md`**

Ekstrak lengkap dari `Appendix S - RO PROJECTIONS 15 of 27.pdf` (hal. 1–12: SWRO `SWC3+` & BWRO `ESPA2` pada suhu `25 / 30 / 31,5 °C`, *ion balance*, *flux/beta* per elemen, *saturation levels*, dan *osmotic pressure*) serta `Appendix N1 - Membrane Cleaning Procedure1 15 of 27.pdf` (Hydranautics `TSB107.18` hal. 1–15: Table 1 Troubleshooting Matrix, Table 2–3 tujuh resep kimia CIP, Table 4 batas suhu–pH spesifik `SWC` & `ESPA2`, Table 5–6 flow/volume CIP, dan 7 langkah prosedur CIP).

- [ ] **Step 5: Buat `07-mb-calculation.md` dan `08-chemical-consumption-p1gb.md`**

- `07-mb-calculation.md`: Transkripsikan utuh 2 halaman `Appendix Q - MB CALC 15 of 27.pdf` (*Annexure III — Rohm & Haas Amberjet 1000H / 4200Cl*).
- `08-chemical-consumption-p1gb.md`: Transkripsikan utuh 3 halaman `Appendix M - Chemical Consumption 15 of 27.pdf` (`T07119-XL00-P1GB-120007 Rev.0` — 10 sistem dosing WTP, kimia CIP RO per train, dan kimia regenerasi MBP; sertakan peringatan bahwa file `Appendix L` & `Appendix M Chemical Consumption List` di folder yang sama adalah dokumen `P1GN` milik WWTP).

- [ ] **Step 6: Perbarui `~/references/om-manual/INDEX.md`**

Tambahkan ke-6 file baru pada tabel dokumen `## WTP — Water Treatment Plant (P1GB)` dan perbarui peringatan terkait step *rinse* PLC DMF/PSF (jelaskan bahwa *Forward Rinse* berada di Step 2 `ServiceModeStep` sesuai Logic Diagram Rev. 1).

- [ ] **Step 7: Verifikasi kelengkapan 6 file lokal**

Run: `wc -l ~/references/om-manual/wtp/0[3-8]-*.md && grep -c "P1GB" ~/references/om-manual/wtp/04-instrument-setpoint-list.md`
Expected: Seluruh 6 file non-kosong (> 40 baris masing-masing) dan `04-instrument-setpoint-list.md` memuat ≥ 85 baris tag `P1GB` (+ `P1GHB`/`P1GKB`/`P1GHC` tangki).

---

### Task 3: Ekstrak Benchmark WTP Terverifikasi dari *The Nalco Water Handbook (4th Ed.)* & Perbarui Indeks Standar

**Files:**
- Create: `/home/clevraven90/references/standards/nalco-4th-ed-wtp-extract.md`
- Modify: `/home/clevraven90/references/standards/INDEX.md`

- [ ] **Step 1: Ekstrak bagian relevan dari PDF `The Nalco water handbook 4th edition.pdf` menggunakan Python (`PyPDF2`)**

Run skrip Python untuk menemukan nomor halaman PDF dan mengekstrak teks parameter kunci benchmark pada:
- `Ch. 3` (*Water Quality When River Meets Ocean*)
- `Ch. 5` (*Macrofouling*) & `Ch. 19` (*Oxidizing Biocides & Macrofouling Control*)
- `Ch. 6` (*Coagulation, Zeta Potential, Granular Media Filters, Backwashing Systems, Service Operating Parameters, Direct Filtration*) & `Ch. 24` (*Dechlorination*)
- `Ch. 7` (*Ion Exchange: Resin Management, Expected Length of Service, Annual Resin Analysis, Annual Regeneration Profile, Monitoring Service Performance, Mixed-Bed Demineralizing*)
- `Ch. 8` (*Membrane Separation: Reverse Osmosis and Nanofiltration — flux, recovery, scaling, pretreatment, cleaning*)
- `Ch. 21` (*Water Management Programs / Monitoring*)

- [ ] **Step 2: Susun `~/references/standards/nalco-4th-ed-wtp-extract.md`**

Rangkum angka benchmark, tabel desain/operasi, mekanisme, dan nomor halaman asli buku (`Section.Page`, mis. `Ch. 6, hal. 6.35–6.44`) secara terverifikasi 100% dari teks PDF yang diekstrak pada Step 1 (tanpa angka hafalan).

- [ ] **Step 3: Perbarui `~/references/standards/INDEX.md`**

Tambahkan entri **Jane Kucera (2015) — Reverse Osmosis (2nd Ed.)** (`kucera-2015-reverse-osmosis/INDEX.md`) dan **The Nalco Water Handbook (4th Ed.)** (`nalco-4th-ed-wtp-extract.md`, sumber `/mnt/d/Handbook/The Nalco water handbook 4th edition.pdf`) ke tabel utama indeks standar.

- [ ] **Step 4: Verifikasi file ekstraksi Nalco**

Run: `wc -l ~/references/standards/nalco-4th-ed-wtp-extract.md && grep -E "^## " ~/references/standards/nalco-4th-ed-wtp-extract.md`
Expected: Memuat seksi terverifikasi untuk `Ch. 3`, `Ch. 5 & 19`, `Ch. 6 & 24`, `Ch. 7`, `Ch. 8`, dan `Ch. 21` lengkap dengan sitasi halaman buku.

---

### Task 4: Integrasikan `WTP Overall Flow Process.svg` (Lightbox + Dark-Mode Safe) & Perbarui BAB I–II

**Files:**
- Create: `/home/clevraven90/books/wtp-handbook/assets/wtp-overall-flow-process.svg`
- Modify: `/home/clevraven90/books/wtp-handbook/_quarto.yml`
- Modify: `/home/clevraven90/books/wtp-handbook/styles/book-components.scss`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-1-fondasi/01-overview-makeup-limits.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-1-fondasi/02-seawater-characteristics.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-2-hypochlorination/03-biocontrol-macrofouling-chemistry.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-2-hypochlorination/04-p1pu-technical-design.qmd`

- [ ] **Step 1: Salin aset SVG ke folder `assets/`**

Run: `cp "/mnt/d/agent-input/books Asset/WTP-Hanbook/WTP Overall Flow Process.svg" /home/clevraven90/books/wtp-handbook/assets/wtp-overall-flow-process.svg`
Expected: File `assets/wtp-overall-flow-process.svg` berukuran ~610 KB tersedia.

- [ ] **Step 2: Aktifkan `lightbox: auto` pada `_quarto.yml` dan tambah styling `.wtp-svg-diagram` di `styles/book-components.scss`**

- Di `wtp-handbook/_quarto.yml` di bawah `format: html:` tambahkan `lightbox: auto` (tanpa mengubah daftar/urutan `chapters:` dan `appendices:` sedikit pun!).
- Di `wtp-handbook/styles/book-components.scss` tambahkan aturan untuk `.wtp-svg-diagram`:
  ```scss
  .wtp-svg-diagram {
    background-color: #ffffff !important;
    color-scheme: light;
    border: 1px solid var(--wtp-border);
    border-radius: 12px;
    padding: 1rem 1.15rem 0.85rem;
    margin: 1.35rem 0 1.65rem;
    box-shadow: var(--wtp-shadow-xs);
  }
  .wtp-svg-diagram img {
    width: 100%;
    height: auto;
    background-color: #ffffff;
    cursor: zoom-in;
  }
  ```

- [ ] **Step 3: Perbarui BAB I (`01-overview-makeup-limits.qmd` & `02-seawater-characteristics.qmd`)**

- Di `01-overview-makeup-limits.qmd`:
  - Sisipkan `assets/wtp-overall-flow-process.svg` pada sub-bab **Diagram Alur Proses Besar (`P1GB`)** di dalam blok `::: {.wtp-svg-diagram .column-body-outset}` dengan caption informatif (klik untuk zoom penuh; nyatakan sebagai skema alur proses buatan penyusun via draw.io, tetap mempertahankan diagram Mermaid ringkas atau menjadikannya pelengkap).
  - Koreksi deskripsi *Potable Water System* (`hal. 59`): jelaskan basis desain Wabag (*remineralization/pH correction* dengan `Ca(OH)₂`, `Na₂CO₃`, `HCl`) sekaligus tegaskan kondisi aktual CPS bahwa **remineralisasi *potable water* dan *service water* tidak dilakukan di plant aktual** (`ALIGN-08`, @sec-demin-storage).
- Di `02-seawater-characteristics.qmd`:
  - Tambahkan pengayaan benchmark `Nalco Ch. 3` (*Water Quality When River Meets Ocean*) dan tabel benchmark singkat kualitas air baku Cirebon vs pedoman umpan RO `Kucera Ch. 7` (SDI, Turbidity, TOC, Fe, Suhu).

- [ ] **Step 4: Perbarui BAB II (`03-biocontrol-macrofouling-chemistry.qmd` & `04-p1pu-technical-design.qmd`)**

- Di `03-biocontrol-macrofouling-chemistry.qmd`: Perkaya Lapisan 1 dengan perspektif *Macrofouling & Oxidizing Biocides* dari `Nalco Ch. 5 & 19` serta sensitivitas membran RO terhadap residu oksidan dari `Kucera Ch. 8.3`.
- Di `04-p1pu-technical-design.qmd`: Tambahkan sub-bab & tabel **Benchmark Desain Sistem Hipoklorinasi `P1PU` vs Standar Industri (`EPRI Sec. 3` • `Nalco Ch. 5 & 19` • `Kucera Ch. 8.3`)** (membandingkan konsentrasi generator `~2.000 mg/L`, CLDC `0,2–0,4 mg/L`, *contact time*, kontrol LEL `H₂ < 4%`, efisiensi energi `4,48–4,67 kWh/kg Cl₂`, dan antarmuka deklorinasi RO).

- [ ] **Step 5: Commit perubahan Task 4**

Run: `cd /home/clevraven90/books/wtp-handbook && git add assets/wtp-overall-flow-process.svg _quarto.yml styles/book-components.scss bab-1-fondasi/ bab-2-hypochlorination/ && git commit -m "feat(bab1-2): integrate P&ID SVG with lightbox and add EPRI/Kucera/Nalco benchmarks"`
Expected: Commit sukses tanpa menyentuh urutan bab di `_quarto.yml`.

---

### Task 5: Perdalam BAB III — Pre-Treatment (`07`, `08`, `09`, `10`)

**Files:**
- Modify: `/home/clevraven90/books/wtp-handbook/bab-3-pretreatment/07-pretreatment-general-principles.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-3-pretreatment/08-pretreatment-technical-design.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-3-pretreatment/09-pretreatment-operation-maintenance.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-3-pretreatment/10-pretreatment-troubleshooting-case.qmd`

- [ ] **Step 1: Perkaya Lapisan 1 (`07-pretreatment-general-principles.qmd`)**

Tambahkan sintesis terverifikasi dari `Nalco Ch. 6` (*Direct/In-Line Filtration*, *Zeta Potential*, *Granular Media Filter Beds* & *Backwash*), `Nalco Ch. 24` (*Dechlorination*), dan `Kucera Ch. 7–8` (*Feed Water Guidelines* SDI/Turbidity/Fe/Cl₂ & rasio SBS `1,8–3,0 ppm/ppm Cl₂`) secara seimbang bersama `EPRI Sec. 4–7`.

- [ ] **Step 2: Lengkapi Lapisan 2 (`08-pretreatment-technical-design.qmd`)**

- Isi seluruh Tag KKS resmi dari `03-equipment-list.md`: *Static Mixer* **`P1GBK06AM001`** (tutup `VER-02`), *Media Traps* DMF (`P1GBB10–40AT001`) & PSF (`P1GBB50–80AT001`), *Filter Backwash Pumps* (`P1GBR12/13AP001`), *Air Scouring Blowers* (`P1GBC10/11AN001`), *Backwash WW Sump* (`P1GBR10BB001`) & *Transfer Pumps* (`P1GBR40/41AP001`), serta SOV utama DMF/PSF.
- Perbarui catatan `VER-03`: dokumentasikan pembuktian dari `Control Loop & Logic Diagram Rev.1` (Sheet 5 & 14) bahwa step *Forward Rinse* **memang ada di PLC sebagai Step 2 (`2 RINSE MODE`) di dalam `ServiceModeStep`** sebelum *Service Outlet Valve* (`P1GBB13–43AA051` / `53–83AA051`) terbuka pada Step 3.
- Tambahkan tabel **Alarm, Setpoint & Interlock PLC Pre-Treatment** (dari `04-instrument-setpoint-list.md` & `05-control-valve-and-logic-summary.md`).
- Tambahkan sub-bab & tabel **Benchmark Desain Pre-Treatment CPS vs Standar Industri (`EPRI Sec. 4–7` • `Kucera Ch. 7–8` • `Nalco Ch. 6 & 24`)**.

- [ ] **Step 3: Lengkapi Lapisan 3 (`09-pretreatment-operation-maintenance.qmd`) & Lapisan 4 (`10-pretreatment-troubleshooting-case.qmd`)**

- Di `09`: Jelaskan transisi *BackwashModeStep* (17 mnt) → *ServiceModeStep* (Refill → Step 2 Rinse → Step 3 Service), dan tambahkan **Worked Example 1: Perhitungan Laju Pompa Dosing Pre-Treatment (`FeCl₃ 10%`, Polymer `0,1%`, SBS `10%`)** tervalidasi terhadap `08-chemical-consumption-p1gb.md`.
- Di `10`: Sinkronkan klarifikasi `VER-03` dan cantumkan tag SOV *auto-divert off-spec* `P1GBK33AA051` + `P1GBK32AA051` saat ORP High (`H = +400 mV`).

- [ ] **Step 4: Commit perubahan Task 5**

Run: `cd /home/clevraven90/books/wtp-handbook && git add bab-3-pretreatment/ && git commit -m "feat(bab3): add full KKS, PLC interlocks, VER-02/03 closure, worked example, and multi-standard benchmark"`
Expected: Commit sukses.

---

### Task 6: Perdalam BAB IV — Desalinasi RO (`11`, `12`, `13`, `14`)

**Files:**
- Modify: `/home/clevraven90/books/wtp-handbook/bab-4-desalinasi-ro/11-ro-general-principles.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-4-desalinasi-ro/12-ro-technical-design.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-4-desalinasi-ro/13-ro-operation-cip.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-4-desalinasi-ro/14-ro-troubleshooting-case.qmd`

- [ ] **Step 1: Perkaya Lapisan 1 (`11-ro-general-principles.qmd`)**

Tambahkan rujukan pengayaan terverifikasi dari `Nalco Ch. 8` (*Membrane Separation — RO/NF* terkait indeks *scaling* `LSI`/`S&DSI`/`BaSO₄` dan *flux/recovery guidelines*) melengkapi `Kucera (2015)` dan `EPRI Sec. 8`.

- [ ] **Step 2: Lengkapi Lapisan 2 (`12-ro-technical-design.qmd`)**

- Lengkapi seluruh Tag KKS SWRO, ERD, *Acid Dosing SWRO* (`P1GBN15BB001`, `P1GBN16AP001/002`), *Static Mixers* (`P1GCK30AM001`, `P1GCF35AM001`), *Caustic Antar-Pass* (`P1GBN41BB001`, `P1GBN42AP001/002`), CIP Skid (`P1GBP20..40`), BWRO (`P1GBK44–46AP001`, `P1GBF40/50BB001`), dan *Permeate Pumps* (`P1GBK54/55AP001`).
- Tambahkan tabel **Proyeksi Desain Resmi Hydranautics (`Appendix S`, 25 / 30 / 31,5 °C)** untuk SWRO (`SWC3+`, *feed pressure* `63,4/62,0/61,7 bar`, `13,6 LMH`, `beta 1,04`, `BaSO₄ 556–642%`) dan BWRO (`ESPA2`, `12,0/10,8/10,5 bar`, `32,5 LMH`, `beta 1,32`, *permeate TDS* `5,7–7,1 mg/L`).
- Catat sistem *Acid Dosing SWRO* (`28,2 ppm HCl 33%`) + *callout* `ALIGN-10` mengenai verifikasi status operasi aktual di lapangan.
- Tambahkan tabel **Alarm, Setpoint & Interlock PLC SWRO/BWRO/CIP** (dari `04-instrument-setpoint-list.md` & `05-control-valve-and-logic-summary.md`), tutup `VER-04`.
- Tambahkan sub-bab & tabel **Benchmark Desain SWRO & BWRO CPS vs Standar Industri (`EPRI Sec. 8 & App. F` • `Kucera Ch. 6, 9, 10, 13` • `Nalco Ch. 8`)**.

- [ ] **Step 3: Lengkapi Lapisan 3 (`13-ro-operation-cip.qmd`) & Lapisan 4 (`14-ro-troubleshooting-case.qmd`)**

- Di `13`: Tambahkan **Worked Example 2: Perhitungan Praktis Normalisasi NPF, NSP & ΔP SWRO** (ilustrasi suhu `30 °C` → `34 °C` pada debit tetap `30,3 m³/h`), serta ganti/lengkapi tabel batas suhu–pH & formulasi CIP dengan tabel resmi **Hydranautics `TSB107.18` (Table 2–4)** + **Takaran Bahan Kimia CIP 1 Train CPS (`Appendix M P1GB`)**.
- Di `14`: Cantumkan Tag KKS port *needle sample valves* aktual CPS untuk *Vessel Profiling* (`P1GBF10/20/30AA601–610` pada SWRO; `P1GBF40/50AA601–603` pada BWRO) dan rujuk silang `Hydranautics TSB107.18 Table 1`.

- [ ] **Step 4: Commit perubahan Task 6**

Run: `cd /home/clevraven90/books/wtp-handbook && git add bab-4-desalinasi-ro/ && git commit -m "feat(bab4): add RO KKS, Hydranautics projections & TSB107.18 CIP, PLC interlocks, worked example, and benchmarks"`
Expected: Commit sukses.

---

### Task 7: Perdalam BAB V — Demineralisasi MBP (`15`, `16`, `17`, `18`)

**Files:**
- Modify: `/home/clevraven90/books/wtp-handbook/bab-5-demineralisasi-mbp/15-mbp-general-principles.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-5-demineralisasi-mbp/16-mbp-technical-design.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-5-demineralisasi-mbp/17-mbp-operation-regeneration.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-5-demineralisasi-mbp/18-mbp-troubleshooting-case.qmd`

- [ ] **Step 1: Perkaya Lapisan 1 (`15-mbp-general-principles.qmd`)**

Sinkronkan sitasi `Nalco Water Handbook 4th Ed. (Ch. 7)` dengan nomor halaman terverifikasi dari `~/references/standards/nalco-4th-ed-wtp-extract.md` (*Expected Length of Service*, *Annual Resin Analysis*, *Annual Regeneration Profile*, & *Mixed-Bed Demineralizing*).

- [ ] **Step 2: Lengkapi Lapisan 2 (`16-mbp-technical-design.qmd`)**

- Lengkapi seluruh Tag KKS peralatan MBP & regenerasi (`P1GBF60/70AT001`, `P1GBN01/29BB001`, `P1GBN29AT501` *CO₂ Absorber*, `P1GBN01/22AT501` *Fume Absorbers*, `P1GBN07/34BB001`, `P1GBN08/35AP001–002`, `P1GBC30/31AN001`, `P1GBP61/62AP001`, `P1GBR70BB001`, `P1GBR71/72AP001`, serta SOV regenerasi kunci).
- Tambahkan tabel **Parameter Kalkulasi Desain Wabag–Rohm & Haas (`Appendix Q — Annexure III`)** beserta catatan `ALIGN-11` (selisih *operating capacity* `TDS Rev.1B` `0,79/0,55 eq/L` vs `Appendix Q` `0,92/0,50 eq/L`).
- Tambahkan tabel **Alarm, Setpoint & Interlock PLC MBP** (`Cond H = 0,1 µS/cm`, `Silika H = 5 ppb` `P1GBK63CQ001`, `pH 6–8`, `ΔP H = 0,7 kg/cm²`, `Regen FCV SP = 16 m³/h`, dan level tangki asam/kaustik).
- Tambahkan sub-bab & tabel **Benchmark Desain & Manajemen Resin MBP CPS vs Standar Industri (`EPRI Sec. 10 & 15` • `Nalco Ch. 7`)**.

- [ ] **Step 3: Lengkapi Lapisan 3 (`17-mbp-operation-regeneration.qmd`) & Lapisan 4 (`18-mbp-troubleshooting-case.qmd`)**

- Di `17`: Lengkapi tabel 6 tahap regenerasi dengan Tag KKS SOV kunci, konsentrasi dilusi (`5,0% HCl` & `4,0% NaOH @ 32 °C`), dan volume air desain (`Appendix Q`), ditambah **Worked Example 3: Verifikasi Konsumsi `HCl 33%` / `NaOH 48%` per Regenerasi & Simulasi *Throughput* $Q = E/L$**.
- Di `18`: Rujuk alarm dini *online silica analyzer* `P1GBK63CQ001` (`H = 5 ppb`) sebelum batas jaminan `10 ppb`.

- [ ] **Step 4: Commit perubahan Task 7**

Run: `cd /home/clevraven90/books/wtp-handbook && git add bab-5-demineralisasi-mbp/ && git commit -m "feat(bab5): add MBP KKS, Appendix Q design calc, PLC interlocks, worked example, and EPRI/Nalco benchmark"`
Expected: Commit sukses.

---

### Task 8: Perdalam BAB VI — Penyimpanan, Monitoring & Studi Kasus Terpadu (`19`, `20`, `21`)

**Files:**
- Modify: `/home/clevraven90/books/wtp-handbook/bab-6-storage-monitoring/19-demin-storage-distribution.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-6-storage-monitoring/20-performance-monitoring-kpi.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/bab-6-storage-monitoring/21-integrated-troubleshooting-cases.qmd`

- [ ] **Step 1: Perdalam `19-demin-storage-distribution.qmd`**

- Lengkapi tabel Tangki Penyimpanan dengan Tag KKS & batas level `HH/H/L/LL` resmi *As-Built* (`BWST #A/#B P1GHB10/20CL001`, `FWST P1GKB10CL001`, `Demin Tank #A/#B P1GHC10/20CL001`; volume fisik Scope Doosan tetap ditandai `Perlu verifikasi dokumen sipil/BOP Doosan`).
- Perdalam seksi **Potable Water System (`P1GKB20AP001/002`, `P1GKB20AM001`)** dengan rincian desain konstruksi (`Ca(OH)₂ 86 ppm`, `Na₂CO₃ 52 ppm`, `HCl 80 ppm`, `NaOCl 3 ppm`) diikuti *callout* tegas **`ALIGN-08`** bahwa **remineralisasi *potable water*, remineralisasi *service water*, dan klorinasi *potable water* tidak dilakukan/tidak beroperasi di plant aktual**.
- Tambahkan sub-bab **Neutralization Pit (`P1GBR70BB001`) & Pengolahan Limbah Regenerasi WTP** (pompa `P1GBR71/72AP001`, *Air Grid* `P1GBC30BR001`, interlock level `P1GBR70CL001`, dan kontrol pH resirkulasi/disposal `P1GBR83CQ001` `SP = 7`, batas `6–8`).
- Tambahkan tabel **Benchmark Proteksi Penyimpanan CPS vs `EPRI Sec. 14` & `Nalco Ch. 21`**.

- [ ] **Step 2: Perdalam `20-performance-monitoring-kpi.qmd`**

- Tambahkan tabel **Peta 19 *Online Analyzer* WTP CPS (`P1GB`)** dari `04-instrument-setpoint-list.md` (Tag KKS, fungsi, range, batas alarm/trip, dan verifikasi *grab sample*).
- Tambahkan **Matriks Jadwal Sampling & Kalibrasi Rutin Operator vs Chemist** + **Benchmark Program Monitoring CPS vs `EPRI Sec. 17` • `Kucera Ch. 11` • `Nalco Ch. 7–8 & 21`**.

- [ ] **Step 3: Perluas `CS-06` pada `21-integrated-troubleshooting-cases.qmd`**

Uraikan 4 sub-kasus aktual pasca-MOH (**CS-06A** SWMP/SDI `16 jam`, **CS-06B** BWRO Air Gunung lengkap tabel analisis `5,24 → 0,052 µS/cm`, **CS-06C** Start Manual Hypo `13 m³/h / 800 A / FRC 0,46–0,53 ppm`, dan **CS-06D** Demin Tank `11 m / 25 µS/cm`) bersumber langsung dari 4 file di `~/notes/07-cases/`.

- [ ] **Step 4: Commit perubahan Task 8**

Run: `cd /home/clevraven90/books/wtp-handbook && git add bab-6-storage-monitoring/ && git commit -m "feat(bab6): add storage tank levels, potable ALIGN-08, neut pit, 19 analyzers, benchmarks, and full CS-06"`
Expected: Commit sukses.

---

### Task 9: Tuntaskan Lampiran A–G & Sinkronisasi Dokumen Arsitektur 6 BAB

**Files:**
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-a-controlled-limits.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-b-kks-equipment.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-c-chemicals-media.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-d-verification-register.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-e-quick-ref-card.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/lampiran/app-g-source-register.qmd`
- Modify: `/home/clevraven90/books/wtp-handbook/AGENTS.md`
- Modify: `/home/clevraven90/books/wtp-handbook/docs/BOOK_ARCHITECTURE.md`

- [ ] **Step 1: Lengkapi `app-a-controlled-limits.qmd`**

Hapus teks placeholder *"Akan dilengkapi bertahap... Tahap 2B"*; tambahkan seksi **3. Batas Operasi, Alarm & Trip SWRO & BWRO**, **4. Batas Operasi, Alarm & Trip MBP**, serta **5. Batas Level Tangki Penyimpanan & Neutralization Pit** dari `04-instrument-setpoint-list.md`.

- [ ] **Step 2: Isi penuh `app-b-kks-equipment.qmd`**

Hapus *callout* placeholder; isi penuh **Register Equipment & Tag KKS Terpadu** untuk `P1PU` (Hipoklorinasi) dan `P1GB` (dari `03-equipment-list.md` terkelompok rapi per sub-sistem: Suplai & Pre-Treatment, SWRO & ERD, BWRO & CIP, MBP & Regenerasi, Chemical Dosing, Potable Water & Neutralization Pit, Tangki Penyimpanan & Panel PLC/MCC).

- [ ] **Step 3: Isi penuh `app-c-chemicals-media.qmd`**

Hapus *callout* placeholder; isi penuh:
1. Tabel **Spesifikasi & Konsumsi Bahan Kimia Operasi, CIP & Regenerasi** (`08-chemical-consumption-p1gb.md` + `P1PU`).
2. Tabel **Spesifikasi Media Filter & Resin Penukar Ion** (`TDS Rev.1B`, `07-mb-calculation.md`, + kondisi aktual `mesh 8×16` & `Samyang/Dow`).
3. Tabel **Ringkasan Material Konstruksi Utama & Kompatibilitas Fluida** (Duplex SS `A890 Gr.3A` / `2205`, CS `A516 Gr.70` + *rubber lining* `4,8 mm`, FRP Bisphenol/Vinyl Ester, Ebonite-lined Diaphragm, Titanium/`DSA®`, SS316L, mengacu `TDS` + `EPRI Appendix B`).

- [ ] **Step 4: Perbarui `app-d-verification-register.qmd`, isi penuh `app-e-quick-ref-card.qmd`, & lengkapi `app-g-source-register.qmd`**

- `app-d`: Perbarui `ALIGN-08` (potable & service remineralization + potable chlorination tidak dilakukan di plant aktual), tambah `ALIGN-10` (*Acid Dosing SWRO*) & `ALIGN-11` (*MBP operating capacity TDS vs Appendix Q*), tutup `VER-02`, `VER-03`, `VER-04` menjadi `Resolved`, dan catat `VER-05` baru secara transparan hanya untuk volume fisik tangki Scope Doosan & datasheet PCF vendor.
- `app-e`: Hapus *callout* placeholder; susun **Quick Reference Card Operator Lapangan** siap cetak/buka cepat di ponsel (Ringkasan Target Normal & Alarm Kritis per Zona, Callout Merah **Kondisi Stop/Trip Wajib**, dan Matriks Respons Cepat 1 Menit).
- `app-g`: Daftarkan seluruh PDF konstruksi Drive Z baru (`Equipment List`, `Instrument Setpoint List Rev.3`, `Control Valve List Rev.2`, `Valve List Rev.3`, `Logic Diagram Rev.1`, `Appendix S`, `Appendix Q`, `Appendix M P1GB`, `Hydranautics TSB107.18`) serta **`The Nalco Water Handbook (4th Ed.)`**.

- [ ] **Step 5: Sinkronkan label 6 BAB di `AGENTS.md` dan `docs/BOOK_ARCHITECTURE.md`**

Perbarui penyebutan "BAB I–V" / "arsitektur 5 BAB" menjadi **BAB I–VI (6 BAB)** dengan tetap menegaskan pola wajib 4 bab per lapisan pengetahuan.

- [ ] **Step 6: Commit perubahan Task 9**

Run: `cd /home/clevraven90/books/wtp-handbook && git add lampiran/ AGENTS.md docs/BOOK_ARCHITECTURE.md && git commit -m "feat(appendices): complete Appendices A-G, close VER-02..04, and sync 6-BAB architecture docs"`
Expected: Commit sukses.

---

### Task 10: Audit Akhir, Validasi Cross-Reference, & Uji Build Quarto Web Book

**Files:**
- Verify: seluruh file di `/home/clevraven90/books/wtp-handbook/`

- [ ] **Step 1: Audit nol placeholder & cek invarian susunan `_quarto.yml`**

Run:
```bash
cd /home/clevraven90/books/wtp-handbook
grep -rn "Tahap 2B\|Kerangka Terstruktur" index.qmd bab-*/*.qmd lampiran/*.qmd || echo "ZERO PLACEHOLDERS OK"
git diff HEAD~6 -- _quarto.yml
```
Expected: `ZERO PLACEHOLDERS OK`, dan diff `_quarto.yml` hanya menunjukkan penambahan `lightbox: auto` tanpa perubahan urutan/daftar bab.

- [ ] **Step 2: Jalankan build HTML penuh Quarto**

Run: `cd /home/clevraven90/books/wtp-handbook && bash scripts/build.sh`
Expected: Exit code 0, seluruh 21 bab + 7 lampiran ter-render ke `_book/`, tidak ada warning `Unable to resolve crossref`, dan `assets/wtp-overall-flow-process.svg` tersalin utuh ke `_book/assets/`.

- [ ] **Step 3: Verifikasi output HTML untuk aset SVG & Lightbox**

Run: `grep -n "wtp-overall-flow-process.svg\|glightbox" /home/clevraven90/books/wtp-handbook/_book/bab-1-fondasi/01-overview-makeup-limits.html | head -n 10`
Expected: Tag gambar `wtp-overall-flow-process.svg` terbungkus `glightbox` (Quarto lightbox) dan `.wtp-svg-diagram`.

- [ ] **Step 4: Verifikasi status git bersih**

Run: `cd /home/clevraven90/books/wtp-handbook && git status`
Expected: Working tree clean (atau hanya commit final jika ada perbaikan minor dari hasil build).
