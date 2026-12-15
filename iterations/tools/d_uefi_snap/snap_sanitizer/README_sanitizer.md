# d_uefi_snap Sanitizer

`snap_sanitizer.html` is a single-file, offline page that helps you remove personal and machine-identifying data from a `d_uefi_snap` snapshot before you share it.

You open it in a browser, pick your `SNAP_N` folder, review what it would change, and download a sanitized copy. The original files are never modified.

Redaction is best-effort. The page gives you the tools and tells you what it did; **what you publish is your decision and your responsibility.**

---

## How it works

- **Runs locally.** Everything happens in the page on your machine. A Content-Security-Policy in the file blocks all network requests, so it cannot upload anything. Open it from disk (`file://`); no server is needed.
- **One file, no dependencies.** No libraries, no installs, no command line.
- **Reads your SNAP folder.** Use "Pick a SNAP_N folder" (or pick individual files). UTF-16 files, which is what the UEFI Shell writes, and UTF-8 files are both handled.
- **Three choices per file:** *Keep* (pass through untouched), *Scrub* (apply the rules below), *Drop* (leave out of the export). Everything defaults to Scrub, except any file with `MSDM` in its name, which defaults to Drop because an MSDM table holds the OEM Windows key.
- **Review before you share.** A side-by-side view shows every original line next to its sanitized line, with changes highlighted. A Report tab lists what changed per file.
- **Export.** Download one file, or a zip of everything. The zip keeps your folder layout under `sanitized/`.

### Stable replacements
Values are replaced with numbered tokens, not blanks. The same value gets the same token everywhere in a run, so a snapshot stays readable for troubleshooting.

| Token | Replaces |
|---|---|
| `SERIAL-n` | real serial numbers and asset tags |
| `GUID-n` | disk and partition GUIDs |
| `NVME-n`, `MBRSIG-n` | NVMe disk IDs, MBR disk signatures |
| `MAC-n` | MAC addresses (with or without separators) |
| `EMAIL-n` | email addresses |
| `VOLSER-n` | drive volume serial numbers |
| `CUSTOM-n` | anything you type in the custom-strings box |

**Load the whole folder in one pass.** Tokens are numbered per run. If you sanitize files in separate runs, the same disk gets different numbers in different files.

---

## What it removes (all options can be switched off)

| Option | What it does |
|---|---|
| Serial numbers and asset tags | Replaces real values, including labels like `Baseboard Serial Number:`. Common placeholders (`Default string`, `Unknown`, `To Be Filled By O.E.M.`, `Fill By OEM`, `9876543210`, all zeros) are kept, because "the maker never set this" is useful information. |
| Disk and partition GUIDs | Replaces the GUID in `HD(...,GPT,<guid>)`, and the system UUID when a shell prints it as text (`UUID: xxxxxxxx-...`). |
| Disk identifiers | Replaces NVMe IDs and MBR disk signatures. |
| MAC addresses | Both `AA-BB-...` and the bare `MAC(10FFE0CD3CB4,0x0)` form. |
| Raw hex dumps | Removes hex rows. They repeat serials and UUIDs as bytes and ASCII. A short list of harmless UEFI variables (BootOrder, SecureBoot, SetupMode and similar) keeps its bytes. |
| Windows user names in paths | `Users\name` becomes `Users\USER`; local drive paths like `D:\...` become `[LOCAL-PATH]`. |
| Date-time stamps | Snapshot time, file times in directory listings, and weekday-style timestamps. Other dates such as the BIOS release date are kept. |
| Email addresses | Replaced. |
| IPv4 addresses | Replaces non-zero addresses in network device paths such as `IPv4(192.168.1.57,...)`. `0.0.0.0` is kept. |
| ACPI raw hex | Removes the hex from `DSDT.txt`, `SSDT.txt` and `acpi_tables.txt`. These are about 1.7 MB of firmware bytecode, and they can embed strings such as a firmware author's name and email. The decoded ACPI fields stay. |
| All other GUIDs (off by default) | Firmware module IDs. They are the same on every unit with the same BIOS build and help with diagnosis, so they stay unless you turn this on. |

