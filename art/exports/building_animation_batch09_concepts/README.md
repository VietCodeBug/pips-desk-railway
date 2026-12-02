# Building Animation Batch 09 — Housing and community plaza

Status: four provider-hosted static PNG concept sheets generated with Game Asset Studio, anchored to Batch 08 Passenger Lounge. L/R views and isolated moving parts were requested. House preview reopened successfully. Actual geometry, alpha and pivots remain unverified. No binary art, runtime spritesheets or GIFs imported.

| Building | Source PNG | Proposed ambient motion | Visual timing |
|---|---|---|---|
| B20 House | [PNG](https://nebulacafe.studio/api/image/cmx5v8jl5001wib08hnuvg5sp?i=0&download=1) | Sparse chimney smoke and curtain sway | 4s nominal loop |
| B67 Community Cottage | [PNG](https://nebulacafe.studio/api/image/cmx5v8pqi001yib08j6jfdc3c?i=0&download=1) | Curtain and flower leaves sway | 3s nominal loop |
| B68 Guesthouse | [PNG](https://nebulacafe.studio/api/image/cmx5v8vzm0020ib084vr7c6ug?i=0&download=1) | Gentle pennant sway; static warm night window overlay | 3s nominal loop, light follows world state |
| B71 Garden Plaza | [PNG](https://nebulacafe.studio/api/image/cmx5v936b0022ib08jvwdfngb?i=0&download=1) | Subtle leaf/petal sway | 3s nominal loop |

## Integration constraints
Housing and plaza are not producers and have no working animation or baked residents. Ambient animations are cosmetic, independent of recruitment or slot transactions. Keep architecture and ground fixed; preserve shared footprint, scale and baseline for L/R, upper-left illumination, and separate pivots. Night lighting must not flash; reduced motion uses static poses. Confirm smoke is sparse and non-occluding. Author transparent sheets and GIF previews after source retrieval and review at taskbar scale. No Godot test or gameplay code change.
