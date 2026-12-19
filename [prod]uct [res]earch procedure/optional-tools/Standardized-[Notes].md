# Standardized product research Notes

## Purpose and inputs

Format the latest available research for one product into a compact Notes cell. Use the dossier, latest decision, subsequent evidence updates and existing spreadsheet row when available. This is a formatting task; missing facts become named gaps rather than a new research assignment.

Preserve Product ID, exact variant, country, historical decision provenance and original/current URL records. Use only facts in the supplied records. A formatting example does not establish product facts.

In staged Individual Prompt 2, this is the P2-8 Notes module. Use the supported P2-7 opportunity verdict, separate sample readiness and latest source/financial records. The main controller requests Outputs B/C in one downloadable HTML export; generate Notes once and reuse it in both tables. That explicit controller instruction supplies the export request; do not require a separate request for each table or duplicate them in chat unless asked. No new browsing, score changes or decision upgrades during formatting. Standalone formatting below still defaults to Notes only.

Outputs B/C must contain the exact same complete Notes cell in HTML and any requested/fallback chat tables or additional spreadsheet exports; the horizontal row is not a shorter version. When both orientations are requested, reuse all eleven shared field values unchanged under the main prompt's parity contract (`Product ID / Name` maps to `Product Name`). Display source links as short, descriptive clickable text with the full direct URL embedded, not as exposed addresses, source-ID-only references or "See above." Keep identical text, link labels and destinations in both orientations; retain full URLs in the underlying records. Follow the main prompt's HTML read-back/parity checks and optional spreadsheet link-format rules. Fix mismatches before publishing; formatting does not authorize omission or abbreviation. The final HTML supplements, never replaces or converts, the existing research-state workbook/JSON fallback and its saving checks.

### Saved-state input and ownership

In staged Prompt 2, use the active product's actual records loaded by the controller from its validated research state or complete portable exports. Return findings, source records and explicit revisions to that controller; it alone saves the next state version. Do not create a second writer or claim that this module saved a file. Preserve full source references and changed values needed to reproduce the result, not just IDs or a verdict. In standalone use, read supplied state/exports and return the normal bounded output as a portable update; include complete new source records where applicable. If earlier records are unavailable, name the missing file or records instead of reconstructing facts from chat memory.

## Notes contract

Target 180-240 words; maximum 280 words excluding URL strings. Use these labels in order:

- PRODUCT: Product ID, exact variant, target country and material compatibility/specification limits. For an OEM opportunity, distinguish the unchanged retail reference from the intended OEM model/offer and selection/approval status.
- EVIDENCE: Strongest marketplace, supplier and UGC findings. Include dates, currencies and exact/comparable/category relevance where they affect interpretation. Include app, refill or competitor details here only when relevant.
- ECONOMICS: Keep Retail reference, Supplier purchase price and Landed cost/status separate. Include base-case contribution, CAC assumption and break-even measures when actually established; otherwise state the key unknown. Distinguish exact/comparable offers, quoted/advertised prices, estimates and verified costs; retail and affordability targets are not wholesale quotations.
- DEMAND / SCORE: Qualitative traction ENCOURAGING / MIXED / WEAK / UNASSESSABLE with supporting facts, current/historical and country/model scope, HIGH/MEDIUM/LOW evidence confidence, UAE validation/next check, commercial points with their /80 or assessed-weight denominator, overall confidence and separate core coverage. Include the assessment date. Do not assign demand points or redistribute its retired weight. Label marketplace-associated/global evidence honestly; missing UGC is not a demand penalty. Preserve historical scores/denominators; if only an old index exists, label it historical and the current traction NOT REASSESSED. Formatting never converts scores, creates a traction verdict or upgrades a decision.

- PROMISING: Up to three specific supported reasons. Include `POTENTIAL SOURCING OPPORTUNITIES:` when supported by the supplied research: up to two relevant OEM leads/source IDs, quote status and a proposed useful improvement if recorded. Label untested improvements PROPOSED. A sourcing possibility is not product-quality proof or purchase approval. Keep details in the existing supplier records and stay within the Notes limit; do not add another heading or conduct new research.
- RISKS: Up to three material unresolved or confirmed problems. Move resolved concerns into the facts and preserve their resolution in the underlying evidence record.
- COLLECT: Up to three prioritized, decision-changing actions with owner/timing. Refer to the existing detailed gap register for additional required actions so compactness does not hide blockers.
- DECISION / NEXT: Preserve the recorded opportunity YES / MAYBE / NO and separately label Sample readiness: APPROVED / PENDING / BLOCKED / NOT ASSESSED, then the exact next action. YES means worth pursuing, not confirmed profit or sample approval. Only YES plus APPROVED with satisfied entry checks permits Stage 3 validation, not payment, pilot or inventory. If only screening/legacy SAMPLE / RESEARCH MORE / HOLD / DROP exists, keep it explicitly historical or screening and state the current fields NOT REASSESSED; formatting cannot manufacture the new assessment.

For a requested full row, put both current fields in the unchanged Research Decision cell, for example `YES - PURSUE; Sample readiness: PENDING - exact-model quote needed`. Reuse this exact shared cell and the complete Notes in both B/C orientations. Do not add a readiness column or map a legacy code into a new verdict. If an active new-format assessment is required but missing, request targeted P2-7 reassessment rather than issuing a final current-format export from guesses; historical formatting alone preserves the historical labels.

Use short statements and evidence IDs already present in the source register. Avoid repeating URLs stored in dedicated columns. Include material contradictory prices, original currencies, absent shipping costs and unverified supplier relationships. Never reuse an example's scores, supplier names, screenshots or product claims.

## Optional existing-row update

Default output is one copy-ready Notes cell only, with no report or introduction. If explicitly asked to update the complete row, require its existing values and return the same eleven columns:

```text
| Product Name | Category | Competitor/Product Link | Supplier Link | Product Cost (USD) | Competitor Selling Price (USD) | UGC Video/Post Link | UGC Views / Engagement | Trend / Demand | Research Decision | Notes |
```

Update only fields changed by supported new evidence. Preserve unaffected values, identity, original/current URLs and important competitor/supplier/UGC links. Keep historical values and change reasons in the supplied evidence/change record; do not silently overwrite a contradiction. Do not add columns, reconstruct missing old cells or invent currency conversions. If the row is absent, return Notes only and identify that dependency.

For an authorized row export/update, retain the Product Cost (USD) header and label its contents `Retail: [original/same-product reference price/status]; Supplier: [purchase subject/model and price/status; unselected comparable offer if captured]; Landed: [purchase subject and supported amount, labelled estimate or UNKNOWN]`. Distinguish an approved selected OEM price from branded wholesale and from unselected leads; formatting cannot select an OEM or approve a model change. Use only supplied records, with source/date and quantity/currency/cost bases recoverable. A missing quote does not erase a known retail reference; each unknown remains separate. Do not silently change procurement inputs, upgrade verification/decisions or rewrite historical rows merely to introduce the labels.

Return text for review. This prompt does not instruct an external spreadsheet write.
