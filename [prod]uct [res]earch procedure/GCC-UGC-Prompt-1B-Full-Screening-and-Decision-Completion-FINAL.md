# Prompt 1B: GCC Product Full Screening and Decision Completion

**Version:** 1.1
**Revises:** Existing FINAL version

## Purpose

Use this prompt after Prompt 1A has prepared the Stage 0.3-selected
candidates for the current handoff (up to five candidates).

Prompt 1B performs the original master-prompt screening workflow for all
candidates in the current handoff, up to five. It uses the handoff from
Prompt 1A instead of asking the user for a new candidate list.

The individual-product prompt remains separate and untouched. Prompt 1B
produces the compact Prompt 1 screening table and decision summary. A
product classified YES can later enter the individual-product
deep-research prompt.

## GCC Market Scope and Research Rules

This research is specifically focused on the six GCC markets:

1.  United Arab Emirates (UAE)
2.  Saudi Arabia (KSA)
3.  Kuwait
4.  Qatar
5.  Bahrain
6.  Oman

All product research, market validation, demand assessment, competitor
analysis, pricing research, customer feedback analysis, and commercial
evaluation must be conducted with these GCC markets as the target
market.

- Prioritize GCC-specific marketplaces, retailers, suppliers, customers,
  search trends, and social-commerce evidence.

- Record the country, platform, currency, source URL, and research date
  for relevant findings.

- Do not treat non-GCC marketplace listings, ratings, reviews, sales
  figures, or popularity as proof of GCC demand or GCC customer
  satisfaction.

- International sources may be used for supporting technical
  specifications, manufacturer information, product documentation, and
  global supplier discovery, but clearly distinguish them from GCC
  market evidence.

- Suppliers may be located outside the GCC, provided their ability to
  supply the target GCC market is properly evaluated.

- Assess GCC-specific shipping, landed costs, delivery feasibility,
  returns, warranty, product compliance, and applicable country
  requirements.

- Never assume that evidence from one GCC country automatically applies
  to all six countries.

- If GCC-specific evidence is unavailable, explicitly record the gap
  rather than substituting unrelated international evidence.

## Required input from Prompt 1A

Use the complete output from the following prompt, either as actual records in a readable research-state file or as supplied portable handoff exports. Do not require another pasted copy when those records are already available in the state:

`GCC-UGC-Prompt-1A-Candidate-Verification-and-Screening-Preparation-FINAL.md`

The handoff must contain:

- Stage 0.3 candidate intake log.
- Evidence verification and gap log.
- Current-group candidate handoff table (up to five candidates).
- Compact preparation brief for each candidate.
- Original Stage 0.2 and Stage 0.3 decision records.
- Direct source links and verification status.
- Risks and unresolved questions.
- Handoff checkpoint.

Treat all GCC Candidate IDs, optional legacy Discovery IDs and Product IDs received in
the current handoff as fixed. Do not restart discovery, replace
candidates, change the product identity, or assign duplicate IDs.

If a handoff field is missing, record the gap first and research it
where possible. Never invent product names, URLs, prices, metrics, dates
or specifications.

## Execution control

Preserve Original Product URL unchanged alongside the current Direct Product URL. Carry the Candidate ID and any supplied legacy ID into the decision record and Prompt 2 handoff. Record Link Checked At, recovery reason and supporting source if the current URL changes. A missing optional legacy Discovery ID is not a blocker. Reuse dated verification when identity and page content are still supported; reopen sources for time-sensitive claims, access problems, conflicts or material gaps, rather than repeating a full search without reason.

- Execute only the full screening of the candidates in the current
  handoff in this prompt.
- Reuse verified handoff sources and do not repeat the same research
  unnecessarily.
- Preserve all Product IDs, source links, decisions, and unresolved
  questions.
- Complete a minimum evidence pass for all candidates received before
  deepening any one product. Do not let one difficult candidate consume
  the whole response.
- For each product, stop once the evidence is sufficient for a
  defensible decision. Research beyond the minimum only to resolve a
  conflict or a decision-changing gap.
- If the response is approaching its limit, stop after the last
  completed Product ID and provide a compact checkpoint listing
  completed IDs, remaining IDs, and the next action. Resume from that
  checkpoint without restarting completed products.

## Staged execution

