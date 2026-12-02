# Paper Sky Islands — Expanded Content Pack v0.8

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

**Scope approved:** 20 islands, 48 goods, 80 building types, 16 vehicles, 12 chapters, 90 recipes, 100 events, 150 quests, 40 named residents, 40 creatures, 200 decorations, 60 skins, 80 collectible entries, 75 achievements. Owner approved expanded direction on 2026-12-02.
**Language:** English (US) for all player-facing strings and all art briefs.
**Branch policy:** research/paper-sky-islands only; design and approved art work only; no main merge. Content is authored design draft, not tested or implemented. This index defines precedence for the expanded content pack. Keep 01_CORE_GAMEPLAY.md as the initial vertical-slice design, not the canonical expanded chapter list.
| Document | Contents | Status |
|---|---|---|
| [18_REGION_EXPLORATION_REDESIGN.md](18_REGION_EXPLORATION_REDESIGN.md) | Active regions, click-to-move, events, minimap and fast travel | Owner direction; implementation pending |
| [01_CORE_GAMEPLAY.md](01_CORE_GAMEPLAY.md) | Original gameplay systems and first playable baseline | Baseline |
| [01A_CONTENT_EXPANSION_PROPOSAL.md](01A_CONTENT_EXPANSION_PROPOSAL.md) | Approved scope ladder and expansion targets | Scope approved |
| [02_WORLD_AND_STORY.md](02_WORLD_AND_STORY.md) | 12 chapters, opening, finale, 20 island briefs, canon dialogue, legacy island mapping | Authored |
| [03_BUILDING_CATALOG.md](03_BUILDING_CATALOG.md) | 80 functional building definitions with costs, gates, worker/slot rules and art briefs | Authored |
| [04_ITEM_CATALOG.md](04_ITEM_CATALOG.md) | 48 physical goods, Coins, 12 permanent key collectibles, source/use/visual brief | Authored |
| [05_PRODUCTION_RECIPES.md](05_PRODUCTION_RECIPES.md) | 90 recipes, 48 goods, inputs/outputs/time/rates | Authored |
| [05A_ECONOMY_MATRIX.md](05A_ECONOMY_MATRIX.md) | 20 island activation costs, 16 ship recipes, 24 contracts, population/slot expansion | Authored; static checks |
| [19_NPC_MAP_ACTIONS.md](19_NPC_MAP_ACTIONS.md) | Human map actions, sprite requirements and optional fishing eligibility | Proposed detailed rules |
| [06_CHARACTER_BIBLE.md](06_CHARACTER_BIBLE.md) | 40 named human NPCs, professions, costume/prop, personality, sample dialogue | Authored |
| [07_EVENT_CATALOG.md](07_EVENT_CATALOG.md) | 100 event templates with English card text, conditions, choices, outcomes, art cues | Authored |
| [07A_QUEST_CATALOG.md](07A_QUEST_CATALOG.md) | 150 quest records, exact objective/reward/gate, scene/asset cues | Authored |
| [10_CREATURE_AND_AIRSHIP_CATALOG.md](10_CREATURE_AND_AIRSHIP_CATALOG.md) | 40 wildlife types and 16 ship classes, appearance, animation and gameplay identity | Authored |
| [10A_DECORATION_CATALOG.md](10A_DECORATION_CATALOG.md) | 200 named decorations, ownership, placement, costs, English art briefs | Authored |
| [10B_AIRSHIP_SKIN_CATALOG.md](10B_AIRSHIP_SKIN_CATALOG.md) | 60 liveries across all 16 classes, acquisition and pattern briefs | Authored |
| [10C_COLLECTION_CATALOG.md](10C_COLLECTION_CATALOG.md) | 68 additional entries + 12 KEY, deterministic collection rules | Authored |
| [10D_REWARD_BINDINGS.md](10D_REWARD_BINDINGS.md) | 91 cosmetic source bindings, 12 key grants and 20 proposed acceptance cases | Authored; static checks |

| [09_ART_BIBLE.md](09_ART_BIBLE.md) | Pixel art, continuous region camera, tile scale and UX | Authored; visual review pending |
| [09A_ASSET_TECHNICAL_SPEC.md](09A_ASSET_TECHNICAL_SPEC.md) | Canvas, pivot, socket, naming, file format, licensing and 16 review checks | Authored |
| [09B_STYLE_PROOF_BRIEF.md](09B_STYLE_PROOF_BRIEF.md) | P0 continuous Cloudhaven exploration proof | Specified; not rendered |
| [10E_MASTER_ASSET_MANIFEST.md](10E_MASTER_ASSET_MANIFEST.md) | 684 unique catalog-linked asset families, shared kits and priorities | Authored; static count verified |
| [11_ANIMATION_SPEC.md](11_ANIMATION_SPEC.md) | Shared motion, effects, audio briefs and 20 job prop/gesture sets | Authored |

