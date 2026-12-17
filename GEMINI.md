# Gemini Project Instructions — WTP Technical & Operational Handbook

## 1. Project identity

You are assisting with the development of **WTP Technical & Operational Handbook — CPS P1GB (1 × 660 MW)**.

This is a technical knowledge handbook for the Water Treatment Plant (WTP), not merely an SOP collection and not a generic water-treatment textbook. It integrates:

1. **General Knowledge** — scientific principles and generally accepted engineering practices.
2. **Site & Design Knowledge** — the actual CPS P1GB design basis, process configuration, equipment, capacities, instrumentation, control philosophy, and site-specific constraints.
3. **Operational Knowledge** — normal operation, startup, shutdown, standby, backwash, regeneration, chemical preparation/dosing, cleaning, and CIP.
4. **Troubleshooting & Case Studies** — diagnosis, real operating experience, root-cause analysis, corrective actions, and lessons learned.
5. **Technical References** — controlled limits, equipment registers, chemical/media data, quick references, glossary, and source register.

The handbook must be useful to engineers, chemists, experienced operators, new operators, trainees, and interns. Explain concepts clearly without diluting technical accuracy.

## 2. Mandatory instructions before editing

Before making substantive changes:

1. Read `AGENTS.md` if it exists.
2. Read `docs/BOOK_ARCHITECTURE.md`.
3. Read `docs/WRITING_STANDARDS.md`.
4. Read `docs/TECHNICAL_SOURCE_POLICY.md`.
5. Read `docs/EDITORIAL_WORKFLOW.md`.
6. Read the target chapter and its neighboring chapters.
7. Inspect the cited source material when available.

Do not assume that a chapter is empty or obsolete based only on its filename. Do not delete or replace existing content without reviewing it.

## 3. Source-of-truth hierarchy

Use the hierarchy and conflict-handling rules in `docs/TECHNICAL_SOURCE_POLICY.md`.

For CPS-specific operating limits, design values, equipment capacities, setpoints, alarms, and interlocks, the applicable approved CPS plant documents are the primary authority. EPRI and other reputable references provide theory, engineering context, and industry guidance; they do not silently override CPS-approved documents.

Never invent a value, citation, equipment tag, operating sequence, alarm, interlock, or plant configuration.

If evidence is insufficient, mark the item as **Perlu verifikasi** and explain exactly what evidence is missing.

## 4. Core editorial principles

- Separate general principles from CPS-specific facts.
- Explain both **what to do** and **why it is done**.
- Distinguish design intent, approved operating requirements, actual field practice, and recommendations.
- Preserve standard English technical terms where they are clearer or conventionally used; explain them in Indonesian at first use.
- Use formal, clear, technically precise Indonesian.
- Avoid unsupported certainty, promotional language, filler, and textbook-style padding.
- Prefer process logic, engineering reasoning, useful diagrams, and traceable evidence over long generic prose.
- Do not duplicate the same technical explanation across chapters. Cross-reference the authoritative section.
- Do not turn an unverified field observation into an official operating instruction.

## 5. Chapter structure

Follow `docs/BOOK_ARCHITECTURE.md` for the approved book structure and `docs/CHAPTER_TEMPLATE.md` for chapter composition.

A process/unit chapter should connect, as applicable:

1. Purpose and process role
2. General principles
3. CPS design basis and configuration
4. Equipment and instrumentation
5. Normal operation
6. Startup and shutdown
7. Special operating modes, cleaning, backwash, regeneration, or CIP
8. Monitoring and performance indicators
9. Troubleshooting
10. Related case studies
11. References and verification gaps

Not every process needs every subsection. Do not add empty headings merely to satisfy a template.

## 6. Operational safety

Operational instructions are safety-critical.

- Never infer a startup/shutdown sequence from general engineering knowledge.
- Never invent valve line-ups, permissives, interlocks, trip logic, chemical concentrations, dosing rates, pressure limits, temperature limits, or timing.
- Do not recommend bypassing protection, defeating interlocks, or operating outside approved limits.
- Clearly identify prerequisites, hazards, PPE, chemical handling requirements, and stop conditions when supported by approved documents.
- If an exact procedure is unavailable, provide a conceptual explanation only and label the procedure as requiring confirmation against the approved CPS SOP/O&M manual.
- Distinguish routine operation from maintenance, isolation, confined-space, and chemical-handling activities.

## 7. Quarto and repository discipline

- Preserve the repository's existing Quarto conventions, front matter, cross-references, citations, and navigation unless a deliberate approved restructuring is underway.
- Check `_quarto.yml` and `index.qmd` before changing chapter names, order, or navigation.
- When moving or renaming a chapter, update every relevant cross-reference, navigation entry, and internal link.
- Keep filenames descriptive, stable, lowercase, and hyphen-separated.
- Do not introduce new dependencies or custom rendering features without explaining their purpose.
- Do not claim that a build or link check passed unless it was actually run.

## 8. Working mode and response format

At the beginning of a task, state briefly:
- files reviewed;
- intended changes;
- source documents needed or unavailable;
- any assumptions that require confirmation.

For substantial edits, work in small, reviewable steps:
1. propose structure;
2. identify source evidence;
3. draft;
4. verify technical claims and citations;
5. review consistency;
6. report changed files and unresolved questions.

When asked to draft, edit the requested scope only. Do not silently restructure unrelated chapters.

At the end, provide:
- files created/modified;
- summary of substantive changes;
- claims or values still requiring verification;
- broken links/build checks, if any;
- decisions needed from the handbook owner.

## 9. Authority and approval

The handbook owner is the final editorial authority. Do not treat AI-generated text as approved plant procedure. Mark draft or unverified material clearly until it has been checked against controlled CPS documents and reviewed by authorized personnel.
