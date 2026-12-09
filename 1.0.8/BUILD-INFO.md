# Netory 1.0.8 Early Access

Built on 2026-12-09 from source revision `6437f3ad4f591a16a61b0cf604ffdff28b99cafd`.

## FortiGate synchronization

- LAN and VLAN records receive DNS settings advertised by FortiGate DHCP.
- Netory resolves VLAN membership through physical interfaces, aggregates and switch groups.
- The FortiGate 100F and 101F profile identifies X1 and X2 as 10 Gb/s SFP+ ports and records the negotiated speed separately.
- Inventory views retain the last saved values after a synchronization failure. Disconnecting the integration keeps the device, ports, VLANs and linked networks available for editing.

## Network map

Routers and firewalls default to paired port numbering, with odd ports above their even-numbered partners. Explicit chassis layouts take precedence.

## Installation

- Windows x64. Run `Windows/Netory-Setup.exe`. The ZIP contains an offline installation alternative.
- Ubuntu x86-64. Run `sudo bash install.sh` from the Linux installer location. Use `--archive` to install from the matching local archive.
- Check the published SHA-256 sums. Back up your database, configuration and licensing state before upgrading.

## Validation

The Windows package passed archive integrity, fresh setup, legacy upgrade, login and tamper-rejection checks under Wine. The Windows installer is unsigned. The Ubuntu archive passed package integrity, bundled-runtime bootstrap, login and tamper-rejection checks. Real Windows service and reboot tests and clean Ubuntu VM installation remain outside this validation.
