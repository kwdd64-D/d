@echo -off
cls
echo "=============================================================="
echo "          UEFI HARDWARE / FIRMWARE SNAPSHOT"
echo "          d_uefi_snap 0.1.0 / Report Format 1"
echo "=============================================================="
echo " "
echo "Locating the USB filesystem containing startup.nsh..."
echo " "

for %a in 0 1 2 3 4 5 6 7 8 9 A B C D E F
  if exist FS%a:\startup.nsh then
    set -v SnapFS FS%a:
    goto FOUND_USB
  endif
endfor

echo "ERROR: Could not locate the filesystem containing startup.nsh."
echo " "
map -v
echo " "
pause
goto END

:FOUND_USB
%SnapFS%
echo "Snapshot USB found at %SnapFS%"
echo " "

if not exist SnapShot then
  mkdir SnapShot
endif

for %n in 1 2 3 4 5 6 7 8 9
  if not exist SnapShot\SNAP_%n then
    set -v SnapDir SnapShot\SNAP_%n
    mkdir %SnapDir%
    goto HAVE_DIR
  endif
endfor

echo "ERROR: SnapShot\SNAP_1 through SnapShot\SNAP_9 already exist."
pause
goto END

:HAVE_DIR
mkdir %SnapDir%\00_SUMMARY
mkdir %SnapDir%\01_UEFI
mkdir %SnapDir%\02_HARDWARE
mkdir %SnapDir%\03_STORAGE
mkdir %SnapDir%\04_MEMORY
mkdir %SnapDir%\05_SMBIOS
mkdir %SnapDir%\06_BOOT
mkdir %SnapDir%\07_DRIVERS
mkdir %SnapDir%\08_ENVIRONMENT
mkdir %SnapDir%\10_ACPI
mkdir %SnapDir%\11_SECURITY
mkdir %SnapDir%\12_ESP
mkdir %SnapDir%\99_RAW

echo "Results directory:"
echo "%SnapFS%\%SnapDir%"
echo " "

echo "Collecting UEFI / firmware information..."
ver > %SnapDir%\01_UEFI\shell_version.txt
mode > %SnapDir%\01_UEFI\console_mode.txt
map -v > %SnapDir%\01_UEFI\mapping_verbose.txt
dmpstore > %SnapDir%\01_UEFI\uefi_variables.txt

echo "Collecting hardware / device information..."
devices > %SnapDir%\02_HARDWARE\devices.txt
devtree -d > %SnapDir%\02_HARDWARE\device_tree.txt
dh -d -v > %SnapDir%\02_HARDWARE\handles_verbose.txt
pci > %SnapDir%\02_HARDWARE\pci.txt

echo "Collecting storage information..."
map -r > %SnapDir%\03_STORAGE\filesystem_map_refresh.txt
map -v > %SnapDir%\03_STORAGE\filesystem_map.txt
devices > %SnapDir%\03_STORAGE\storage_device_candidates.txt

echo "Collecting memory information..."
memmap > %SnapDir%\04_MEMORY\memory_map.txt

echo "Collecting SMBIOS information..."
smbiosview > %SnapDir%\05_SMBIOS\smbios.txt

echo "Collecting boot information..."
bcfg boot dump > %SnapDir%\06_BOOT\boot_configuration.txt
dmpstore BootOrder > %SnapDir%\06_BOOT\BootOrder.txt
dmpstore BootNext > %SnapDir%\06_BOOT\BootNext.txt
dmpstore BootCurrent > %SnapDir%\06_BOOT\BootCurrent.txt

echo "Collecting UEFI driver information..."
drivers > %SnapDir%\07_DRIVERS\drivers.txt
devices > %SnapDir%\07_DRIVERS\driver_devices.txt

echo "Collecting shell environment..."
set > %SnapDir%\08_ENVIRONMENT\environment.txt
alias > %SnapDir%\08_ENVIRONMENT\aliases.txt
help > %SnapDir%\08_ENVIRONMENT\available_commands.txt

