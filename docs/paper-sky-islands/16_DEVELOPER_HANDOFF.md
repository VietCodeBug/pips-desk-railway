# Developer Handoff & Design Freeze Candidate — v0.7

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

Date: 2026-12-02 | English | Design handoff candidate, not release authorization
Owner approved continuing V0.6. The requested major design groups now have authored specifications. Full runtime testing, P0 visual approval, final balance and implementation remain open. This branch contains V0.8 design authority; prior art is archived. Do not merge into main or begin bulk art production without owner's separate authorization.

## Read in this order
1. 00_CONTENT_INDEX.md for canonical document precedence; 01_CORE_GAMEPLAY.md for basic simulation contracts and first prototype.
2. 02_WORLD_AND_STORY.md, 07A_QUEST_CATALOG.md, 05A_ECONOMY_MATRIX.md for expanded progression; 05B_ECONOMY_BALANCE_REVIEW.md for explicit clarifications and numerical ledger limitations. V0.7 does not replace approved prices.
3. 03_BUILDING_CATALOG.md, 04_ITEM_CATALOG.md, 05_PRODUCTION_RECIPES.md, 10_CREATURE_AND_AIRSHIP_CATALOG.md for entity data.
4. 07_EVENT_CATALOG.md, 08_QUEST_DIALOGUE.md, 08A_RESIDENT_CONVERSATIONS.md, 08B_ACHIEVEMENT_CATALOG.md, 12_UI_ENGLISH_COPY.md, and 10A–10D for optional content and localization.
5. 09_ART_BIBLE.md, 09A_ASSET_TECHNICAL_SPEC.md, 09B_STYLE_PROOF_BRIEF.md, 10E_MASTER_ASSET_MANIFEST.md and 11_ANIMATION_SPEC.md for art pipeline.
6. 15_MASTER_QA_TEST_PLAN.md for acceptance cases and milestone gates. 150 cases specified, zero actual game executions.

## Work packages (design-level order, no code assignment executed)
| Gate | Work | Required evidence before expansion |
|---|---|---|
| M0 / ART-P0 | Review the design ledger and P0 visual proof for W01; resolve open questions below | Approved composition at 140/220/320 logical heights, actual art source/rights, engineer-reviewed data schema and material ledger |
| M1 | 3-island vertical slice, tutorial, local inventory, producers, routes, save/offline, basic desktop band | Actual user can complete first route and restore W01; W03 provision delivery; applicable QA pass, no negative stock or duplicated grants |
| M2 | Complete W04 C02 gate, expanded economy through C07, fleet, passenger jobs and reusable content data | Actual deterministic campaign through C07; concurrency, pilot, dock and material recovery checks |
| M3 | C08–C12, events, collectibles, endgame, achievements and remaining content | Full campaign and optional content tested, finale preserves save, no random critical gate |
| M4 | Commercial art/UI polish, accessibility, performance, localization, release packaging | All 150 QA accounted for, no unresolved P0, P1 triage, licensing evidence, store requirements verified by release engineering |

M1 three-island slice ends before W04 Windmill Beacon in expanded campaign; it may use old prototype beacon as a noncanonical demonstration, but expanded save migration must not charge both gates. Use only approved asset IDs and stable localization keys. No need for full 684 catalog families or 75 achievement icon references in first prototype. Keep art approval independent from gameplay prototype; temporary original/licensed placeholders permitted only when clearly labeled and not represented as final assets.

## Open decisions / blockers
- Approve real P0 visual composition before asset production; palette, scale, pivots are specifications, not measured exports.
- Actual Godot/other-engine implementation, desktop integration and performance budgets are not inspected/validated by this design task. Developer selects engine integration and estimates staffing; no claim existing repo is production-ready.
- Ledger completed 12 modeled chapter material milestones in 44h39m03s sequential simulated time, not a full quest evaluator or runtime. Transport 69.8% of serial time; actual parallel network and human attention must be measured before tuning. 20–35h campaign target remains hypothesis. Trial batch logistics/parallel routes before changing costs/speeds. Goal reserve optional proposal, not approved required feature.
- Review all optional quest/event prerequisites, asset/reward links, 75 achievement conditions and full runtime localization. Static checks cover counts and selected references, not every semantic dependency. 
- Shop prices, exact economic timings, event pacing and asset specs can change after playtest; version change and owner review required. No actual commercial demand validation, package certification, or store approval.
- Resolve any conflict by using expanded catalog for expanded campaign, baseline only for initial slice, and V0.7 explicit clarifications where applicable. Log any further decision in review, do not silently edit design during implementation.
 
## Handoff status
Design documents available for developer review. Active pixel art production assets: zero; Paper-cut V2 retired. Actual master QA cases executed against game: zero. Main branch unchanged by this task. Design freeze candidate only; release gate not passed.
