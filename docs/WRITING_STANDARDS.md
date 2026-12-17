# Writing Standards

## 1. Language and tone

- Use formal, clear, professional Indonesian.
- Retain standard English technical terms where they are commonly used in power-plant and water-treatment engineering.
- At first occurrence, provide the Indonesian meaning or a concise explanation when useful.
- Use one term consistently throughout the book.
- Avoid conversational filler, exaggerated claims, marketing language, and unnecessary repetition.
- Explain complex ideas in progressive layers: concept → mechanism → engineering implication → CPS application.

## 2. Audience-aware explanation

For each major topic, answer as relevant:
1. What is it?
2. Why is it needed?
3. How does it work?
4. Which variables control its performance?
5. What happens when it does not work properly?
6. How is it applied at CPS?
7. What should an operator or engineer monitor?

Do not oversimplify technical mechanisms. A beginner-friendly explanation must remain scientifically correct.

## 3. Terminology and abbreviations

- Define abbreviations at first use in each major context or maintain a glossary.
- Use consistent capitalization and spelling for equipment, process names, chemical names, and units.
- Do not invent expansions for KKS tags or abbreviations.
- Distinguish similar terms (e.g. flux vs. flow, recovery vs. rejection, scaling vs. fouling).
- Keep chemical formulas and symbols technically correct.

## 4. Numbers, units, and equations

- Use SI units unless the source or plant convention requires another unit.
- Keep units attached to every numerical value.
- Use consistent notation for pressure, flow, temperature, concentration, conductivity, turbidity, and water-quality parameters.
- State the basis of percentages and ratios.
- Define symbols immediately below or beside equations.
- State assumptions and operating conditions for calculated values.
- Do not imply a design value is an operating limit, or a normal target is an alarm/trip setpoint.
- Preserve source precision; do not add false precision.

## 5. Tables

Use tables when they improve comparison, lookup, or traceability.

Recommended table columns depend on the topic. For technical values, consider:
- Parameter;
- value;
- unit;
- classification/basis;
- applicable equipment or operating mode;
- source;
- verification status.

For chemical dosing, distinguish design dosage, actual dosage, concentration of prepared solution, pump capacity, and controlled operating target.

Avoid very wide tables that are unreadable on mobile. Split tables by topic where necessary.

## 6. Diagrams and figures

Prefer diagrams that explain engineering relationships:
- process flow diagrams;
- simplified process schematics;
- control/logic diagrams;
- operating sequence diagrams;
- cause-and-effect diagrams;
- trend plots;
- troubleshooting decision trees.

Every figure must have:
- a meaningful caption;
- defined abbreviations where needed;
- source or statement that it is an author-created conceptual diagram;
- a clear distinction between actual CPS configuration and simplified explanatory schematic.

Never depict an assumed configuration as an as-built plant drawing.

## 7. Callouts and information labels

Use a consistent set of callout types:

- **Plant Design Basis — CPS P1GB:** approved design information and plant-specific configuration.
- **Standar & Teori — EPRI/Referensi Teknis:** general principles and external engineering guidance.
- **Catatan Penyelarasan & Verifikasi Teknis:** differences, ambiguities, missing data, or items requiring confirmation.
- **Peringatan Operasi & Interlock:** safety-critical constraints, approved limits, permissives, alarms, and interlocks.
- **Pengalaman Lapangan — CPS:** documented observations and lessons from actual operation.

Do not use a callout to make unsupported content look authoritative.

## 8. Distinguish types of statements

Make it clear whether a statement is:
- established scientific principle;
- CPS design basis;
- approved operating requirement;
- actual observed operating practice;
- engineering interpretation;
- hypothesis under investigation;
- recommendation requiring review.

Use explicit wording such as:
- “Dokumen desain menetapkan…”
- “Manual operasi menyebutkan…”
- “Data operasi periode … menunjukkan…”
- “Temuan ini mengindikasikan…”
- “Salah satu hipotesis yang perlu diuji adalah…”
- “Perlu dikonfirmasi terhadap dokumen …”

## 9. Quarto/Markdown style

- Follow existing Quarto conventions in the repository.
- Use descriptive headings and a logical hierarchy.
- Use cross-references for figures, tables, equations, and chapters where supported by the current project configuration.
- Avoid hard-coded links when a stable Quarto cross-reference is available.
- Keep front matter consistent with neighboring files.
- Do not change global rendering options without explaining the reason.
