# English localization handoff

Work in `/home/charles/dev/DDTank41-Linux-English` on `english-localization`.
The SSH origin is `git@github.com:fishn05/DDTank41-Linux-English.git`.
Keep changes in small commits and keep checks brief, as requested.

## Current state

Recent committed batches cover room controls and map captions, battle loading
and results, reward cards, shop and inventory controls, friends and mail,
guild controls, farm controls, and catalog wording for these screens.
The patched client is committed as `Source Flash/FlashSV1/2.png`.
Changed ActionScript classes are registered in `deploy/patch-client.sh`.
See `deploy/english-ui/README.md` for details of each batch.

The latest database change is `Database/mariadb/english-messages.sql`.
It installs 53 stored-procedure translations per database, defaults missing
language settings to English, and translates only stock guild-rank names.
Setup and restore scripts include it. An isolated MariaDB check passed for
106 lookups, repeated application, and preservation of custom rank names.
This migration has NOT been applied to the running game databases.
The README includes the command for applying all English migrations.

Client class compilation and SWF length/compression checks passed.
Recent caption batches still need browser layout review. Do not claim that
those layouts or full gameplay have been verified. The resource cache is
ignored by Git and must be kept separately when moving the deployment.

## Next work

- Review accumulated captions for overlap, clipping, and selected/disabled
  states during a brief UI pass before adding many more overlays.
- Polish the guild language catalog. Several load errors, rank-management
  prompts, and upgrade messages still have awkward machine translations.
  `JobManageItem.as` confirms that rank names must be nonempty and unique.
  `ConsortionQuitFrame.as` requires the literal word `quit`; any revised
  confirmation instructions must retain that token.
- Continue remaining pet advancement, activity, tutorial, and specialty-screen
  artwork/text. The separate power-bonus animation is still untranslated.
- Audit remaining hardcoded display strings. Some Vietnamese honor strings in
  `game/objects/GameLiving.as` are lookup comparisons for title artwork, so
  changing those literals alone would break matching existing titles.

Do not push or restart the running servers without a new instruction; the
user is handling the push for this checkpoint.
