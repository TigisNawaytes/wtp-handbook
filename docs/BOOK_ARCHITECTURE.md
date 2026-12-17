# Book Architecture & Editorial Blueprint

## 1. Book identity

**Title:** WTP Technical & Operational Handbook — CPS P1GB (1 × 660 MW)

**Purpose:** A structured, traceable technical reference that connects water-treatment science, CPS plant design, operating practices, and real field experience.

The book is not:
- a generic water-treatment textbook detached from CPS;
- a collection of isolated SOPs;
- a replacement for approved CPS O&M manuals, operating procedures, or safety documents.

It is an explanatory and learning-oriented handbook that helps readers understand the system and find the right technical information.

## 2. Intended readers

Write for a mixed technical audience:
- WTP/process engineers;
- chemists and water-quality specialists;
- senior and shift operators;
- new operators and technicians;
- trainees, interns, and engineering students.

Use progressive explanation: introduce the concept simply, then develop the engineering detail. Do not assume every reader already understands membrane processes, chemical dosing, hydraulics, or water chemistry.

## 3. Recommended book structure

### Part I — General Water Treatment Knowledge

Purpose: explain the science and engineering principles that apply beyond one particular plant.

Potential chapters:
1. Role of makeup-water treatment in a power plant
2. Water chemistry fundamentals and seawater characteristics
3. Pretreatment principles: screening, biofouling control, coagulation, flocculation, clarification
4. Granular-media filtration: DMF and PSF principles
5. Membrane fundamentals: RO, transport, rejection, recovery, flux
6. Scaling, fouling, biofouling, corrosion, and membrane degradation
7. Ion exchange, mixed-bed polishing, and regeneration principles
8. Degasification and dissolved-gas control
9. Water-quality parameters and analytical methods

This part should explain general mechanisms. CPS-specific setpoints and equipment details belong in Part II or III.

### Part II — CPS P1GB Site & Design Knowledge

Purpose: explain what was designed and installed at CPS, why the design is configured that way, and how the actual plant differs from or aligns with the design basis.

Potential chapters:
1. CPS WTP design philosophy and overall process flow
2. Intake and pretreatment system configuration
3. PCF/coagulation system design and equipment
4. DMF and PSF design basis
5. Filtered-water basin, dechlorination, and cartridge filtration
6. SWRO system design
7. BWRO and degasification system design
8. MBP/mixed-bed system and regeneration facilities
9. Demineralized-water storage and distribution
10. Instrumentation, control philosophy, alarms, permissives, and interlocks
11. Equipment register, KKS, design data, and plant interfaces

Include, where available:
- process flow diagrams and P&IDs;
- design capacities and train arrangement;
- equipment datasheets and material specifications;
- design feed/product water quality;
- design recovery, flux, pressure, flow, and differential-pressure basis;
- chemical dosing design;
- instrumentation and control philosophy;
- design assumptions and limitations.

Do not fill gaps with assumed values. Record missing source data in a verification register.

### Part III — Operation & Maintenance Knowledge

Purpose: explain how the CPS system is operated and maintained across its operating lifecycle.

Begin with a system-wide operating framework:
1. Operating philosophy and responsibilities
2. Normal operation and routine monitoring
3. Startup principles and system readiness
4. Shutdown, standby, preservation, and restart
5. Changeover, train availability, and abnormal operating modes
6. Sampling, testing, and performance trending
7. Chemical preparation, handling, and dosing
8. Cleaning and maintenance management

Then provide process-specific operating sections:
- PCF operation and cleaning;
- DMF/PSF filtration, backwash, rinse, and return to service;
- SWRO normal operation, startup, shutdown, flushing, and CIP;
- BWRO operation, shutdown, preservation, and CIP where applicable;
- MBP operation, exhaustion, separation, regeneration, rinsing, and return to service;
- storage and distribution operation.

Important distinction:
- **Commissioning** is not the same as routine startup.
- **Startup/shutdown** sequences must be based on approved CPS documents.
- **CIP** is a cleaning procedure with process-specific prerequisites and acceptance criteria, not a generic recipe.
- General lifecycle principles can be explained centrally; exact unit-specific steps belong with the relevant process unit.

### Part IV — Troubleshooting & Case Studies

Purpose: connect theory and design to real plant behavior.

Suggested structure:
1. Troubleshooting methodology and evidence collection
2. Pretreatment and filtration problems
3. RO performance degradation
4. BWRO, degasifier, and MBP problems
5. Product-water quality excursions
6. Chemical dosing and instrumentation problems
7. Case-study library
8. Root-cause analysis and lessons learned

Use a consistent case-study structure:
- case ID, date/period, unit/system;
- symptom and operational impact;
- operating context and relevant trends;
- evidence and data quality;
- hypotheses considered;
- analysis and mechanism;
- confirmed cause versus suspected cause;
- corrective/preventive actions;
- result and follow-up;
- lessons learned;
- source files and review status.

Do not present an unconfirmed hypothesis as a confirmed root cause.

### Part V — Technical Reference & Appendices

Potential appendices:
- KKS and equipment register;
- chemicals and media specifications;
- design and operating data sheets;
- approved operating limits and setpoints;
- quick-reference cards;
- sampling and analytical methods;
- glossary;
- abbreviations;
- source register and revision history.

Reference tables should identify whether each value is a design value, approved operating limit, normal target, alarm/trip setpoint, observed value, or recommendation.

## 4. Two navigation paths

The book should support two ways of reading:

**Knowledge path**
General principles → CPS design → operation → troubleshooting → case studies.

**Task path**
Understand a process → find its CPS configuration → operate it → clean/maintain it → diagnose problems.

Use cross-links and a clear index so a reader can move between these paths without duplicated explanations.

## 5. Recommended process-unit knowledge package

For each major unit, group related knowledge so readers do not need to search across many distant chapters:

1. Purpose and role in the WTP process
2. General principle (link to Part I for detailed theory)
3. CPS design and configuration
4. Main equipment and instrumentation
5. Design basis and operating envelope
6. Normal operation
7. Startup and return to service
8. Shutdown, standby, and preservation
9. Backwash, regeneration, cleaning, or CIP as applicable
10. Monitoring and performance evaluation
11. Troubleshooting
12. Related case studies
13. References and verification gaps

Use this package as a logical pattern, not a rigid requirement. Avoid repeating full theory already explained in Part I.

## 6. Content placement rules

- General scientific mechanism → Part I.
- CPS-specific design, equipment, capacity, and configuration → Part II.
- Approved operating steps and routine practices → Part III.
- A specific historical incident or investigation → Part IV.
- Reusable lists, specifications, limits, and terminology → Part V.
- If content belongs in two places, write the full explanation once and use a cross-reference elsewhere.

## 7. Restructuring existing material

Do not discard existing chapters simply because the new architecture differs.

For every existing file:
1. identify its current subject and source basis;
2. map each section to the new part/chapter;
3. identify duplicate content;
4. identify missing technical design and operational content;
5. decide whether to retain, split, merge, rename, or move;
6. update Quarto navigation and all cross-references only after the mapping is approved.

Maintain a migration table with columns: current file, current content, proposed destination, action, dependencies, and status.
