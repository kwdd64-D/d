# "D:\d\foundation\d_architecture\conceptual_model\domain_foundations.md"

5. **Domain Foundations:** Higher-level human constructs (`Grid`, `Coordinates`, `Geometry`, `Color`, `Sound`, `Text`, `Runes`, `AREA`) built atop organized computation. These are replaceable human-domain or observation constructs and must not leak into the Software Foundation or the Machine core.

They are not fundamental Machine requirements. Under the Ejection Rule and Human Observation Separation Rule they belong in external cartridges or the human encoding layer. Runes (32×32 coverage masks) and text are strictly external observation skins. Human spatial addressing (16 layers of 256 positions, lower/upper banks distinguished by case) is translated to linear offsets only in the human encoding layer or compile-time macros; the Machine core operates exclusively on raw integer streams over the 16×16×16 fabric and has zero semantic understanding of cell contents.

**Capability Records distinction:**
- Raw capability records and their machine-level operational contracts must be evaluated against fundamental Machine requirements (as defined by foundational documentation) before any classification as core or cartridge.
- Human-readable descriptions, labels, and visualizations of those records are strictly external observation constructs and must never enter the Machine core.

*(Resolved: Grid, Coordinates, and related constructs are domain strategies / observation tools, not deeper organizational primitives of the Machine.)*
