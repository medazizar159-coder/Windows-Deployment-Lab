# Safe change checklist (production IT)

Born from a real incident: Sysprep with *Generalize* was run on a production Domain Controller instead of a test machine. It forced a shutdown and a recovery effort. This checklist exists so it does not happen twice.

## Before any change
- [ ] Is this machine production? (hostname, role, `Get-ADDomainController`)
- [ ] Was the change **tested in the lab VM** and a checkpoint taken?
- [ ] Is there a **verified backup** (System State for DCs)?
- [ ] Did the supervisor approve it, with a rollback plan and a time window?

## Never on a production machine
Sysprep /generalize, image capture, cloning, partition changes, mass GPO links without a pilot OU.

## After the change
- [ ] Verify (dcdiag, repadmin, gpresult, logon test)
- [ ] Document what was done and the result
- [ ] Remove temporary files and accounts