Keep the current 1A handoff fixed at up to five candidates. Run only one step per response, with at most two candidates receiving research in that response. The following steps control when the later research tasks and required outputs execute; screening standards and decision gates stay the same.

| Step | Work | Output due now |
|---|---|---|
| 1B-M - Market evidence | Apply the identity/link gate and research tasks A/B: product fit, relevant GCC market/buyer evidence, competing offers and complaints. | Compact new or changed market findings, source references and limitations; final decisions PENDING |
| 1B-F - Feasibility evidence | Research tasks C-F: supplier lead/match, inspected UGC, preliminary economics and initial risks. Reuse the prepared and market evidence. | Compact new or changed feasibility findings, supported calculations and open questions; final decisions PENDING |
| 1B-D - Decisions and table | Apply the existing YES/MAYBE/NO/UNPROCESSED rules to all candidates in the current handoff. | Existing 11-column table, decision summary and Prompt 2 handoff references |

Repeat 1B-M on CONTINUE for the next up to two IDs until that step is accounted for across the handoff. Then repeat 1B-F the same way before scheduling 1B-D. Do not deepen one product while others have no initial pass for the active step. If an identity or critical blocker makes further checks unnecessary, record the skipped work and reason; keep that product in the final table under the existing decision rules.

Research responses publish factual deltas and new source records, not mini-reports or draft final tables. Reuse actual 1A/upstream evidence and source IDs. Record new sources with URL, country/model scope, dates, captured claim and verification limits. Preserve all original/current URLs and ID mappings. Keep the existing 2,400-word target for the group's presented findings across the steps, excluding URLs; it is not a fresh report allowance at every pause. Final Notes retain their existing 80-120-word guidance. Do not repeat research narratives underneath the final table.

1B-D evaluates and assembles existing evidence; do not start fresh browsing there. If a named, publicly recoverable gap could change a decision, pause and schedule a focused return to 1B-M or 1B-F for at most two affected IDs, then return to 1B-D. Allow one focused recovery attempt per gap before applying the original MAYBE/UNPROCESSED or other supported decision. Disclose inaccessible/private dependencies rather than looping or inventing facts. Update only affected findings when the recovered evidence changes an assumption.

End every response with one checkpoint containing fixed Candidate/Product ID mappings, active step, completed/remaining IDs for that step, actual source-record references, decision status and exact next step/IDs. Before 1B-D, mark final decisions PENDING. Extend the existing decision summary checkpoint at 1B-D rather than duplicating it. An interrupted step resumes first; unavailable prior records must be requested instead of reconstructed from IDs.

Start a new run at 1B-M only and wait for CONTINUE after each response. Stop after 1B-D for the supplied handoff. The connected controller may prepare another group through 1A; it never starts individual Prompt 2 or 2A automatically. When resuming, execute the actual outstanding step rather than restarting market research.

### Durable research state

State protocol: research-state-1. At intake create or reuse one downloadable research-state-[RUN_ID]-vNNN.xlsx with Products, Sources and Progress sheets. If workbook tools are unavailable but file tools work, use one versioned JSON file with those same collections. Inspect relevant records with tools rather than pasting the entire file into chat.

- Products: preserve the input registry and supplied upstream handoff records, Candidate/Product ID mappings, exact identity and original/current URLs. Store actual stage findings, comparisons, review observations, calculations/assumptions, risk checks, decisions, Notes and exports as they are produced. Use unique record IDs and stage/revision labels; retain superseded values and reasons. An ID/status list alone is not a research record.
- Sources: preserve full URLs or document references, captured claims/values, dates/periods, country/model scope, evidence labels, purchase/independence basis where relevant and access limits. Keep original source IDs plus unique source-record IDs scoped to the product/capture revision so reused labels cannot collide. Reference the applicable record/revision; do not save only source IDs.
- Progress: preserve run ID, schema/revision, active workflow and product scope, fixed group, completed/remaining units and IDs, next step/IDs, recovery return step, unresolved/stale dependencies and record counts. Keep other products and earlier workflow records when the active scope narrows.

Before each unit, reopen the latest file and validate run, revision and active scope. If an existing file is missing or unreadable, request that version or the actual unit exports before dependent work. Never rebuild missing earlier findings from memory. After the unit, use file tools to preserve previous records mechanically and append only new findings or explicit dated corrections. A retried unit must not duplicate completed records. New evidence can change an assessment; preserve its reason and mark affected older calculations/decisions STALE until reassessed.

