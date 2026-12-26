# Product Research Prompt Input Guide

## Choose Your Entry Route

- To discover new products from customer problems, use [Organic-First Product Discovery](<./[prod]uct [res]earch procedure/GCC-Organic-First-Product-Discovery.md>) on its own. Attach that file and any budget, preferences or exclusion history; no supplied product list is required. It runs DISCOVER (up to five leads) > CHECK (up to two per reply) > REPORT (one strongest prospect), pausing for CONTINUE. Later supplier replies use REASSESS [opportunity ID].
- To evaluate a list you already have, use the [15-product Quick Inquiry Screen](<./[prod]uct [res]earch procedure/GCC-15-Product-Quick-Inquiry-Screen.md>) instead. Do not automatically run both entry routes.
- For raw discovery specifically within Abu Dhabi Store's existing categories, use [Store-scoped Stage 0.1](<./[prod]uct [res]earch procedure/ADS-Stage-0.1-Store-Scoped-Product-Discovery.md>) instead of broad Stage 0.1. Attach this standalone file and any existing store-pool log/catalog export; no initial product list or original Stage 0.1 attachment is required. It searches external GCC sources within the declared scope, up to 15 new candidates per execution and 100 cumulative. Pass its eleven-column log, channel ledger and checkpoint into the normal 0.2/0.3 route, preserving ADS100 IDs and catalog-check limitations. Do not run both discovery versions automatically.

The organic route's Level 1 means inquiry-qualified; Level 2 means supplier-supported commercial terms justify priority for deep research, not proven profit or sample approval. After user selection, pass the actual product URL, evidence and supplier replies/gaps into Individual Prompt 2. Level 1 can enter earlier through explicit user approval; no prior 1B YES is invented. The broader discovery pipeline below remains another available route.

## Quick Workflow

```text
Stage 0.1 (separate discovery run)
 > Connected 0.2: quality evidence > scores/routing
 > Connected 0.3: market > feasibility > decisions/handoff
 > Connected 1A: preparation
 > Connected 1B: market > feasibility > 11-column decisions
 > Individual Prompt 2 > Stage 3 > Pilot Test > Results Review
```

Pause after every step or research unit above. 0.2, 0.3 and 1B research at most two products per response, repeating the current evidence step until their fixed group of up to five is covered. Their decision step then handles the group. 1A preparation remains up to five per response.

## Connected Entry Prompts

For a quick check of your own 15 products, use the self-contained [15-product light inquiry screen](<./[prod]uct [res]earch procedure/GCC-15-Product-Quick-Inquiry-Screen.md>): attach that one file plus your list, then reply CONTINUE for batches of three. It checks ten dependency areas to decide INQUIRE / CLARIFY / SKIP, not SAMPLE. Choose it instead of the longer 15-product staged screen when a supplier-inquiry shortlist is the goal; do not run both automatically. Its next action can be a user-authorized quotation request before any sample approval.

### Practical sourcing-first route

`Interesting product/problem > quick market check > supplier-role and MOQ pre-check > user-authorized targeted inquiry > select a viable candidate for Individual Prompt 2 > Stage 3 sample validation > controlled pilot`

Use the light screen for the first checks, not as another mandatory stage after every existing route. Provide your affordable opening quantity and total cash limit when known. Prefer suitable existing-stock/standard-product supply before customization. Check whether the actual seller supplies resellers, whether the MOQ fits and what delivery would add; a retailer/business account is not automatically a wholesale route. Record refusals against the specific supplier/offer, not as weak market demand. Unknown limits or quotes remain questions; direct user-selected Prompt 2 entry still works, and no agent may contact suppliers or spend without authorization. Information requests are not sample approval.

