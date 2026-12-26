# English lobby button resources

These PNG files replace the Vietnamese text in 62 button and prompt images.
The original image dimensions are retained. The frame and icon artwork remain
in place. Farm animations and button behavior come from the original SWF tags.

The resources are already included in `hall.swf`, `toolbar.swf`, `ddthallicon.swf` and `firstrecharge.swf` under
`Source Flash/FlashSV1/ui/vietnam/swf`.

To edit them, keep each PNG filename and dimensions. Use JPEXS FFDec's
`-importImages infile outfile imagesfolder` command with `hall`, `toolbar`, `ddthallicon` or `firstrecharge`
as the image folder. Keep a backup of the input SWF and inspect the output.
The `ddthallicon` folder contains 50 additional activity and reward labels,
including Events and First Top Up. The generated file can then replace the
corresponding SWF in the client.

The toolbar images cover Feedback, Shortcut, two Guide buttons, Top Up and
Collection. Hall character 277 supplies the Farm button image. Other interface
artwork still needs translation. The activity labels use
English descriptions based on their source names and artwork. Their wording
may need refinement after testing each activity.

Hall images 7 and 10 contain the English local-storage prompt and Allow
button. The prompt is condensed into plain English and retains its original
bounds. Firstrecharge images 89 and 2 contain First Top Up and Claim Reward.

The animated Events overlay in ddthallicon also contains vector artwork.
Shape 199 now uses a copy of shape 198 with its character ID set to 199,
referencing the existing English Events bitmap 197. This reuses an existing
Events icon. Sprite timelines, transforms and click handlers are preserved.
Importing PNGs alone will not recreate this shape change.

The calendar gift button uses the Hall class `asset.sign.signBtnMc` (sprite
276), separate from the activity icon pack. It now displays English Events
artwork through bitmap 339 and shape 340. The gift image reuses existing game
art. Its decorative animation is replaced by a static icon. The class name,
placement, button mode and click handler are retained. Hall 339 can be edited
as a PNG in the patched SWF.

The main waiting-room captions are implemented in ActionScript in
`room.view.RoomRightPropView` and `room.view.roomView.BaseRoomView`. They cover
Room, Carried Items, Battle Items, Start, Ready, Cancel and Invite. The action
captions follow the corresponding buttons' visibility and let clicks pass
through. Rebuild them with `deploy/patch-client.sh`; importing images does not
apply these captions. This batch compiled successfully but still needs a
browser layout review.

Player-slot captions are implemented in `room.view.RoomPlayerItem`. Empty
slots display Open Slot or Closed Slot, with Click to Open, Click to Close or
Click to Join when the slot is interactive. Host and Ready replace the original
status text at the original assets' configured positions. The shared Room Info
heading is implemented in `room.view.smallMapInfoPanel.BaseSmallMapInfoPanel`.
Both classes are included in `deploy/patch-client.sh`. This batch passed class
compilation and SWF structure checks; browser layout review remains pending.

The bot-count control in `room.view.roomView.MatchRoomView` now uses Bots: N.
`worldboss.view.WorldBossAwardOptionLeftView` and `littleGame.view.OptionLeftView`
use Dragon Battle and Chicken Battle titles. `ddt.view.tips.FineSuitTipsSimple`
uses English equipment tiers and bonus stats; M. Resist is abbreviated to fit
the existing two-column tooltip. These classes are included in the client
rebuild script. Compilation passed; browser layout review remains pending.

Match-room settings in `room.view.chooseMap.MatchRoomSetView` now have English
Room Type, Match, Room Name and Password captions. They share the frame's
content coordinates and avoid the name field, password field and checkbox.
`room.view.bigMapInfoPanel.DungeonBigMapInfoPanel` adds Choose Dungeon to the
existing selector button, inheriting its visibility and hover alpha. These
changes translate the controls; any text embedded in downloaded map preview
images is separate. Both classes are listed in the rebuild script and compiled
successfully. Browser layout review remains pending.

`room.view.bigMapInfoPanel.MatchRoomBigMapInfoPanel` now renders English
Freestyle and Guild rule panels, including their hover and selected states,
plus Searching and Chicken Championship instructions. Panel sizes and
positions come from the original assets. The small mode icons retain their
artwork and have English captions synchronized with their frames and
visibility. The search message is shifted slightly to clear the mode caption.
This class is included in the client rebuild script. Compilation and SWF
structure checks passed; browser layout review remains pending.

Map tiles in `room.view.chooseMap.BaseMapItem` now show catalog names over the
preview artwork. `DungeonMapItem` updates the same caption when its dungeon ID
changes. Empty slots hide their name caption, and unknown IDs show Map plus
the ID. Names wrap within an inset panel to keep the selection border visible.
`ChallengeChooseMapView` adds English Room Type, Turn Time and Choose Map
headings and 5/7/10-second button captions. Its selected-map title now comes
from the catalog instead of a downloaded title image. Map preview images
still load normally. All three classes are in the rebuild script and passed
compilation; browser layout review remains pending.

`room.view.smallMapInfoPanel.MissionRoomSmallMapInfoPanel`, also used by
dungeon rooms, now renders English Mode, Dungeon, Difficulty and Level
labels with Easy, Normal, Hard and Heroic values. Its dungeon title comes
from the translated catalog instead of a downloaded title image. The
recommended level range keeps its existing data and field. Details hide
when no dungeon is selected. `room.view.roomView.BaseRoomView` also captions
the spectator section. Both changed classes compiled successfully and are
included in the rebuild script. Browser layout review remains pending.