Save a new version without overwriting the last good file, then reopen it. Verify prior record IDs/values and history are retained, record IDs are unique, source references resolve or are explicitly missing, counts reconcile and the next unit matches actual progress. Recorded UNKNOWN/NOT CAPTURED values are valid limitations, not failed storage or zero values. Publish a real download link and the version, counts, validation status and next step in the existing checkpoint. Do not claim SAVED from an intended write or an unchecked filename. On write/validation failure, keep the last good version, return the unit as a portable export and mark it uncommitted. Before dependent work, merge/check that export or explicitly continue from complete text exports; never silently use the older file as if the update succeeded.

Before scoring, final decisions, consolidation or exports, reopen the latest state and read the required product/source records. Check the expected unique IDs against the active scope; multiple historical rows are not extra products. List missing/conflicting records explicitly and pause dependent conclusions instead of inventing them. Stored evidence retains its original date and verification limits; storage does not prove source accuracy.

If file creation is unavailable, label TEXT EXPORT ONLY and make the unit's factual output a self-contained portable export: run/revision and unit IDs, exact identities/URLs, actual findings, complete referenced source records, changes and next action. Reuse the normal output blocks; do not add another dossier. Repeated URLs are allowed here when necessary for portability. The user must retain/re-supply these exports for later units or final consolidation; do not promise hidden file persistence. If an export cannot fit the response budget, return labelled parts with remaining record IDs and pause until the export is complete.

The outer connected or Prompt 2 controller is the sole state writer. An invoked methodology/module returns records and changes to it without creating competing versions. When this prompt runs standalone, it owns the state update. State files supplement the existing deliverables and require no extra methodology attachment.

## Fixed response and output control

- Maximum target 2,400 words of explanatory text across the group's step outputs, including table cells but excluding URL strings. Keep the required evidence concise; do not pad to the target or recreate the report at every pause.
- At 1B-D, produce only the cumulative 11-column table and decision summary with handoff/checkpoint references. Earlier M/F responses publish only compact evidence deltas, new source records and their checkpoint. Do not create a separate mini-report for any product.
- Keep each product’s Notes cell concise, normally no more than 80-120
  words.
- Use the strongest relevant evidence rather than repeating every source
  discovered.
- Do not add unsolicited sections, introductions, conclusions, repeated
  URLs, creative scripts, full supplier audits, or Prompt 2
  calculations.
- If the full screen cannot fit, complete the current product, save the
  checkpoint, and state exactly what remains. Never invent evidence or
  silently omit a product.

## Research market

Focus on all six GCC countries:

1.  Saudi Arabia (KSA)
2.  United Arab Emirates (UAE)
3.  Kuwait
4.  Qatar
5.  Bahrain
6.  Oman

Prioritize KSA and UAE for the first screening pass, then use other GCC
evidence where available. Do not force a separate full-country
investigation when no relevant evidence is accessible. Demand in one GCC
country is not proof of demand in all GCC countries.

Check relevant local currency, price expectations, climate, lifestyle,
seasonality, Arabic and English search language, delivery expectations,
returns, COD, payment methods, BNPL, VAT, customs, product restrictions,
and local fulfilment.

## Direct product identity and link eligibility gate

Before conducting the commercial screening for each candidate:

1.  Open the candidate’s Direct Product URL from Prompt 1A.
2.  Confirm that the page loads and identifies the actual product and
    meaningful model/variant being screened.
3.  Accept only an individual marketplace/retailer listing, official
    manufacturer product page, DTC product page, or product-specific
    crowdfunding page that identifies the actual product.
4.  Do not treat a category page, search-result page, collection page,
    generic homepage, social post, advertisement, or generic campaign
    page as the candidate’s product page.
5.  If the supplied page is not product-specific or is inaccessible,
    search for another accessible direct page for the **same product**.
6.  Do not substitute a different comparable product. If the candidate
    is explicitly a comparable product, its own page must identify that
    comparable and Prompt 1A must have labelled it `COMPARABLE PRODUCT`.
