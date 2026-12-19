Details
Date	Version	Author	Project & File Location
12/18/26
	0.1.0	( )	d\foundation\d_architecture\implementation_standards\spatial_addressing.md

AI Mode reply for yesExport to Sheets
• Purpose & Boundary:
	• The Machine core operates strictly over a flat, 4,096-cell (16 × 16 × 16) programmable address space indexed by linear integer offsets 0 through 4095.
	• Human spatial coordinates (1a01–8P16) exist solely in the human encoding and observation layers so humans can address cells without base-16 mental translation.
	• Zero Runtime Text Requirement: The Machine core never parses, stores, or interprets coordinate characters ('1'..'8', 'a'..'p', 'A'..'P', '01'..'16'). All translation from human coordinates to linear integer indices occurs strictly at compile/assembly time via FASM macros or inside external human tooling.
• Coordinate Grammar (1a01 – 8P16):
	• The 4,096 cells are organized as 16 layers of 256 positions (16 rows × 16 columns per layer), split into two physical keyboard banks distinguished by letter case:
		• Lower Bank (unshifted): 1a01–1p16 through 8a01–8p16 (rows 1–8, columns a–p, layers 01–16).
		• Upper Bank (shifted): 1A01–1P16 through 8A01–8P16 (rows 1–8, columns A–P, layers 01–16).
	• Valid coordinate components:
		• Row (R): single decimal digit 1 through 8.
		• Column & Bank (C): single letter a through p (lowercase = lower bank) or A through P (uppercase = upper bank).
		• Layer (LL): two-digit decimal number 01 through 16.
• Canonical Linear Index Mapping (0 .. 4095):
	• Given coordinate <R><C><LL>:
		• is_upper  = 1 if C is uppercase (A..P), 0 if C is lowercase (a..p)
		• layer_idx = LL - 1 (range 0..15)
		• row_idx   = (R - 1) + (is_upper * 8) (range 0..15)
		• col_idx   = case-insensitive zero-based index of C in a..p (a/A = 0, b/B = 1, ..., p/P = 15)
		• linear_index = (layer_idx * 256) + (row_idx * 16) + col_idx
	• Worked Verification Example (3F07):
		• R = 3, C = 'F' (uppercase), LL = 07
		• is_upper  = 1
		• layer_idx = 7 - 1 = 6
		• row_idx   = (3 - 1) + (1 * 8) = 10
		• col_idx   = 5 (f/F is the 6th letter, index 5)
		• linear_index = (6 * 256) + (10 * 16) + 5 = 1536 + 160 + 5 = 1701
	• Boundary Endpoints:
		• First cell: 1a01 -> (0 * 256) + (0 * 16) + 0 = 0
		• Last cell: 8P16 -> (15 * 256) + (15 * 16) + 15 = 4095
• FASM Compile-Time Contract (contracts/spatial.inc):
	• Because FASM parses any unquoted token beginning with a decimal digit (1–8) as a numeric literal rather than a symbol identifier, human coordinates in FASM source must be passed either as quoted 4-character strings (e.g., cell '3F07') or with an alphabetic prefix macro (e.g., c3F07) that resolves at assembly time to the exact decimal linear_index (0..4095) and emits zero runtime strings.