### What is deliberately kept
- Hardware model names: drives, NICs, USB devices, the board, the CPU. This is the information troubleshooting depends on.
- Partition sizes and offsets.
- PCI vendor and device IDs, ACPI OEM IDs, memory maps and driver lists.

If you don't want a model name public (your mouse, a USB dock), type it into the custom-strings box.

---

## What it does not do

- It cannot recognize a value that is private only because of who you are: a hostname, a name in a folder, a volume label you chose (for example `Disposable`). Use the custom-strings box and the review step for these.
- It does not edit ACPI tables, NVRAM or Secure Boot state. It never touches your hardware; it only reads files you give it.
- It writes UTF-8 with LF line endings, whatever the originals used.
- It only loads text files (`.txt`, `.md`, `.json`, `.nsh`, `.log`), up to 128 per run. Other files, such as images, spreadsheets and archives, are skipped and are **not** included in the export.
- It cannot read the inside of binary files or images, so it cannot make them safe.

---

## Extra files in a SNAP_N folder can leak your information

The sanitizer cleans what `d_uefi_snap` wrote. Anything else you place in the same folder is not part of the snapshot, so the rules were never designed around it. If you load the whole folder, the page accepts any text file in it and applies the same rules, which may or may not catch what is inside.

A real example from testing: a file list kept in the snapshot folder "to find things easier" contained
- the **volume serial number** of the drive it was made on,
- the **volume label** the owner had chosen,
- the **full local path** to the folder on the owner's disk,
- the **exact date and time** the list was generated.

None of those appear in a normal snapshot. The first version of the page missed all of them, and rules for the serial, the path and the timestamp were added afterwards. The label was still left alone, since no rule can know a label is private.

Other things that tend to end up in snapshot folders:

- **Notes and logs:** your name, machine nickname, the room or network, what you were troubleshooting.
- **Directory listings and batch files:** drive labels, volume serials, usernames and folder layouts.
- **Saved BIOS or driver settings:** may include serials, license keys or passwords.
- **Screenshots and photos:** cannot be sanitized by this tool. They may show serial stickers, desktops or Wi-Fi names, and they are skipped in the export.
- **Copies of other tools or archives:** the page doesn't read them, but if you share the original folder instead of the export, they go with it.

### How to avoid it
1. **Keep your own files outside `SNAP_N`.** Store notes and listings one level up, beside the snapshot, not inside it.
2. **Sanitize a copy.** Work on a copy of the folder, and keep the original private.
3. **Share only the export.** Post the zip from the page, not the folder.
4. **In the page, look at the file list first.** Set anything that isn't a snapshot file to Drop before you export.
5. **Use the custom-strings box** for your name, hostname and drive labels.
6. **Read the review diff.** The sanitized column is what gets published.

---

## Snapshot layout the page expects

```
SNAP_N\
  00_SUMMARY   01_UEFI      02_HARDWARE  03_STORAGE   04_MEMORY
  05_SMBIOS    06_BOOT      07_DRIVERS   08_ENVIRONMENT
  10_ACPI      11_SECURITY  12_ESP       99_RAW
```

`99_RAW` repeats several of the other files unfiltered, so it gets the same treatment as its twins.

## Known limits
- The rules were built and checked against snapshots from three machines (a Gigabyte B550M board, an HP ProDesk 400 G2 Mini and a Lenovo ThinkCentre M73), all using an edk2 shell with AMI-family firmware. Other shell builds or firmware may print things in a different format, so review the diff on a new machine. Laptops have not been tested.
- The review view shows the first 1,500 rows of a file at a time.
- WPBT: if a WPBT table is present, `WPBT.txt` will show the table header. Your README's advice still applies: check `%SystemRoot%\System32\wpbbin.exe` after booting Windows.

## Provenance
This is an independent companion to `d_uefi_snap`. It is not affiliated with or endorsed by the EDK2 project or any UEFI Shell distributor.
