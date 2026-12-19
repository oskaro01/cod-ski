# Research modules and standalone tools

These files are separate modules and tools used by Individual Prompt 2 v1.11.6. The folder name is retained for existing paths. Demand assessment, a gap audit, the decision explanation and Notes are part of the staged workflow. Additional browsing happens only when a material question needs it. Each file can also run independently for a later update.

| Need | File | Result |
|---|---|---|
| P2-3: marketplace, buyer, category/problem and creator evidence | `[UGC]-Search-and-Demand-Validation.md` | Demand assessment and focused evidence supplement; legacy filename retained |
| P2-6: audit and close decision-changing gaps | `[Evidence-Gap]-Closure.md` | Changes, unresolved dependencies and provisional readiness |
| P2-7: explain the fully assessed decision | `Product-[Decision]-Summary.md` | Decision, promising evidence, risks and next actions |
| P2-8: format final findings | `Standardized-[Notes].md` | Notes reused in complete B/C tables inside one link-enabled HTML export |
| Optional after P2-5: compare sourcing routes and sales channels | `[Sourcing]-Route-and-Channel-Viability-Check.md` | Up to four combinations; contribution or a conditional buying ceiling, blockers and next actions |

Typical use:

```text
P2-1 Identity > P2-2 Market/reviews > P2-3 Demand/UGC
 > P2-4 Suppliers > P2-5 Economics/risks > P2-6 Gap audit/closure
 > P2-7 Final decision > P2-8 Notes/exports
 > Stage 3 only with opportunity YES, sample readiness APPROVED and entry evidence
```

Each stage publishes findings and waits for CONTINUE. The main controller sets timing, output limits and approval gates. Reuse findings already captured; the modules do not launch repeated research automatically. P2-6 always audits gaps but can finish without browsing when none need research. The demand module can also support earlier screening as a standalone evidence tool; it cannot award that stage's YES.

The route/channel check is a separate optional tool, not a fifth required module. Use it only when requested after P2-5, with actual P2-4/P2-5 records. It returns at most 500 words, reuses the existing base case and compares only relevant alternatives without fresh discovery by default. The controller saves the findings under P2-5 and keeps P2-6 next; ordinary CONTINUE skips the optional check. It cannot switch the selected offer/channel, approve contact/spending or replace final decision gates. In another chat, attach this tool and the actual relevant state/exports; a filename or source-ID list is insufficient.

P2-4 itself accounts for all seven purchasing routes in a concise applicability/coverage ledger. Applicable routes need inspected evidence or a recorded targeted attempt; unattempted routes cannot be presented as checked. Reuse that ledger in the optional comparison and P2-6 rather than repeating supplier discovery. Private quotations remain dependencies, not prerequisites for a completed bounded public check. The four-combination optional comparison and the seven-route discovery ledger serve different purposes and stay separate.

## How to run

For the staged workflow, supply the main Individual Prompt 2 and the four required module files listed above in a browsing-enabled chat; attach the optional route/channel tool only when requested. An agent with workspace access can read the modules at their assigned stage. ChatGPT cannot open a local path just because the prompt names it: attach the files at the start, or supply a requested module when needed. The controller discloses missing modules and follows its own available standards without pretending the missing file was read.

Prompt 2's HTML delivery revision changes only final presentation: P2-8 supplies one validated HTML file containing both complete tables and identical Notes, with a short chat checkpoint instead of compulsory duplicate tables. Research-state checkpoints remain workbook-first with the existing JSON/text fallbacks, backups, preservation and read-back checks. HTML is not a replacement memory file. Extra formatted spreadsheets or external working-sheet writes require an explicit request; the normal research-state workbook still saves as before.

For standalone use, paste only the tool needed for the current question. Identify Product ID, exact variant and target country; reuse actual available records. In another conversation, supply the relevant stage findings, sources and latest supported decision. IDs alone cannot recover missing research.

Carry forward original/current product URLs, source references, dates and historical decisions. Each tool returns a bounded output and a checkpoint if unfinished. Use the main controller's research-state file or complete portable exports to preserve actual findings instead of relying on earlier chat messages.

## Saved-state ownership

The main Individual Prompt 2 contains the complete state-saving rules and is the sole writer of the versioned research workbook/JSON file. It reopens state before each stage, passes relevant records to a module, then saves and validates that module's findings with the stage output. Modules return complete changes and source records; they do not create competing versions or claim a write succeeded. No additional protocol attachment is required.

For standalone module use, provide the latest applicable state or actual product/source exports and keep the normal bounded output as a portable update. Request missing records when necessary; do not reconstruct facts from IDs or memory. Download the controller's checkpoint versions and reattach the latest if unavailable before later decisions/exports. If no file tools are available, `TEXT EXPORT ONLY` means the factual unit records must be retained and supplied for future work.

## Corrections made to the working notes

- Removed product-specific scores (70, 40 and 65), assumed screenshots and NIIMBOT/Baby Brezza facts from reusable instructions.
- Kept exact-product, competitor, category and problem evidence distinct. Related interest can reveal an opportunity but cannot prove the candidate's performance or sales.
- Separated research from summary/Notes formatting to reduce repeated browsing and output.
- Kept supplier documents before payment separate from physical tests after sample receipt; collection tasks state their timing.
- Preserved the existing 11-column sheet. Current decisions separate opportunity YES / MAYBE / NO from sample readiness APPROVED / PENDING / BLOCKED / NOT ASSESSED. The Research Decision cell and Notes preserve both fields identically across B/C; legacy SAMPLE / RESEARCH MORE / HOLD / DROP remain historical, not automatic mappings.

## Current methodology

Individual Prompt 2 execution is v1.11.6. Opportunity YES means supported potential worth a bounded next action, often a supplier quote, not confirmed profit. Missing private prices alone need not force MAYBE; an imaginary discount cannot justify YES. Sample readiness is assessed separately, and no module before P2-7 may finalize potential or approve a sample. Qualitative public-market traction remains ENCOURAGING / MIXED / WEAK / UNASSESSABLE with facts and separate HIGH/MEDIUM/LOW evidence confidence. UAE is the default launch market; disclose actual country/model and current/historical scope. Regional storefront feedback may be MARKETPLACE-ASSOCIATED without proving buyer residency; explicitly global/imported pools are not GCC purchasing. One credible activity source can justify research; independent corroboration strengthens confidence rather than satisfying a fixed quota. Missing GCC UGC is not a traction/confidence penalty. Relevant inspected creative demonstrations remain part of U1, including international/editorial/brand evidence with limits disclosed.

Sample readiness APPROVED retains 15 core items, 80% core minimum, four assessable commercial dimensions, confidence A/B and all financial/safety/supplier entry gates. Those thresholds do not determine whether a quotation request is worthwhile. D1/D2 require a market case adequate for a bounded sample, with scope, confidence and UAE validation; an ENCOURAGING label alone does not approve a sample. Resolve named UAE demand/fit dependencies before a UAE commercial pilot. Commercial weights remain creative 15, economics 30, competition 10 and supplier/execution 25, totalling 80 with no redistribution or normalization to /100. Keep the qualitative demand case separate. Preserve historical scores/denominators; formatting does not recalculate them. Detailed stages, Notes and both exports remain intact.

The pasted notes are design input, not verified product research. No example certification, price, review count, supplier relationship or screenshot is evidence for a new product.
