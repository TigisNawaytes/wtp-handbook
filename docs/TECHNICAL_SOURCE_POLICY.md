# Technical Source & Verification Policy

## 1. Purpose

This policy protects technical accuracy and makes every important plant-specific statement traceable to evidence.

## 2. Source hierarchy

For CPS-specific facts, apply this order, subject to document approval status and applicability:

1. Approved CPS plant design documents and Technical Data Sheets (TDS).
2. Approved CPS O&M manuals, SOPs, operating procedures, and control narratives.
3. Approved equipment datasheets, vendor documents, P&IDs, logic diagrams, and commissioning documents.
4. Validated CPS operating records, laboratory records, maintenance records, and inspection reports.
5. Documented field notes and engineering investigations.
6. External references such as EPRI, standards, textbooks, and peer-reviewed publications.
7. AI-generated suggestions or general model knowledge — discovery aid only, never evidence.

A newer document is not automatically authoritative if it is uncontrolled, draft, or outside its scope. Check revision, approval status, unit applicability, and effective date.

## 3. Role of external references

EPRI and other reputable references are used to:
- explain scientific and engineering principles;
- provide industry context and accepted practices;
- compare CPS design or operating philosophy with broader guidance;
- identify questions or improvement opportunities.

External references must not silently replace CPS-approved design values, operating limits, or procedures.

If CPS and EPRI differ:
1. state what each source says;
2. identify the scope and context of each;
3. explain whether the difference is expected due to design, chemistry, equipment, or operating philosophy;
4. avoid declaring one source wrong without evidence;
5. record the matter for technical review if it affects operation or safety.

## 4. Citation requirements

Every material CPS-specific numerical value, limit, setpoint, capacity, equipment configuration, sequence, and technical claim must have a traceable source.

Use the repository's established citation convention where applicable, for example:
- Plant TDS: `[TDS Rev.1B, Sec. X / hal. Y]`
- Plant O&M: `[O&M WTP Vol.1, hal. X]`
- EPRI: `[EPRI 1019635, Sec. X.Y / Table X-Y, hal. X-Y]`
- Field notes: `[CPS Note: nama-file.md]`

Never invent section numbers, table numbers, page numbers, document revisions, or filenames. If the source page is not known, cite only the verified document identity and mark the page/section for follow-up.

## 5. Numerical data classification

Classify technical values wherever confusion is possible:

- **Design value:** basis used to design or select equipment.
- **Guaranteed value:** contractual/vendor guarantee under stated conditions.
- **Normal operating target:** desired routine operating range or target.
- **Operating limit:** approved boundary for operation.
- **Alarm setpoint:** threshold that triggers an alarm.
- **Trip/interlock setpoint:** threshold or condition that initiates protective action.
- **Observed value:** measured value from a stated period and source.
- **Calculated value:** derived from stated inputs and formula.
- **Recommendation:** proposed value or action not yet approved.

Do not combine these categories into one generic “limit” column.

## 6. Conflicting, missing, or uncertain information

When sources disagree or evidence is incomplete:
- do not select a convenient value without explanation;
- show the conflicting statements and their sources;
- check document revision, operating mode, measurement location, units, and test conditions;
- label the issue **Perlu verifikasi**;
- identify the exact document, record, or responsible technical review needed.

Use a verification register with:
- issue ID;
- topic/equipment;
- disputed or missing information;
- source A and source B;
- technical impact;
- evidence required;
- owner/reviewer;
- status.

## 7. Field observations and case studies

- Preserve dates, operating context, measurement locations, and data provenance.
- Distinguish direct observation from interpretation.
- Separate confirmed root cause from possible causes.
- Do not infer causation from correlation alone.
- Record data limitations, missing measurements, sensor reliability, and alternative explanations.
- State whether corrective action was tested and whether its effectiveness was verified.

## 8. AI and external-content safeguards

AI may help summarize, organize, explain, and draft. AI must not:
- fabricate citations or source excerpts;
- generate plausible but unverified CPS values;
- infer a plant operating procedure from generic practice;
- convert vendor marketing claims into established facts;
- claim to have inspected a source file that was not available.

When source material is unavailable, draft only the general explanatory portion and create a clear evidence request for the CPS-specific portion.