Keep all original sheet headers. Inside Product Cost (USD), use `Retail: ...; Supplier: ...; Landed: ...`. Retail is the observed price at the original or verified same-product page; Supplier is our exact buying-price evidence, with comparable OEM offers separately labelled; Landed is a supported total, labelled estimate or UNKNOWN. Preserve sources, dates, quantity/currency and inclusion bases. A missing wholesale quote must not erase a captured retail price, and retail must not silently become the model's procurement input. Competitor Selling Price (USD) remains separately identified competing offers. Existing rows/history are not rewritten automatically.

| Use after | Open this entry prompt | Work per response |
|---|---|---|
| Stage 0.1 discovery | [Connected 0.2 to 0.3](<./[prod]uct [res]earch procedure/GCC-Connected-0.2-to-0.3.md>) | One evidence unit of up to 2, or one group decision step, per `CONTINUE` |
| Stage 0.3 selection | [Connected 1A to 1B](<./[prod]uct [res]earch procedure/GCC-Connected-1A-to-1B.md>) | Prepare up to 5; then one 1B evidence unit of up to 2, or one group decision step, per `CONTINUE` |

For a chat without workspace access, attach the two methodology files named in the entry prompt and provide its required candidate/source records. Paste its copyable prompt once, then reply `CONTINUE` for each next step or research unit. The next response resumes unfinished work first. A filename alone does not supply a file's contents.

| Method | Internal steps, with a pause after every response |
|---|---|
| 0.2 | `0.2-E` quality evidence, repeated for all group IDs > `0.2-D` scores and routing |
| 0.3 | `0.3-M` market evidence, repeated > `0.3-F` feasibility evidence, repeated > `0.3-D` scores and handoff |
| 1B | `1B-M` market evidence, repeated > `1B-F` feasibility evidence, repeated > `1B-D` final table and decisions |

For five products, an evidence step normally runs as 2 + 2 + 1 before moving on. Decision steps use the collected records; a named decision-changing gap schedules focused recovery. Evidence records alone do not advance a product or finalize its score.

Each group completes both stages before the next group starts. Groups can contain fewer than five; empty downstream groups are skipped. Preserve the actual product/source records with the checkpoint when changing chats. Cumulative rankings remain interim until the supplied pool is processed; a partial pool is not the whole project.

The original stage files remain the methodology and can still be run separately using the same internal pauses. Their research criteria, scores and final table formats are preserved. Optional 2A still checks one competitor alternative after it is noticed during individual Prompt 2 research.

## Optional Comparison After Prompt 2 Economics

After P2-5, attach or paste the [Sourcing Route and Channel Viability Check](<./[prod]uct [res]earch procedure/optional-tools/[Sourcing]-Route-and-Channel-Viability-Check.md>) and ask: `Run this optional comparison using our actual P2-4/P2-5 records. Keep the selected offer and channel unchanged; retain P2-6 as the next stage.` Supply the latest state or actual records if they are unavailable. It handles one product, up to four relevant route/channel combinations and at most 500 output words, without another full supplier search or three new scenarios per route. If you do not request it, ordinary CONTINUE proceeds directly to P2-6.

Wholesale versus retail describes purchasing; both can support branded resale. Noon versus your website describes selling. OEM/private label changes the intended offer and requires your approval and revalidation. The check may identify a conditional affordable buying price while an actual quote remains UNKNOWN; that ceiling is not a supplier offer or permission to order. Resolve named gaps through P2-6, then make the final decision at P2-7 under the existing gates.

P2-4 labels every supplier lead with Supplier Type, Authorization and Price Basis and publishes a seven-row route ledger: R1 brand-direct, R2 authorized distributor, R3 independent branded wholesaler, R4 generic wholesaler/importer, R5 factory catalogue product, R6 customized manufacturing and R7 retail/corporate bulk. Every route has an applicability reason and coverage status; relevant routes receive an actual check or targeted attempt, not an assumed CHECKED label. Reuse existing evidence, then at most one targeted query per applicable uncovered route, maximum seven for the initial coverage pass across continuations. Unattempted applicable routes keep P2-4 unfinished unless you explicitly choose to proceed/park; private quotations can remain pending. All seven are accounted for, but irrelevant or unapproved sourcing branches are not forced. The later optional check reuses these records. Keep it separate: supplier discovery belongs in P2-4, while route/channel calculations use P2-5 findings. No extra column is added to the final 11-column sheet.

