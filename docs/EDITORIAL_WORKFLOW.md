# Editorial Workflow & Quality Gate

## 1. Work in controlled stages

Do not rewrite a large part of the handbook in one unreviewed pass.

### Stage A — Understand
- Read the project instructions and relevant chapters.
- Identify the intended reader and purpose of the requested change.
- Identify all relevant source documents.
- Map the current content and cross-references.

### Stage B — Plan
- State which file(s) should change and why.
- Propose the section outline.
- Identify content to retain, move, merge, or remove.
- List missing evidence and unresolved decisions.
- Wait for approval before broad restructuring.

### Stage C — Draft
- Draft from verified source material.
- Separate general knowledge from CPS-specific information.
- Add citations as the content is written, not as an afterthought.
- Use diagrams/tables only when they improve understanding.
- Cross-link related chapters instead of duplicating explanations.

### Stage D — Technical verification
Check every:
- numerical value and unit;
- equipment capacity and configuration;
- operating limit and setpoint;
- chemical concentration and dosage;
- startup/shutdown/CIP/backwash/regeneration step;
- alarm, permissive, interlock, and trip statement;
- equation and calculation basis;
- citation and page/section reference.

### Stage E — Editorial verification
Check:
- logical flow for the intended audience;
- consistent terminology;
- distinction between theory, design, approved operation, and field observation;
- absence of unnecessary repetition;
- readable tables and figures;
- valid internal links and Quarto cross-references.

### Stage F — Report and review
Report:
- files modified;
- key changes;
- sources used;
- items still requiring verification;
- assumptions;
- links or build checks performed;
- decisions needed from the handbook owner.

## 2. Definition of done

A section is not “complete” merely because prose has been generated.

A section is ready for technical review when:
- its purpose and scope are clear;
- material claims have sources or explicit verification labels;
- values and units are checked;
- design data and operating requirements are not conflated;
- operational instructions are traceable to approved documents;
- diagrams accurately distinguish actual configuration from conceptual explanation;
- related chapters are cross-linked;
- unresolved issues are visible.

A section is ready for publication only after the designated human technical reviewer has approved its content.

## 3. Restructuring and migration control

Before moving or renaming existing chapters, prepare a migration matrix:

| Existing file | Existing subject | Proposed destination | Action | Cross-references affected | Status |
|---|---|---|---|---|---|

Do not delete original material until:
- its content has been reviewed;
- all useful information has a destination;
- citations and figures are preserved;
- links and navigation are updated;
- the handbook owner approves the migration.

## 4. Review checklist

- [ ] Does the section answer a clear reader question?
- [ ] Is general theory separated from CPS-specific information?
- [ ] Is the design basis explained where relevant?
- [ ] Are operating steps supported by approved documents?
- [ ] Are values correctly classified and sourced?
- [ ] Are uncertain claims clearly labeled?
- [ ] Are figures and tables traceable?
- [ ] Are terms and abbreviations consistent?
- [ ] Are related sections cross-linked?
- [ ] Have Quarto navigation and internal links been checked?
- [ ] Has a human technical review been requested where required?