echo "Collecting ACPI table information..."
help acpiview -verbose > %SnapDir%\10_ACPI\acpiview_usage.txt
acpiview > %SnapDir%\10_ACPI\acpi_tables.txt
acpiview -l > %SnapDir%\10_ACPI\acpiview_table_list.txt
for %t in RSDP XSDT FACP APIC MCFG DSDT SSDT BGRT DBG2 SPCR TPM2 WPBT
  acpiview -s %t > %SnapDir%\10_ACPI\%t.txt
endfor

echo "Collecting Secure Boot state..."
dmpstore SecureBoot > %SnapDir%\11_SECURITY\SecureBoot.txt
dmpstore SetupMode > %SnapDir%\11_SECURITY\SetupMode.txt
dmpstore PK > %SnapDir%\11_SECURITY\PK.txt
dmpstore KEK > %SnapDir%\11_SECURITY\KEK.txt
dmpstore -guid d719b2cb-3d3a-4596-a3bc-dad00e67656f db > %SnapDir%\11_SECURITY\db.txt
dmpstore -guid d719b2cb-3d3a-4596-a3bc-dad00e67656f dbx > %SnapDir%\11_SECURITY\dbx.txt

echo "Collecting EFI System Partition file listings..."
for %e in 0 1 2 3 4 5 6 7 8 9 A B C D E F
  if exist FS%e:\EFI then
    map FS%e: > %SnapDir%\12_ESP\FS%e_EFI_listing.txt
    ls -a -r FS%e:\EFI >> %SnapDir%\12_ESP\FS%e_EFI_listing.txt
  endif
endfor

echo "Preserving raw diagnostic output..."
map -v > %SnapDir%\99_RAW\map.txt
devices > %SnapDir%\99_RAW\devices.txt
devtree -d > %SnapDir%\99_RAW\devtree.txt
dh -d -v > %SnapDir%\99_RAW\dh.txt
drivers > %SnapDir%\99_RAW\drivers.txt
pci > %SnapDir%\99_RAW\pci.txt
memmap > %SnapDir%\99_RAW\memmap.txt
dmpstore > %SnapDir%\99_RAW\dmpstore.txt
smbiosview > %SnapDir%\99_RAW\smbiosview.txt

echo "Generating file report..."
ls -r %SnapDir% > %SnapDir%\00_SUMMARY\FILE_REPORT.txt

echo "Writing snapshot summary..."
echo "UEFI Snapshot" > %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "=============" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Snapshot version: 0.1.0" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Report format: 1" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Snapshot taken at:" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
date >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
time >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Shell version:" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
ver >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Snapshot filesystem: %SnapFS%" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Results directory: %SnapFS%\%SnapDir%" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Native UEFI collections attempted:" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  UEFI variables / NVRAM" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Filesystem mappings" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  UEFI device handles" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Device tree" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  PCI enumeration" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Memory map" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  SMBIOS" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  ACPI tables (full dump + per-table breakdown, acpiview --" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  not present on every shell build)" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Secure Boot state (SecureBoot/SetupMode/PK/KEK/db/dbx)" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  EFI System Partition file listing (per filesystem with \EFI)" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Boot configuration" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  UEFI drivers" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Shell environment / command inventory" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "File report (directory tree + sizes):" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  %SnapFS%\%SnapDir%\00_SUMMARY\FILE_REPORT.txt" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  Review this first -- files that are 0 bytes or only a" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  handful of KB usually mean the command errored out on" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "  this firmware rather than having no data to report." >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Some firmware may not implement every command or protocol." >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Individual command errors are retained in the corresponding files." >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo " " >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "Note: 'devices' output appears in 02_HARDWARE, 03_STORAGE," >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "07_DRIVERS, and 99_RAW. This is the same full device list each" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "time, organized by folder for workflow convenience -- it is not" >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt
echo "filtered per category." >> %SnapDir%\00_SUMMARY\SNAP_SUMMARY.txt

echo " "
echo "=============================================================="
echo "Snapshot COMPLETE"
echo "=============================================================="
echo " "
echo "Results:"
echo "%SnapFS%\%SnapDir%"
echo " "
echo "Press any key to return to the UEFI Shell."
pause

:END