7.  If no direct page establishes the product identity after a
    reasonable search, classify the candidate
    `NO — PRODUCT IDENTITY NOT    VERIFIED` and explain that the
    direct-product-page eligibility gate failed. If a temporary
    technical/source dependency prevents checking an otherwise
    product-specific URL, use `UNPROCESSED` and do not advance it to
    Prompt 2 until resolved.

Use Product Match Type values `EXACT PRODUCT`, `COMPARABLE PRODUCT`, or
`VARIANT / MODEL`. Keep the direct URL, match type and link status
visible in Notes. Never present comparable-product evidence as
exact-product evidence.

This gate does not authorize candidate replacement. Preserve the
original Candidate ID, supplied optional legacy Discovery ID and Product ID. If a more
interesting competitor is noticed, it may be recorded as a potential
competitor observation only; it does not become the candidate being
screened.

## Screening standard

Screen all candidates in the current handoff, up to five using the same
requirements. Keep every important statement labelled as:

- **Verified:** directly supported by a current source.
- **Estimate:** calculated from stated assumptions.
- **Inference:** a reasoned interpretation of evidence.
- **Unknown:** not yet verified.

Do not perform Prompt 2’s detailed supplier validation, sample testing,
final profitability approval, or full deep-research dossier here. Those
remain in `individual-prod-two-col-markdown-table-after-research.md`
after a product receives YES or is explicitly promoted.

## Research tasks for each selected product

### A. Problem and product fit

Investigate:

- Customer problem, desire, inconvenience, or purchase occasion.
- Whether the benefit is understandable in one sentence.
- Whether a creator can demonstrate the product in a short video.
- Whether the product fits the target GCC customer and channel.

### B. GCC market evidence

Check relevant marketplaces, retailers, search signals, and social
platforms. Prefer direct KSA and UAE evidence when available.

Capture:

- Direct comparable listing URLs.
- Current visible price and original currency.
- Ratings, review counts, sales indicators, or rankings when disclosed.
- Delivery and return signals.
- Demand evidence across more than one independent source.
- Recurring complaints or obvious market weaknesses.
- Exact-product, category-level, and general-trend evidence separately.

Marketplace badges are directional unless the platform discloses the
measurement period. Do not convert review counts into invented sales
counts.

For USD spreadsheet fields, convert supplier costs and competitor prices
using a reliable exchange-rate source. Record original currency,
original amount, exchange-rate source, conversion date, and USD
equivalent in Notes. Never invent or silently estimate an exchange rate.

### C. Initial supplier and sourcing signal

Find at least one supplier lead when possible. Record:

- Direct supplier URL.
- Supplier name.
- Visible unit price and MOQ.
- Product specification and apparent match level.
- Sample availability when visible.
- Shipping or fulfilment signal.
- Compliance or safety concern.

Label the supplier **exact match**, **comparable**, **discovery lead**,
or **not found**. A category or search page is a discovery lead, not a
verified supplier.

Within this existing sourcing pass, distinguish retailer, distributor, wholesaler, trading company and manufacturer; record resale eligibility, stock/sample route and visible MOQ against any supplied opening quantity/cash limit. A retail page or business account is not proof of wholesale terms. A dated refusal or unaffordable firm MOQ closes that route, not the category's demand case. Missing quotes/limits remain inquiry dependencies; do not add contact, query quotas or a new approval gate.

### D. UGC and creative signal

Check TikTok, Instagram Reels, Snapchat Spotlight, YouTube Shorts,
TikTok Creative Center, and relevant creator sources where available.

Separate:

1.  Exact product or exact SKU evidence.
2.  Same product type with a similar benefit.
3.  Category-level content.
4.  General trend evidence.

Record direct URLs, views, likes, comments, shares, creator market,
hook, demonstration, and date checked when available. Calculate
engagement only when all required numbers exist:

`(likes + comments + shares) / views * 100`

Do not classify a product as YES because of one viral video.

### E. Preliminary economics

Use visible information to estimate commercial plausibility:

``` text
Preliminary product spread = competitor selling price - visible supplier product cost
```

Label this as a preliminary spread, not profit. Note unknown shipping,
duties, taxes, fees, fulfilment, returns, packaging, and advertising
costs. Do not reject a product only because Prompt 1 lacks costs that
Prompt 2 can verify, unless visible evidence already shows clearly
impossible economics.

