# Provisioneds

## Category
Web

## Summary
The challenge packages Joomla 6.1.2 with a custom system plugin named `gatehouse`. The Dockerfile installs a SUID helper at `/readflag`, owned by root, which prints `/root/flag.txt`; therefore the web objective is code execution as the web user, not direct file read as root.

The vulnerability is an unauthenticated administrator import route that passes attacker-controlled POST data into PHP `unserialize()`. The custom route is reachable at `/administrator/index.php?option=com_provision&view=dispatch&task=ledger.import`; if the request contains a non-empty `ledger` parameter, `Gatehouse::onAfterRoute()` calls `GatehouseRepository::importMonthlyLedger()`, where line 63 executes `@unserialize($ledger)`.

Joomla 6.1.2 still provides a usable POP chain with `Joomla\CMS\Log\Logger\FormattedtextLogger`, `Joomla\CMS\Log\LogEntry`, and `Joomla\CMS\User\User`. The payload uses PHP references so `FormattedtextLogger::__wakeup()` initially accepts the object, then `User::__wakeup()` flips the shared logger state before destruction. When the logger destructor runs, it flushes a deferred log entry containing PHP code into `/var/www/html/p.php`. Requesting that shell with `x=/readflag` returns the flag.

## Challenge Files
- `Dockerfile` — confirms Joomla 6.1.2 and the SUID `/readflag` helper.
- `readflag.c` — calls `setuid(0)` and prints `/root/flag.txt`.
- `plugin/src/Extension/Gatehouse.php` — exposes the administrator import route.
- `plugin/src/Workflow/GatehouseRepository.php` — contains the `@unserialize($ledger)` sink.
- `solve.py` — builds and sends the serialized Joomla POP payload.

## Steps
1. **Find the route.** `Gatehouse::isAdminImportContext()` checks for administrator context with `option=com_provision`, `view=dispatch`, and `task=ledger.import`. `onAfterRoute()` reads the raw `ledger` parameter and does not require a Joomla login before passing it into the repository.

2. **Confirm the sink.** `GatehouseRepository::importMonthlyLedger()` rejects empty input, but otherwise immediately calls `@unserialize($ledger)` and only checks whether the returned value is an array. That means object wakeup/destruct methods run before the application can reject malformed monthly ledger data.

3. **Build the POP chain.** The serialized top-level value is an array with two objects:
   - `FormattedtextLogger`, configured with format `{MESSAGE}`, path `/var/www/html/p.php`, and one deferred `LogEntry`.
   - `User`, whose `guest` and `groups` fields reference the logger's `defer` and `deferredEntries` fields.

4. **Use reference timing.** The logger's `defer` property is serialized as `NULL`, so the logger wakeup check sees a false-like value. Later, `User::__wakeup()` sets the referenced `guest` value to `1`; because it is the same zval, the logger's `defer` value is now true when the object is destructed.

5. **Write the shell.** The deferred log entry's `message` is `<?php system($_GET["x"]??"/readflag"); ?>`. Since the logger format is `{MESSAGE}`, the destructor writes the PHP code directly to `/var/www/html/p.php`.

6. **Execute the helper.** The Dockerfile compiles `/readflag`, sets owner `root:root`, and applies mode `4755`. Calling `/p.php?x=/readflag` runs the helper and prints the protected flag.

## Reproduce
```bash
cd "/home/kali/Documents/CNCC-2026/HTB_CTF/Web/Provisioneds/Provisioneds/challenge"
python3 -m py_compile solve.py
python3 solve.py --target http://TARGET:PORT/
```

The solver prints the import endpoint, the shell endpoint, the HTTP response codes, and the extracted flag. A successful run ends with:

```text
[+] FLAG: HTB{...}
```

## Flag
```text
HTB{j00mla_g4dg3t_ch41n_4r3_fun_r1ght?_b51cbb149c24974f7ab499f6a0e4e849}
```
