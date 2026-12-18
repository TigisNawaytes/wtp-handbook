# Book Architecture — WTP Technical & Operational Handbook (CPS P1GB & P1PU)

## 1. Model Arsitektur: Process-Flow BAB + 5 Knowledge Layers Inside
Buku ini menerapkan arsitektur **berbasis alur proses pada tingkat BAB (`BAB I–VI`, 6 BAB)** dengan **5 lapisan pengetahuan terstruktur di dalam setiap BAB proses**, dilengkapi **Lampiran A–G**. Pola yang sama dapat direplikasi untuk buku seri berikutnya (*Water & Steam Cycle*, *WWTP*, *Environmental*).

### Struktur Folder & BAB
- `bab-1-fondasi/` — **BAB I: Fondasi Air Baku & Target Kemurnian WTP** (`01-overview-makeup-limits.qmd`, `02-seawater-characteristics.qmd`)
- `bab-2-hypochlorination/` — **BAB II: Sistem Hipoklorinasi & Kontrol Biologis (`P1PU`)** (`03-biocontrol-macrofouling-chemistry.qmd`, `04-p1pu-technical-design.qmd`, `05-p1pu-operation-cleaning.qmd`, `06-p1pu-troubleshooting-case.qmd`)
- `bab-3-pretreatment/` — **BAB III: Pre-Treatment: Koagulasi, Filtrasi Media & Deklorinasi (`P1GB`)** (`07-pretreatment-general-principles.qmd`, `08-pretreatment-technical-design.qmd`, `09-pretreatment-operation-maintenance.qmd`, `10-pretreatment-troubleshooting-case.qmd`) — *pola 4 bab per lapisan identik dengan BAB II*
- `bab-4-desalinasi-ro/` — **BAB IV: Sistem Desalinasi Membran: SWRO & BWRO (`P1GB`)** (`11-ro-general-principles.qmd`, `12-ro-technical-design.qmd`, `13-ro-operation-cip.qmd`, `14-ro-troubleshooting-case.qmd`) — *pola 4 bab per lapisan identik dengan BAB II*
- `bab-5-demineralisasi-mbp/` — **BAB V: Sistem Demineralisasi: Mixed Bed Polisher (`P1GB`)** (`15-mbp-general-principles.qmd`, `16-mbp-technical-design.qmd`, `17-mbp-operation-regeneration.qmd`, `18-mbp-troubleshooting-case.qmd`) — *pola 4 bab per lapisan identik dengan BAB II*
- `bab-6-storage-monitoring/` — **BAB VI: Penyimpanan, Monitoring Kinerja & Troubleshooting Terpadu** (`19-demin-storage-distribution.qmd`, `20-performance-monitoring-kpi.qmd`, `21-integrated-troubleshooting-cases.qmd`)
- `lampiran/` — **Lampiran A–G: Technical References** (`app-a` s.d. `app-g`)

## 2. Aturan Wajib: Pola 4 Bab per Lapisan di Setiap BAB Proses (Model Acuan = BAB II)
Setiap BAB proses (BAB II, BAB III, BAB IV, dan seterusnya pada seri buku lain) **WAJIB** menggunakan pola **4 bab/file terpisah berdasarkan lapisan pengetahuan** agar navigasi sidebar konsisten di seluruh buku:
1. **Bab Lapisan 1 — General Knowledge**: Teori dasar, mekanisme fisika/kimia/biologi, dan standar `EPRI 1019635`.
2. **Bab Lapisan 2 — Technical Design Knowledge**: 9 dimensi desain plant CPS (*design philosophy*, *process flow/config*, *capacity & equipment sizing*, *hydraulic design*, *material selection*, *chemical dosing design*, *I&C / interlocks*, *operating envelope*, dan *design assumptions & limitations*).
3. **Bab Lapisan 3 — Operation & Maintenance Knowledge**: *Start-up*, *normal operation & performance monitoring*, *shutdown/standby/preservation*, serta *intermittent actions* (*acid cleaning*, *jar test*, *backwash*, CIP, regenerasi, ganti elemen).
4. **Bab Lapisan 4 — Troubleshooting & Case Study**: Matriks gejala/penyebab/verifikasi/kondisi *stop*, diikuti studi kasus aktual CPS (`CS-xx`), analisis akar masalah, modifikasi (PMR), dan hasil verifikasi.

## 3. Prinsip Proporsionalitas
Pola 4 bab di atas wajib untuk seluruh BAB proses. Pengecualian hanya berlaku untuk BAB fondasi/konteks (misalnya BAB I mengenai profil air laut tidak memiliki prosedur *cleaning/regeneration*) dan BAB penutup/lintas-unit (BAB VI).
