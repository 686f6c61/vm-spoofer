# Security Policy

## Supported Use

This project is intended for authorized lab, QA, validation, and integration work on virtualized environments owned or explicitly approved by the operator.

Do not use it against third-party systems, shared infrastructure, or client environments without written authorization and a rollback plan.

## Reporting Issues

Report security issues privately to the repository maintainer. Include:

- Affected script and operating system.
- Exact VirtualBox version.
- Steps to reproduce.
- Expected and actual behavior.
- Whether the issue can leave remote access, USB filters, networking, or VM metadata in an unsafe state.

Avoid posting sensitive client data, VM names, serial numbers, MAC addresses, or screenshots that include internal infrastructure details.

## Operational Safety

Before applying changes to a client VM:

- Take a VirtualBox snapshot or export the appliance.
- Keep the generated `backups/` folder until validation is complete.
- Review VRDE/RDP settings before network exposure.
- Run restoration on a clone before using it on a production-like image.

## VRDE/RDP Warning

When VRDE is enabled from the wizard, it is bound to `127.0.0.1` but configured with null authentication (`--vrde-auth-type null`): the RDP endpoint has NO credentials and any local process on the host can connect to the VM desktop. Never expose that port beyond localhost and never enable it on a shared host.

## guest-cleanup-linux.sh

`guest-cleanup-linux.sh` performs strict guest cleanup: it purges VirtualBox Guest Additions, deletes tool artifacts and truncates system logs (anti-forensic behavior). It is destructive and irreversible; use it only on disposable VMs with a snapshot or export taken beforehand.