`room.view.smallMapInfoPanel.MatchRoomSmallMapInfoPanel` now renders the turn
time as 5 sec, 7 sec, 10 sec or 15 sec, following the existing frame values.
The shared helper is also used by the challenge panel's initial time display.
`ChallengeRoomSmallMapInfoPanel` renders its map title from the translated
catalog instead of requesting a title bitmap. Map previews, the settings
button and host controls retain their existing behavior. Both classes are
included in the rebuild script and compiled successfully. Browser layout
review remains pending.

Spectator slots in `room.view.RoomViewerItem` now display Waiting in English.
The original closed-slot icon, slot state handling and portrait controls are
retained. A shared caption hook in `BaseRoomView` adds Swap Team to the
challenge, dungeon and mission room controls. `MatchRoomView` captions its
matchmaking scope as Local or Global and updates the text on the existing
server-confirmed scope event. Existing button icons and actions are retained.
The rebuild script compiles the base class before the room subclasses. All
six changed classes compiled; browser layout review remains pending.

`roomLoading.view.RoomLoadingBattleFieldItem` now captions Battlefield and
uses the English catalog for the map name, including the existing special
map ID for game mode 8. Preview image loading is retained. Results captions
in `game.view.experience.ExpLeftView` cover Team Results, Player, XP and
Merit. `ExpFightExpItem` supplies Battle XP, Bonus XP and Battle Merit headings
for its existing sections. Counters and reward calculations are unchanged.
The rebuild script also corrects earlier class registrations for the event
titles and equipment tooltip. All three changed classes compiled; browser
layout review remains pending.

`game.view.experience.ExpTypeTxt` uses English bitmap-based reward labels in
both inactive and highlighted states. `ExpTotalItem` captions Total, XP and
Merit. The separate power-bonus animation is retained. Reward values and
counting effects keep their existing logic. Both classes compiled; browser
layout review remains pending.

Shared dialog defaults now use OK and Cancel. Additional hardcoded labels
in login, Lucky Star, guild tasks, voting, farm helper durations, chat styles,
VIP durations and player status are English. This batch also covers the
defense-potion placeholder tooltip and title/event placeholders. Eighteen
changed classes compiled. A comparison with the previous sources verified
that this batch changes string literals only. Browser layout review remains
pending.

Shop categories in `shop.view.ShopRightView` now have English top and subcategory
captions, voucher/medal exchange labels and a search-results heading.
`bagAndInfo.bag.BagView` captions Equip, Items and Cards using upright stacked
letters to fit the vertical tabs, plus Keys, Split, Sell, Renew, Sort and
Refine. Captions belong to their controls, following their visibility and
filters and allowing clicks through. Both changed classes compiled. Browser
layout review remains pending.

`shop.view.ShopLeftView` captions the try-on, cart, save-look, gift, purchase,
checkout and color controls. `ShopGoodItem` captions the per-item Gift, Buy
and Claim buttons, following their existing visibility. The inventory
stack-splitting control is labeled Split, matching `BreakGoodsBtn` behavior.
All changed classes compiled; browser layout review remains pending.

The language catalog has 92 revised entries for shop purchases, gifting,
search, inventory splitting, binding, expiry, refining, renewal, megaphones
and renaming. Placeholder sequences, HTML tags and original line endings
were checked during the update. The inventory action source was also cleaned
up for whitespace.

`game.view.card.SmallCardsView` and `LargeCardsView` render English Reward Cards
headings and free/paid flip instructions. Extra-flip confirmation text uses
486 coins normally and 437 for VIP players, verified against
`Game.Logic/Cmd/PaymentTakeCardCommand.cs`. Related card-reward messages were
polished. Both changed classes compiled; browser layout review remains pending.

The friends panel (`im.IMView`) has English Friends, Guild, Social and Players
tabs. `email.view.ReadingView` captions mailbox tabs, attachment controls and
From/To/Subject headings. `WritingView` captions compose fields, return-time
options and COD while leaving checkbox indicators clear. Twenty-one mail
catalog entries were corrected against the client validation conditions,
including the 200-character limit. All three classes compiled; browser
layout review remains pending.

Guild controls in `consortion.view.selfConsortia.BuildingManager`, `MemberList`,
`ChairmanChannelPanel` and `consortion.view.club.ClubView` now have English
captions. They cover donations, buildings, membership actions, leader tools,
member-table headings and application controls. Labels were checked against
the existing click handlers. All four classes compiled; browser layout
review remains pending.

`game.view.experience.ExpResultSeal` uses English Victory, Defeat, 2x XP and
2x Merit panels at the original asset bounds, keeping the existing star
and light effects. `ExpView` captions Your Results while retaining the
original title-frame border and tween. Both classes compiled; browser
layout review remains pending.

Farm controls in `farm.viewx.FarmMainView` now caption Helper, Shop, Plant,
Speed Up and Home. `FarmShopView` has an English title and Seeds/Pet Eggs
tabs, and `FarmShopItem` captions Buy. The Speed Up wording follows the
existing paid growth action. All three classes compiled; browser layout
review remains pending.

Farm and pet catalog cleanup revises 136 entries for pet actions, happiness,
feeding, resetting, adoption, farm-helper settings, harvesting and field
unlocks. The malformed `ddt.farms.refreshPetsLastTimes` entry now has a valid
colon separator and supplies the existing countdown suffix. Placeholder
sequences, HTML tags, list separators and line endings were preserved.

`Database/mariadb/english-messages.sql` installs 53 polished stored-procedure
messages in each database and defaults missing database language settings to
English. It includes the previously absent auction Msg7 variants and guarded
updates for stock guild ranks. Custom rank names are preserved. The migration
is integrated with fresh setup, restored Docker seeds and the restore script.
An isolated MariaDB check verified 106 lookups, language defaults, fallback
keys, custom-rank preservation and repeat application. Live databases were
not modified.
