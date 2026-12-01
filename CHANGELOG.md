# Changelog

## v0.2.0 — 2026-12-01
- New: menus, buttons and chat messages in German on a German client; every other language shows English. The texts sit in `Locales.lua`, so another language is one more block there.

## v0.1.1 — 2026-12-01
- Fixed: the NPstMount macro can be created when you have 18 or more character macros (WoW Forever allows 30).
- Fixed: the note in the AddOns list names the macro NPstMount, not "Mount".

## v0.1.0 — 2026-11-30
- The old "Mount" macro is no longer renamed.
- For WoW Forever only: the TOC lists Interface 16001 (Classic Era's 11509 is gone).
- Sits in the **Neutze's** group and category in the AddOns list, and its page under the one **Neutze's** options entry (Options > AddOns > Neutze's).
- NPstMount looks the mount up by name when you click it. It no longer uses an ID saved in the macro, which could go stale and summon a different mount.
- The mount field is no longer repeated in Pantry's panel. Its page under Neutze's is the place for it.
- The NPstMount macro now shows the mount's own icon instead of "?".
- The character macro is now called **NPstMount** (NP + module code, like the Pantry macros). Your old "Mount" macro is renamed on login and stays on your bars.
- Now requires Neutze's Pantry. The options page moved under Options > AddOns > Neutze's Pantry.

## v0.0.1 — 2026-11-27
- First release: one mount per character, written into the character macro "Mount" (mount / dismount).
- Options panel and /stable; "Use current mount".
- Field at the bottom of /np when Neutze's Pantry is installed.