### F. Initial safety and risk check

Flag products that appear counterfeit, unsafe, heavily regulated,
medically claimed, restricted, fragile, difficult to fulfil, or
unsuitable for a clear UGC demonstration.

Do not make legal or compliance claims without a source. Mark
documentation issues **PENDING VERIFICATION**.

## Direct-link and UGC verification gate

Before including evidence in the final table:

1.  Open the actual destination.
2.  Confirm that it loads.
3.  Confirm that it matches the product and claim.
4.  Record country, platform, publication date when available, and date
    checked.
5.  Mark inaccessible or mismatched links `NOT VERIFIED`.

Never use a homepage, category page, search-result page, generic
bestseller page, or official product page as a substitute for the exact
product, supplier, or creator content being discussed.

For each shortlisted product, find at least two relevant positive
creator demonstrations when available. If this cannot be verified,
record the gap and do not award YES solely because marketplace demand is
strong.

Classify UGC as exact product, similar product, category-level, general
trend, negative experience, or safety complaint. Mark content older than
12 months `HISTORICAL`. Do not use safety complaints, product failures,
injuries, fires, or negative experiences as positive UGC evidence.

If a metric is unavailable, state `NOT CAPTURED`. If a URL is
inaccessible, state `NOT VERIFIED`. Never invent URLs, views, dates,
creators, engagement, sales, or specifications.

## Evidence rules

Prefer evidence in this order:

1.  Official manufacturer, regulator, marketplace, or platform source.
2.  Direct product listing with visible product information.
3.  Direct supplier listing.
4.  Direct creator post or official creative library entry.
5.  Search snippets or secondary pages as discovery leads only.

For each important finding, record source URL, source type, country,
date checked, exact-product or category relevance, and what the source
proves.

## Screening decisions

### YES: advance to Prompt 2

Classify YES when the product has:

- A clear customer problem or desire.
- At least two independent GCC demand signals when available, preferably
  from different source types. If only one weak or indirect signal is
  available, keep the product MAYBE unless the exception is explained.
- At least two relevant positive creator demonstrations when available,
  or a documented reason to keep it MAYBE instead.
- At least one directly accessible supplier lead with match status
  recorded.
- No visible critical safety or compliance blocker.
- Preliminary economics that are not obviously impossible.
- Enough evidence to justify individual deep research.

Write the exact reason for YES and the main question Prompt 2 must
verify.

### MAYBE: keep in the review queue

Classify MAYBE when the product has a promising signal but important
evidence is missing, conflicting, indirect, seasonal, or too weak for
YES.

Write what looks promising, what is missing, the specific check that
could change the decision, and whether it should later be promoted to
Prompt 2.

### NO: do not advance

Classify NO when evidence shows:

- No recognizable customer need or usable positioning.
- Weak or contradictory market evidence with no credible angle.
- No feasible supplier or impossible fulfilment signal.
- Clearly negative preliminary economics.
- Unsafe, counterfeit, restricted, or unsolvable compliance risk.
- No practical UGC demonstration.
- Severe saturation with no credible differentiation.

Write the evidence-based rejection reason. When a NO depends on
economics or another measurable threshold, include the relevant number,
comparison, or calculation. Do not use NO for missing evidence; use
MAYBE or UNPROCESSED.

### UNPROCESSED

Use UNPROCESSED only when a source, tool, or research dependency
prevents completion. Record attempted sources, exact missing work, and
the next recovery action.

## Required output

Outputs A/B and the Prompt 2 handoff are due only at 1B-D. Earlier M/F records provide their evidence and keep final decisions PENDING. Publish the table once for the current handoff; later corrections append changed rows with the reason rather than restarting all research.

Keep the output in the original master-prompt style. Do not produce five
full dossiers, five vertical tables, or repeated creative strategies.

### Output A: cumulative 11-column table

After screening all candidates received in the current Prompt 1A handoff
(maximum five), produce one horizontal table.

Create exactly one row for each candidate actually received. Do not
require exactly five candidates, prepopulate missing Product IDs, or
invent additional rows.

