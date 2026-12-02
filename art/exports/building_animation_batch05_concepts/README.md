# Building Animation Batch 05 — Artisan stations, L/R concepts

Status: provider-hosted PNG concepts only. Four concept sheets generated with Game Asset Studio, anchored to the approved tea-station concept. Each requested two facing directions and detached moving components; geometry, transparency, pivots and lighting consistency remain unverified. No binary images or animated frames imported.

| Building | Clip family | Source PNG | Motion target | Timing |
|---|---|---|---|---|
| B38 Pottery Studio | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v064w002tjw08oiw8lgwe?i=0&download=1) | Rotate wheel and clay vessel about wheel axis; stationary kiosk | 1.5s loop |
| B49 Lens Workshop | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v0dtz002vjw08sorss5b0?i=0&download=1) | Short polishing stroke, stable lens rack | 1.5s loop |
| B51 Sail Workshop | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v0ks5002zjw08zozmr36f?i=0&download=1) | Small sail flex around fixed spar and gentle pulley winding | 1.5s loop |
| B53 Resonance Lab | AN_B_GEAR | [PNG](https://nebulacafe.studio/api/image/cmx5v0rzb0033jw08l15sbt0m?i=0&download=1) | Slow rigid coil-ring turn and subtle glow, stationary instrument panel | 1.6s loop |

## Direction and state requirements
- L/R use identical footprint, baseline, scale and stationary geometry. Preserve upper-left light; do not blindly mirror asymmetric art or lighting. Separate interaction sockets and pivots per direction.
- Idle and blocked use a resting pose; working loops only when production active. Start and stop are short visual transitions, never simulation gates. No duplicated cargo, workers or resource effects.
- Validate the actual source art at intended taskbar display size. Export transparent PNG frames and GIF previews for both orientations, with manifest timing and pivots. Preview for B38 reopened successfully from provider. No engine tests performed. No gameplay code changed.
