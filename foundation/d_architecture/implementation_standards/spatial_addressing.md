Details
Date	Version	Author	Project & File Location
12/19/26
	0.1.1	( )	d\foundation\d_architecture\implementation_standards\spatial_addressing.md

1. foundation/d_architecture/implementation_standards/spatial_addressing.mdExport to Sheets
• Purpose & Boundary:
	• The Machine core operates strictly over a flat, 4,096-cell (16 × 16 × 16) programmable address space indexed by linear integer offsets 0 through 4095.
	• Human spatial coordinates (1a01–8P16) exist solely in the human encoding and observation layers so humans can address cells without base-16 mental translation.
	• Zero Runtime Text Requirement: The Machine core never parses, stores, or interprets coordinate characters ('1'..'8', 'a'..'p', 'A'..'P', '01'..'16'). All translation from human coordinates to linear integer indices occurs strictly at compile/assembly time via FASM macros or inside external human tooling.
• Coordinate Grammar (1a01 – 8P16):
	• The 4,096 cells are organized as 16 layers of 256 positions (16 fabric rows × 16 columns per layer), split into two physical keyboard banks distinguished by letter case:
		• Lower Bank (unshifted): 1a01–1p16 through 8a01–8p16 (coordinate row digits 1–8, columns a–p, layers 01–16).
		• Upper Bank (shifted): 1A01–1P16 through 8A01–8P16 (coordinate row digits 1–8, columns A–P, layers 01–16).
	• Valid coordinate components:
		• coordinate_row_digit (R): single decimal digit 1 through 8.
		• column_char (C): single letter a through p (lowercase = lower bank) or A through P (uppercase = upper bank).
		• layer_number (LL): two-digit decimal number 01 through 16.
	• Invalid Coordinate Rule: Any coordinate outside the defined 4-character grammar or valid component ranges (e.g., 9z99, 0a01, 1q01, 1a00, 1a17) must fail at assembly/encode time with an explicit error. No invalid coordinate may silently resolve to a valid linear index.
• Canonical Linear Index Mapping (0 .. 4095):
	• Given valid coordinate <R><C><LL>:
		• is_upper         = 1 if C is uppercase (A..P), 0 if C is lowercase (a..p)
		• bank_offset      = is_upper * 8 (0 for lower bank, 8 for upper bank)
		• fabric_layer_idx = LL - 1 (range 0..15)
		• fabric_row_idx   = (R - 1) + bank_offset (range 0..15)
		• fabric_col_idx   = case-insensitive zero-based index of C in a..p (a/A = 0, b/B = 1, ..., p/P = 15)
		• linear_index     = (fabric_layer_idx * 256) + (fabric_row_idx * 16) + fabric_col_idx
	• Worked Verification Example (3F07):
		• coordinate_row_digit = 3, column_char = 'F' (uppercase), layer_number = 07
		• is_upper         = 1
		• bank_offset      = 8
		• fabric_layer_idx = 7 - 1 = 6
		• fabric_row_idx   = (3 - 1) + 8 = 10
		• fabric_col_idx   = 5 (f/F is the 6th letter, index 5)
		• linear_index     = (6 * 256) + (10 * 16) + 5 = 1536 + 160 + 5 = 1701
	• Boundary Endpoints:
		• First cell: 1a01 -> (0 * 256) + (0 * 16) + 0 = 0
		• Last cell: 8P16 -> (15 * 256) + (15 * 16) + 15 = 4095
• FASM Compile-Time Contract (contracts/fabric_coords.inc):
	• Human-to-fabric coordinate translation lives in contracts/fabric_coords.inc (kept separate from the observation-only contracts/spatial.inc AREA record so core-facing data never includes observation definitions).
	• Because FASM parses any unquoted token beginning with a decimal digit (1–8) as a numeric literal rather than a symbol identifier, human coordinates in FASM source must be passed either as quoted 4-character strings (e.g., cell '3F07') or via case-distinct prefixed symbols (c3f07 vs. c3F07), verified against the target FASM assembler build to emit exact decimal linear_index values (0..4095) and zero runtime strings.