## Keeping Research Between Steps

The 15-product staged prompt, both connected workflows, standalone 0.2/0.3/1B and individual Prompt 2 include the same saved-state rules. These rules are inside the prompts; there is no additional methodology file to attach.

Organic-First Discovery uses a small versioned JSON record with Products, Sources and Progress, or complete portable unit exports when file tools are unavailable. Its checkpoints preserve all considered leads and full source records, not just the final prospect. Reattach the latest record when resuming or moving chats; the new prompt is self-contained and needs no extra methodology attachment.

When file tools are available, the agent creates a versioned `research-state-[RUN_ID]-vNNN.xlsx` with three sheets:

- `Products`: actual findings, identities/URLs, comparisons, calculations, decisions and their revision history.
- `Sources`: complete source URLs/documents, captured claims, dates, country/model scope and verification limits.
- `Progress`: the input registry/scope, current unit, completed/remaining IDs and exact next step.

A versioned JSON file with the same collections is the fallback when file tools work but workbook tools do not.

```text
Open latest state > Run one unit > Save new version > Reopen and check > PAUSE
```

Download each checkpoint version when offered. Continue in the same chat normally; reattach the latest version if the agent cannot reopen it. Before a final decision, consolidation or export, the agent must read the saved records again. In a new chat, provide the usual prompt/module files plus the latest research-state file. The state file is research output, not another prompt. Keep earlier checkpoint versions as backups.

For example: `Use the attached research-state file. Reopen and validate it, then resume only its recorded next unit. Preserve prior products and sources.`

If file creation is unavailable, the agent must say `TEXT EXPORT ONLY` and return a self-contained unit export using its normal output blocks. Retain those blocks and provide the relevant product/source exports before later consolidation. IDs and an instruction to remember them are insufficient. A failed file write must not be described as saved; its pending update must be recovered before dependent work. Missing earlier records must be requested, never guessed.

Prompt 2's supporting modules return changes to the main controller, which is the sole file writer. The saved records preserve the detailed dossier, three economic scenarios, Notes and exports; compact checkpoint messages do not replace those findings. A storage check preserves recorded evidence and limitations, not a guarantee that every source claim is true.

Only Prompt 2's final presentation changes: P2-8 now delivers one validated, link-enabled HTML file with complete vertical B and horizontal C tables and identical Notes. Chat normally contains its link, decision, limits and the usual research-state checkpoint, not compulsory copies of both tables. Checkpoint files remain workbook-first with the existing JSON/text fallbacks and preservation checks unchanged; HTML does not replace them. An additional formatted spreadsheet or external working-sheet write is provided only on request. If no file tools exist, retain complete portable text exports under the existing fallback rules.

## Input Capacity

