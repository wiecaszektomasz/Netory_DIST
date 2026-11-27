# Netory 1.0.7 Early Access

Built on 27 November 2026 from source revision `c8e1da8ba78c277f3e2f69f8a6f419935359dc5b`. The download page offers Netory 1.0.4 as the stable release.

## Changes

- Fortinet FortiGate synchronization for device identity, interfaces, VLANs, interface IP networks and available DHCP details. Older FortiOS status and interface formats have additional fallbacks.
- A vendor picker under Integrations → Auto Devices.
- Reports for inventory and networking categories, with field filters, column order, sorting, grouping, saved configurations and CSV or PDF output.
- LAN network names scoped to their parent interfaces. Setup upgrades the database through migration `0063_network_names_per_parent`.

## Installation

- Windows x64. Run `Windows/Netory-Setup.exe`. The ZIP contains an offline installation alternative.
- Ubuntu x86-64. Run `sudo bash install.sh` using the Linux installer, or supply the matching local archive with `--archive`.
- Check the published SHA-256 sums. If upgrading an existing system, back up its database, configuration and licensing state first.

## Validation

The Windows bundle passed archive, runtime integrity, setup, upgrade and login checks under Wine. The Linux bundle passed package hashes, runtime integrity, bootstrap and login checks with its bundled Python runtime. Real Windows service and reboot tests and clean Ubuntu VM installation were outside this validation. The Windows installer is unsigned.