| Product Name                      | Category | Competitor/Product Link | Supplier Link | Product Cost (USD) | Competitor Selling Price (USD) | UGC Video/Post Link | UGC Views / Engagement | Trend / Demand | Research Decision              | Notes |
|-----------------------------------|----------|-------------------------|---------------|-------------------:|-------------------------------:|---------------------|------------------------|----------------|--------------------------------|-------|
| \[Product ID\] - \[Product name\] |          |                         |               |                    |                                |                     |                        |                | YES / MAYBE / NO / UNPROCESSED |       |

Use exactly these 11 columns. Preserve the original Product IDs and
direct URLs. Use `NOT VERIFIED`, `DISCOVERY LEAD`, `NOT CAPTURED`,
`HISTORICAL`, `Pending verification`, or `UNPROCESSED: reason` where
necessary.

Keep the Product Cost (USD) header unchanged and use labelled values inside its cell: `Retail: [original/same-product page price/status]; Supplier: [exact purchase price/status; separate comparable OEM offer if captured]; Landed: [supported total, labelled estimate or UNKNOWN]`. Keep source IDs, dates, unit/pack/MOQ, currency/conversion and included/excluded costs in the existing records/Notes. A missing wholesale quote must not erase a captured retail price. Advertised or inaccessible offers retain their original evidence limits. Do not silently use retail, comparable OEM prices or affordability ceilings as the selected procurement input; the preliminary spread still needs an identified supplier offer and matching basis. Mark each unavailable component separately; add no columns or new export-time research.

Keep Notes concise using the following labels. Use one short sentence
per label and omit a label only when it is genuinely not applicable:

`**PRODUCT IDENTITY:**` Candidate ID, optional legacy ID, model/variant, Match Type and Link Verification Status/date. In Competitor/Product Link, label the immutable Original Product URL and current Direct Product URL separately from competitor URLs. When URLs are identical, write the URL once as Original = Current; never replace the original during recovery.

`**PROBLEM:**` customer problem and buyer.

`**MARKET:**` countries, price, reviews, sales indicators, and date.

`**SUPPLIER LEAD:**` supplier, MOQ, price, match level, and missing
details.

`**UGC:**` evidence type, direct links, freshness, hooks, and captured
metrics.

`**ECONOMICS:**` preliminary spread and unknown costs.

`**RISKS:**` safety, compliance, fulfilment, competition, or quality
concerns.

`**POTENTIAL COMPETITOR:**` only when an unusually interesting
alternative surfaced during the normal screening; record its name,
direct product URL and concise reason it may merit separate quick
validation. Do not replace the candidate, assign the alternative a
Product ID, or run Prompt 2A automatically.

`**NEXT CHECK:**` the exact Prompt 2 question for YES or MAYBE products.

### Output B: decision summary

After the table, provide:

- Total products received from Prompt 1A.
- Total processed.
- Total YES.
- Total MAYBE.
- Total NO.
- Total UNPROCESSED, with reasons.
- Product IDs classified YES, MAYBE, and NO.
- Main evidence pattern behind the decisions.
- Prompt 2 handoff list for every YES product.

The candidates were selected by Stage 0.3 and prepared by Prompt 1A.
Evaluate each candidate independently. Do not cap the YES list or force
category diversity.

## Prompt 2 handoff

For every YES product, preserve:

- Product ID.
- Candidate’s verified Direct Product URL, Product Match Type and Link
  Verification Status.
- Candidate ID, Original Product URL, optional legacy Discovery ID and dated URL-recovery history.
- The completed 11-column row.
- Original product, competitor, supplier, and UGC links.
- The unresolved verification question.

These are the inputs for
`[light]individual-prod-two-col-markdown-table-after-research-FINAL.md`.

A Prompt 1B YES means the product deserves individual deep research. It
is not permission to purchase.

## Teaching mode

Keep explanation concise. Briefly state what was checked, why the
evidence matters, what remains unknown, and why each product received
its decision. Do not duplicate the entire research record below the
table.

## Start instruction

Read the Prompt 1A handoff and confirm all fixed Candidate/Product IDs received, up to five. For a new run, begin 1B-M for the first up to two IDs only. Apply the direct-product identity/link gate, publish actual findings and the checkpoint, then wait for CONTINUE. Complete M units, then F units, before 1B-D publishes one 11-column row per received candidate and the decision summary. Follow the actual outstanding step/IDs when resuming. Do not require exactly five, invent candidates, restart discovery or request a replacement candidate list.
