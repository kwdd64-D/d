# "D:\d\apps\bootx64\d_uefi_snap_credits_and_notices.md"

**d_uefi\_snap**

Authorship, Credits, Licenses,

Third-Party Components, and Notices

*Version 0.1.0*  •  *December 2026*

*This document provides provenance, licensing, and attribution information for the d\_uefi\_snap project and its upstream dependencies. Application READMEs and distributions should include or reference this information to ensure proper credit and license compliance.*

# **1\. Authorship**

**d\_uefi\_snap** (version 0.1.0) is created and maintained by 

* **Author / Maintainer:** \[Your Name / Handle\]

* **Repository:** [\[Repository URL\]](https://github.com/example/d_uefi_snap)

* https://github.com/kwdd64-D/d/tree/main/d_utils/d_uefi_snap <-- this is the link not sure how to implement the link yet

* Covers: *snapshot-bundle/startup.nsh*, *tools/validate-bundle.sh*, documentation, and example reports.

**Upstream UEFI Shell Binary Packaging** (

* **Project:** [pbatard/UEFI-Shell](https://github.com/pbatard/UEFI-Shell)

* **Maintainer:** Pete Batard (pbatard), GPG key ID 38E0CF5E69EDD671

* Publishes automated, reproducible builds of EDK II UEFI Shell binaries and ISOs via GitHub Actions.

**Upstream UEFI Shell & Firmware Source**

* **Implementation:** TianoCore EDK II ([tianocore/edk2](https://github.com/tianocore/edk2))

* Developed by the TianoCore community against the UEFI Shell Specification published by the UEFI Forum.

# **2\. Credits**

**Reference & Validation Target**

d\_uefi\_snap was developed and validated against the prebuilt x86-64 UEFI Shell v2.2 binary from 

* **Release:** 26H2 (published October 5, 2026\)

* **Compiled from:** edk2-stable202608

* **File:** *shellx64.efi* (placed by the user as *EFI/BOOT/bootx64.efi*)

* **SHA-256:** 4922d9885ac92d8ab58e5da4eb8ad6cbfbe651ea9cdc03a1ba67355e5ede83b1

* **Source:** [https\://github.com/pbatard/UEFI-Shell/releases](https://github.com/pbatard/UEFI-Shell/releases)

**Upstream Implementation**

TianoCore EDK II provides the standard UEFI Shell command environment invoked by *startup.nsh*, including: 

* *map, devtree, drivers, pci, memmap, smbiosview, bcfg, dmpstore, acpiview, set, alias, help, ls, ver, mode*

# **3\. Licenses**

**d\_uefi\_snap — MIT License**

All original files in this repository (*startup.nsh*, *validate-bundle.sh*, documentation, and examples) are licensed under the MIT License. See the *LICENSE* file in the repository.

**External UEFI Shell Runtime — BSD-2-Clause-Patent**

The recommended upstream UEFI Shell (pbatard/UEFI-Shell / TianoCore edk2) is licensed under the **BSD-2-Clause Plus Patent License** (SPDX-License-Identifier: BSD-2-Clause-Patent).

* Permits redistribution and use in source and binary forms, with or without modification, provided the copyright notice, license conditions, and disclaimer are retained.

* Includes a patent grant from each copyright holder and contributor covering patent claims necessarily infringed by their contribution.

* Provided “AS IS” without warranties or liability as set out in the license text.

* **Important:** d\_uefi\_snap does **not** redistribute, mirror, or link *shellx64.efi* in this repository. If you create a downstream bundle or pre-built USB image that includes *shellx64.efi* (renamed to *bootx64.efi*), you must comply with the BSD-2-Clause-Patent license terms.

# **4\. Third-Party Components**

**Not Bundled — User-Supplied Runtime**

* **UEFI Shell v2.2 (shellx64.efi / bootx64.efi):** External x86-64 UEFI Shell executable obtained directly by the user.

* Tested with pbatard/UEFI-Shell release 26H2 / edk2-stable202608

* SHA-256: 4922d9885ac92d8ab58e5da4eb8ad6cbfbe651ea9cdc03a1ba67355e5ede83b1

**Targeted Specifications & Interfaces**

* **UEFI Shell Specification v2.2** (UEFI Forum) — governs .nsh scripting syntax, FS0:–FSF: drive mappings, and built-in diagnostic commands.

* **TianoCore EDK II (edk2-stable202608)** — defines the command output formats and flags targeted by startup.nsh.

* **POSIX /bin/sh** — runtime environment for tools/validate-bundle.sh.

# **5\. Notices**

**Affiliation & Endorsement**

d\_uefi\_snap is an independent companion project and is **not** affiliated with, endorsed by, or sponsored by Pete Batard, the TianoCore project, Intel, or the UEFI Forum.

**Upstream Copyright & License Reference**

For users obtaining or packaging shellx64.efi, include the following provenance details:

Tested UEFI Shell binary: shellx64.efi (UEFI Shell v2.2, release 26H2, built from edk2-stable202608)

Upstream repository: https\://github.com/pbatard/UEFI-Shell

Upstream EDK II source: https\://github.com/tianocore/edk2

SHA-256 (shellx64.efi): 4922d9885ac92d8ab58e5da4eb8ad6cbfbe651ea9cdc03a1ba67355e5ede83b1

Copyright (c) 2019, TianoCore and contributors. All rights reserved.

SPDX-License-Identifier: BSD-2-Clause-Patent

**Redistribution Notice**

Anyone redistributing a combined USB image containing both d\_uefi\_snap and *bootx64.efi* must include both the d\_uefi\_snap MIT *LICENSE* and the full *BSD-2-Clause-Patent* *License.txt* from pbatard/UEFI-Shell / tianocore/edk2.

**Secure Boot Notice**

Upstream pbatard/UEFI-Shell binaries are **unsigned**. Target systems generally require Secure Boot to be disabled (or custom MOK/db enrollment) to boot *EFI/BOOT/bootx64.efi*.