| [08_QUEST_DIALOGUE.md](08_QUEST_DIALOGUE.md) | 300 original English opening/completion lines for 150 quests | Authored; IDs checked |
| [08A_RESIDENT_CONVERSATIONS.md](08A_RESIDENT_CONVERSATIONS.md) | 40 ambient exchanges, 80 lines, speaker and trigger rules | Authored; IDs checked |
| [08B_ACHIEVEMENT_CATALOG.md](08B_ACHIEVEMENT_CATALOG.md) | 75 English achievements, conditions, icon briefs | Authored; in-game only |
| [12_UI_ENGLISH_COPY.md](12_UI_ENGLISH_COPY.md) | 197 English UI labels, feedback, objective templates and notifications | Authored; unique keys checked |

| [05B_ECONOMY_BALANCE_REVIEW.md](05B_ECONOMY_BALANCE_REVIEW.md) | Executed simplified 12-chapter material ledger, 44h39m serial model, balance findings and clarifications | Model checked; runtime untested |
| [15_MASTER_QA_TEST_PLAN.md](15_MASTER_QA_TEST_PLAN.md) | 150 unique master cases, 110 P0 / 40 P1, milestone gates | Authored; 0 run |
| [16_DEVELOPER_HANDOFF.md](16_DEVELOPER_HANDOFF.md) | M0–M4 handoff, precedence, outstanding decisions | Design freeze candidate |

| [17_V1_DEVELOPMENT_PLAN.md](17_V1_DEVELOPMENT_PLAN.md) | V1 engineering execution backlog, team ownership, dependencies, M0–M4 and release gates | Handoff plan; implementation pending |

## Cross-document rules and handoff
- Canonical expanded world IDs W01–W20; old I01–I08 mapping in story file. R01–R48 and V01–V16 stable. Old 7-chapter narrative is vertical-slice reference only; expanded C01–C12, MSQ001–MSQ036 are authoritative narrative targets. New chapter gates override old C2 Home beacon only for expanded campaign. Building IDs B01–B80 and production IDs P001–P090 follow v0.3 catalogs; Economy Matrix is authoritative for expanded activation, ship crafting, population and contract rules.
- Quest state is independent of event state. Optional event content must never gate the main campaign. No duplicate grant across tutorial, main quest, island activation and local landmark reward. Every prerequisite must be validated before implementation.
- Resource/quest/event quantities, ship speeds, proposed art species and asset style choices require playtest and owner art review. Existing first-three-island prototype values are initial reference only. Expanded activation costs, 80 building specs, 90 recipe specs and passenger job rules are authored in v0.3. Static chapter/resource closure check reached all 48 goods and 20 islands; this is not a full unlock DAG or simulation proof. Exact balance, timing, worker/slot scheduling, coin feasibility, surveys and cosmetic usability require playtest and review.
- Owner approved V0.3 economy direction on 2026-12-02. V0.4 cosmetic catalog now defines 200 DEC, 60 SK, 68 COL and 12 KEY entries. Reward Bindings is authoritative for cosmetic grants; 91 mapped references checked against existing quest/event IDs. Shop prices, fallback costs and character scarf representation are proposed design choices; not yet playtested. Owner approved V0.4 direction on 2026-12-02. The 20-role visual/assignment mapping is now authored in 11_ANIMATION_SPEC.md. Owner approved continuing V0.5 design. V0.6 adds full opening/completion dialogue for all 150 quests, 40 resident exchanges, 75 in-game achievements, and 197 UI strings. Static ID/speaker/title checks passed; integrated localization and usability review still pending. Achievement icons are additional 75 design references (ART_ACH###_ICON) using reusable motifs, not part of the original 684 catalog families or generated files. Owner approved continuing V0.6. V0.7 provides 150 unique master QA cases (all NOT_RUN) and a completed simplified 12-chapter material ledger witness; actual quest evaluator, route concurrency, human playtest and full economy balance validation remain pending. V0.7 clarifications apply to expanded milestones; no new tuning values adopted. Platform achievement integration is not assumed.
- V0.8 replaces the art standard with native pixel tiles, frames, pivots and review criteria; the 684-entry manifest is a count of logical catalog families, not PNG files. P0 proof of style (11 core logical families plus shared kits) must be rendered and approved before production. All art remains SPECIFIED, not generated or runtime verified. No provider credits authorized. Exact source/export paths, measured sockets and licenses must be recorded at production.
- Do not treat expanded scope counts as implemented or store-ready. Engineering should review 16_DEVELOPER_HANDOFF.md and implement/validate vertical slice before expanded systems. All 17 major design work groups now have documentation, not full verification. No additional code, art or release claims.
