# Security Policy

This policy covers **d_uefi_snap** (the UEFI Shell snapshot bundle) and **snap_sanitizer.html** (the offline page that removes identifying data from a snapshot).

Both are in public beta. They are provided as tools, and what you publish is your decision and your responsibility. Reports that help make them safer are welcome.

## Supported versions

| Component | Version | Supported |
|---|---|---|
| d_uefi_snap | 0.1.0 (report format 1) | yes |
| snap_sanitizer.html | current release | yes |

## What to report

Please report any of the following:

1. **A leak.** Identifying information that the sanitizer should have removed but did not. Examples: a serial number, UUID, MAC address, disk or partition identifier, email address, IP address, user name or timestamp that survives in the exported files.
2. **Network behavior.** Anything that causes the sanitizer page to send data off the machine, or any way around the Content-Security-Policy in `snap_sanitizer.html`. The page is designed to make no network requests at all.
3. **Unsafe snapshot script behavior.** Anything in `startup.nsh` that writes, changes or deletes firmware state, NVRAM variables, ACPI tables, Secure Boot state or files outside the `SnapShot` folder. The tool is meant to read only. It should also never overwrite an existing snapshot.
4. **Supply-chain risk.** Anything in the project layout or instructions that could lead a user to run an untrusted `bootx64.efi`. The project intentionally does not ship that file, and the README tells users to verify the shell they obtain.
5. **Bypassed review step.** A case where the export differs from what the review view shows.

## How to report

Please report privately, so users aren't exposed while a fix is prepared.

- **Email:** `[YOUR-SECURITY-EMAIL]`
- **Or:** GitHub private vulnerability reporting for this repository, if it is enabled: `[LINK-OR-REMOVE-THIS-LINE]`

Please do **not** open a public issue for a leak until it has been fixed.

### What to include

- Which file and which line (or field) leaked.
- The firmware vendor, the machine type and the UEFI Shell build, if you know them.
- A **sanitized or fabricated example** of the line. Do not send a real, unsanitized snapshot. If the only way to show the leak is with real data, replace the values with look-alike fake ones that keep the same format.
- The page's options at the time (the defaults, or changed ones).

### Please do not send

- Real serial numbers, UUIDs, MAC addresses or other identifiers from your own machine.
- Full unsanitized snapshot folders.

## What to expect

This is a small project maintained by an individual. I will aim to:

- acknowledge a report within `[N]` days,
- tell you whether I can reproduce it,
- fix confirmed leaks and credit you in the release notes if you'd like, and
- publish a note describing the fix once it is available.

I can't promise a fixed timeline. `[Adjust the numbers above to what you can really commit to.]`

## What is not a vulnerability

These are known and intentional. Please don't report them as leaks, though suggestions are welcome:

- **Hardware model names are kept** (drive models, NICs, USB devices, board and CPU names). They are the information troubleshooting depends on. Users who want a name hidden can use the custom-strings box.
- **Placeholder values are kept**, such as `Default string`, `To Be Filled By O.E.M.` and all-zero serials. They show that a field was never set.
- **Firmware module GUIDs are kept by default.** They are identical on every unit with the same BIOS build. A switch is available to replace them.
- **Partition sizes and offsets are kept.**
- **Values that are private only because of who you are** (hostnames, a name inside a folder, a volume label you chose). No rule can know these. The custom-strings box and the review step are for them.
- **Non-text files (images, archives, spreadsheets) are skipped** by the sanitizer and are not part of the export.

## Safe use

- Sanitize a **copy** of your snapshot folder and keep the original private.
- Keep your own notes and file lists **outside** the `SNAP_N` folder. Extra files in that folder are not part of the snapshot and may contain things the rules were not built for. See the sanitizer README for details.
- Read the side-by-side review before you publish anything. Redaction is best-effort.
- Get your UEFI Shell binary from its original source and verify its checksums, as the README describes.