| Stage or Prompt | Input per Run | Main Purpose |
|---|---:|---|
| Organic-First Discovery | Preferences/history, not a required product list; up to 5 new leads, CHECK up to 2 per reply, final report for 1 | Discover through organic problems, GCC buying evidence and a practical supply route; later reassess supplier responses |
| Stage 0.1 - Raw Discovery | Up to 15 new products | Discover raw product opportunities; build toward a cumulative list of 100 |
| Stage 0.1 - Abu Dhabi Store-scoped alternative | No required product list; up to 15 new products per execution, 100 cumulative | Use the shop's category brief to discover external GCC opportunities; replaces broad 0.1, not later stages |
| Stage 0.2 - Quality Filtering | Up to 5 in the group; research up to 2 per response | Collect quality evidence, then score and route the group |
| Stage 0.3 - Commercial Pre-Screening | Up to 5 in the group; research up to 2 per response | Market evidence, feasibility evidence, then group scoring and selection |
| Prompt 1A - Candidate Verification | Up to 5 products | Verify and prepare the strongest candidates for full screening |
| Prompt 1B - Full Screening | Up to 5 prepared products; research up to 2 per response | Market evidence, feasibility evidence, then the group's final 11-column table |
| Light Supplier-Inquiry Screen | Normally 15 supplied products; up to 3 per response | Ten light dependency checks; prepare supplier inquiries without purchase/sample approval |
| Prompt 2 - Individual Commercial Validation | 1 product | Perform detailed commercial, supplier, demand, UGC, and unit-economics validation |
| Optional Route and Channel Viability Check | 1 product after P2-5; up to 4 relevant combinations | Reuse supplier/economics findings; compare route feasibility and conditional buying ceilings before P2-6 |
| Optional Prompt 2A - Competitor Alternative | 1 alternative product | Compare a potentially stronger competitor or product variation |
| UGC and Demand Validation Tool | 1 product | Assess marketplace traction, creator content and named evidence gaps |
| Evidence Gap Closure Tool | 1 product | Research specific missing or unverified evidence |
| Product Decision Summary Tool | 1 product | Produce a short final decision summary |
| Standardized Notes Tool | 1 product | Convert research into consistent compact notes |
| Stage 3 - Supplier and Sample Validation | 1 product with current opportunity YES and sample readiness APPROVED | Verify the supplier, order and test a sample, and update economics; YES alone cannot enter |
| Pilot or Stage 4 Testing | 1 product or test | Run a controlled pilot and review real performance |

## Reading Prompt 2 Decisions

P2-7 now answers two separate questions. Opportunity **YES - PURSUE / MAYBE - CLARIFY / NO - DO NOT PURSUE** says whether the defined opportunity merits further effort. **Sample readiness: APPROVED / PENDING / BLOCKED / NOT ASSESSED** says whether the unchanged sample-entry checks pass. A supported YES with PENDING normally means obtain the named supplier terms or validate a cost first; it is not proven profitability, contact permission or purchase approval. Only YES plus APPROVED with gate evidence proceeds to Stage 3 validation. All payment, physical-test, pilot and shipment-release checks remain.

The final Research Decision cell contains both fields, for example `YES - PURSUE; Sample readiness: PENDING - wholesale quotation needed`. The same values appear in complete B/C tables and Notes; no new spreadsheet column is added. Unknown inputs do not become zero, unsupported discounts do not become quotes, and isolated ordinary negative reviews do not automatically mean NO. Legacy SAMPLE / RESEARCH MORE / HOLD / DROP records remain historical; request a targeted P2-7 reassessment before a new-format export or Stage 3 entry rather than converting them automatically or restarting research.

## Reading Demand Results

The 15-product route and Individual Prompt 2 now report observed traction ENCOURAGING / MIXED / WEAK / UNASSESSABLE, supporting facts and separate HIGH/MEDIUM/LOW evidence confidence, not a 0-100 Demand Index. ENCOURAGING with LOW confidence means a plausible research opportunity with limitations, not approved inventory. One credible buying/activity source can justify more research; a second source strengthens confidence but is not a fixed quota. Individual Prompt 2's other four commercial weights total 80; demand stays separate and old /100 scores are not converted. Keep the existing review, supplier, economics and sample-risk checks. Earlier discovery/1A/1B methods retain their own criteria. Historical state files are not rewritten by this change.

## Easy Way to Remember

`Discover up to 15 at a time > groups of up to 5 through connected checks > every advancing product validated individually > each approved sample tested individually`

## Important Rule

Prompt 1B handles every eligible prepared candidate in its current handoff, up to five across multiple responses. Five is a group size, not a cap on total advancing products or a requirement to research five in one response. After Prompt 1B, Prompt 2 and every later validation stage run separately for each advancing product. A screening YES advances research; it does not approve a sample or inventory purchase.
