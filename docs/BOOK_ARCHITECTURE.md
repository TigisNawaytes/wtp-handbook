# Book Architecture — WTP Technical & Operational Handbook (CPS P1GB & P1PU)

## 1. Model Arsitektur: Process-Flow BAB + 5 Knowledge Layers Inside
Buku ini menerapkan arsitektur **berbasis alur proses pada tingkat BAB (`BAB I–V`)** dengan **5 lapisan pengetahuan terstruktur di dalam setiap BAB proses**, dilengkapi **Lampiran A–G**. Pola yang sama dapat direplikasi untuk buku seri berikutnya (*Water & Steam Cycle*, *WWTP*, *Environmental*).

### Struktur Folder & BAB
- `bab-1-fondasi/` — **BAB I: Fondasi Air Baku & Target Kemurnian WTP** (`01-overview-makeup-limits.qmd`, `02-seawater-characteristics.qmd`)
- `bab-2-hypochlorination/` — **BAB II: Sistem Hipoklorinasi & Kontrol Biologis (`P1PU`)** (`03-biocontrol-macrofouling-chemistry.qmd`, `04-p1pu-technical-design.qmd`, `05-p1pu-operation-cleaning.qmd`, `06-p1pu-troubleshooting-case.qmd`)
- `bab-3-pretreatment/` — **BAB III: Pre-Treatment: Koagulasi, Filtrasi Media & Deklorinasi** (`07-coagulation-static-mixer-pcf.qmd`, `08-dmf-psf-filtration.qmd`, `09-fwb-dechlorination-cartridge.qmd`)
- `bab-4-ro-demin/` — **BAB IV: Desalinasi Membran RO & Demineralisasi** (`10-swro-system.qmd`, `11-bwro-degasification.qmd`, `12-mbp-regeneration.qmd`)
- `bab-5-storage-monitoring/` — **BAB V: Penyimpanan, Monitoring Kinerja & Troubleshooting Terpadu** (`13-demin-storage-distribution.qmd`, `14-performance-monitoring-kpi.qmd`, `15-integrated-troubleshooting-cases.qmd`)
- `lampiran/` — **Lampiran A–G: Technical References** (`app-a` s.d. `app-g`)

## 2. Lima Lapisan Pengetahuan di Dalam Setiap Unit Proses
Setiap unit proses (dapat berupa 1 bab utuh atau beberapa bab berurutan seperti pada BAB II) mencakup secara proporsional:
1. **General Knowledge** — Teori dasar, mekanisme fisika/kimia/biologi, dan standar `EPRI 1019635`.
2. **Technical Design Knowledge** — 9 dimensi: *design philosophy*, *process flow/config*, *capacity & equipment sizing*, *hydraulic design*, *material selection*, *chemical dosing design*, *I&C / interlocks*, *operating envelope*, dan *design assumptions & limitations*.
3. **Operation & Maintenance Knowledge** — *Start-up*, *normal operation & performance monitoring*, *shutdown/standby/preservation*, serta *intermittent actions* (*acid cleaning*, *backwash*, CIP, regenerasi).
4. **Troubleshooting** — Gejala, penyebab, verifikasi lapangan, tindakan korektif, dan kondisi *stop/trip*.
5. **Case Study** — Kejadian aktual CPS, analisis akar masalah, modifikasi (PMR), dan hasil verifikasi.

## 3. Prinsip Proporsionalitas
Judul sub-bab tidak harus kaku (*hard-coded*), dan lapisan yang secara alamiah tidak ada pada suatu topik (misalnya tidak ada O&M/cleaning pada profil air laut) tidak perlu dipaksakan.
