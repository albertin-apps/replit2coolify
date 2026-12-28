# Recover a builder's Coolify account (2FA reset)

[Deutsch](../de/admin/07-reset-builder-2fa.md) · [Admin checklist](README.md)

Only an authorized administrator should reset 2FA, after confirming the
builder's identity and exact account email through a trusted channel. Never
ask for their password, authenticator secret, one-time code or recovery codes.

1. **Check which Coolify they use.** For Coolify Cloud, contact
   [Coolify support](https://coolify.io/docs/support). The server procedure
   below is only for self-hosted Coolify.
2. **Try recovery without a server change.** If the builder is still signed
   in, have them use **Profile → Two-factor Authentication** to reconfigure
   it. Otherwise, have them check their device clock and try a saved recovery
   code themselves. Confirm they can still use their password or identity
   provider. A reset won't change their password, but it invalidates the old
   authenticator and all recovery codes.
3. **Back up first.** Take a current Coolify instance database backup and
   confirm the off-host `.env` backup is available before touching the
   database. See [Backups](05-operations.md#backups).
4. **Reset the verified account only.** Follow the terminal steps below.
5. **Have the builder re-enroll immediately.** In a new private browser
   window, have them sign in and set up 2FA again under **Profile →
   Two-factor Authentication**, or follow the team's enrollment prompt.
   They should store their new recovery codes securely off the server
   and verify a fresh login. No Coolify restart is needed.

<details>
<summary>⚠️ Verify: self-hosted admin terminal steps</summary>

Check the [official reset procedure](https://coolify.io/docs/core/backup-and-recovery/reset-2fa)
for your version. Run the shell commands over SSH on the host that runs the
Coolify dashboard, not on a separate deployment host. If required, prefix
the Docker commands with `sudo`.

1. Check the container. Continue only if it says `running`.

   ```
   docker inspect --format '{{.State.Status}}' coolify
   ```

2. Start Tinker.

   ```
   docker exec -it coolify php artisan tinker
   ```

3. Enter the next inputs in Tinker, not in the SSH shell. First replace
   `user@example.com` with the verified builder email.
   Confirm that the returned email and ID identify the intended account.
   If it says `Not found` or the account does not match, stop before writing.

   ```
   ($user = App\Models\User::where('email', strtolower('user@example.com'))->first()) ? $user->only(['id', 'email', 'two_factor_confirmed_at']) : 'Not found';
   ```

4. Clear 2FA for that account only. The save must return `true`; otherwise
   stop and investigate.

   ```
   $user->two_factor_secret = null;
   $user->two_factor_recovery_codes = null;
   $user->two_factor_confirmed_at = null;
   $user->save();
   ```

5. Reload the account and check that all three fields are `null` without
   displaying secrets. Continue only if the check returns `true`, then exit.

   ```
   $user->refresh()->two_factor_secret === null && $user->two_factor_recovery_codes === null && $user->two_factor_confirmed_at === null;
   ```

   ```
   exit
   ```

If Tinker reports an unexpected `<`, start a fresh Tinker session and enter
only the statements shown. If the old challenge still appears, recheck
the saved fields and retry in a new private window. For a rejected password,
use the normal password or identity-provider recovery process.

</details>
