# SquidBots Manager

A World of Warcraft 3.3.5 addon for [CoA Bots](https://github.com/Zyth45/mod-playerbots): your bots, without a window in the way. Current version: **3.7.1**, made for CoA Bots 3.7.

A thin bar of buttons, the bots' roles drawn straight onto the party frames you already have, and offers arriving as small toasts. And for those who play their own alts as bots: **My alts**, **teams**, and a **bot sheet** for every one of them (gear in 3D, bags, quests, talents, favourite mount).

Formerly SquidBots Lite: the folder is still `SquidBotsLite` and the command is still `/sbl`.

**Discord:** [SquidBots](https://discord.gg/DTJceaG9Ky), for support and news.

![The SquidBots Manager bar in game](images/bar.png)

## The bar

The **Alts** button opens [My alts](#my-alts); **Bots** asks for bots; **World** opens the [World panel](#world-panel); **Keys** shows or hides the [key spells bar](#key-spells-bar). Seven orders, one click each: **Follow**, **Stay**, **Attack my target**, **Active / Passive**, **Auto pull / No pull**, **Dungeon**, **Regroup**. Dungeon mode keeps bots with you, out of the stuff on the ground, and pulling when you pull. Regroup teleports every bot next to you, for the one stuck behind a wall.

The Active / Passive button shows where the bots stand: a charge arrow and *Active* while they fight, **Zzz** and *Passive* while they hold back. Passive also stops the tank pulling on its own; any order wakes them all.

The **Auto pull** button chooses whether the tank pulls on its own (arrow, *Auto pull*) or waits for you (shield, *No pull*): then it only fights what you or the group attack.

When a bot dies, a **Release** button shows up at the end of the bar: dead bots release their spirit. In a dungeon or a raid they come back to life at the entrance (in a raid, not during a boss fight).

Right-click the bar for profiles: **Farm** (hunt, loot, eat), **Strict follow**, **Dungeon**, plus two submenus:

- **Orders by role**: tank attacks my target, damage attacks my target, healers follow me or stay here, melee back to me, holding fire until the next order.
- **Formation**: close, line, circle, shield around me, arrow, single file.

Shift-drag a button to move the bar.

## Minimap button

A button on the minimap, for those who do not use chat commands. Left-click shows or hides the bar and the addon's windows; right-click opens a menu (the bar, the key spells bar, My alts, World, Quests, Dashboard, Missions, the language). Drag it around the minimap; its place is remembered. Hide it from its menu; `/sbl minimap` brings it back.

## Key bindings

Follow, Stay, Attack, Passive, Dungeon, Regroup and Release can each get a key, as can the key spells bar and its quick actions (Heal please, CC please, Taunt please): Esc > Key Bindings > SquidBots Manager. The keys work with the bar hidden.

## Asking for bots

The **Bots** button asks for a **tank**, a **healer**, **damage**, or all three. It types `lfg bot` in your Zone or Newcomers channel, exactly as you would. Free bots answer with an offer, shown as a toast above the bar with an **Invite** button. **Complete my group** asks for the missing roles at once and adds an **Invite all** button. A bot of your guild has a small tabard left of Invite, the same tabard the server puts in its whisper.

The same menu builds a **raid of 10 or 25 bots** in one click (`.playerbots coa raid`, CoA Bots 1.7 or later): tanks, healers and damage dealers, every bot with its role in the raid panel. Players can build one every 30 minutes, up to 5 raids of bots at a time on the realm; the server answers in chat.

GMs can switch to `.playerbots coa` with `/sbl gm` and skip the channel. GM mode also adds **Regear level 60+ bots** to the menu.

## My alts

The **Alts** button on the bar (or **Bots > My alts**, or `/sbl alts`) lists the other characters of your account, logged-in ones first, each with its level, class, specialization and an XP bar; hover a name for its gold and XP. **Log in** brings one online as a bot of yours, and it joins your group; **Summon** brings it next to you, since it logs in where it logged out; **Sheet** opens its bot sheet; **Log out** sends it home. The list comes from `.playerbots bot list`, and the buttons type `.playerbots bot add` / `remove`, as you could yourself.

- **Sort** (bottom right): logged in first, name, last played, team or level. With the Team sort, each alt shows up to three of its teams; its tooltip lists them all.
- **Hide**: right-click an alt to hide it from the list, or hide every alt of a linked account from the Accounts menu. Sort > Show hidden alts brings them back. Nothing is deleted on the server.
- **Teams**: save your group, or the logged-in alts, under a name, then log the whole team in or out in one click (one a second; a sixth member turns the party into a raid). **Log in my group's bots** logs in every offline alt of your group or raid. Each team can be edited (click or drag alts in and out, drag a member up or down for the login order, rename it) or duplicated.
- **Accounts**: link another account with its security key (`.playerbots account setKey` on that account, then Link an account here) and log all its characters in as bots.
- **Dashboard** (`/sbl dashboard`), **Missions** (`/sbl missions`: send a logged-in alt gathering on its own) and **Quests** (`/sbl quests`: one row per quest, one column for you and each alt of your group, with share, abandon and turn in).

With `CoA.CollectionsForBots = 1` on the server, alts keep their look: wardrobe, outfits, vanity and mounts.

![My alts](images/my-alts.png)

## Bot sheet

Opened from **Sheet** in My alts, a bot's role icon menu, or `/sbl bot <name>`:

![The bot sheet: gear, with the bot in 3D](images/bot-sheet-gear.png)

- **Gear**: the bot in 3D (drag to turn it), every piece with its tooltip, the average item level, Best gear; right-click a piece to take it off.
- **Bags**: click an item for Give it to me (a trade opens with it), Equip, Use, Sell, Put in the bank; drop an item from your bags on the sheet to give it; Sell grey items; the **Bank** view when the bot stands by a banker. Trading with one of your bots opens its sheet on its bags (`/sbl sheettrade off` to stop).
- **Quests**: its quest log with tooltips; right-click a quest to abandon it.
- **Talents**: the talents and paid abilities it learnt, points spent and left; for your alts, **Choose talents** adds ranks with + and -, follows the prerequisites, and learns them on **Save**. Random bots keep their community build (Reset to the build).
- **Mounts**: every mount it knows; click one to make it its favourite, ground or flying.
- **Info**: its stats, and Follow, Stay, Summon, Open trade, Log out.

<img src="images/bot-sheet-talents.png" alt="Talents" height="300"> <img src="images/bot-sheet-mounts.png" alt="Mounts" height="300">

Mounts and talents need CoA Bots 2.1 on the server. Everything goes through chat commands a player can send to their own bots (`c`, `t`, `e`, `ue`, `bank`, `quests all`, `drop`, `talents ?`, `talents options`, `talents learn`, `mount ?`, `mount <spell>`); `/sbl sheetdebug` shows them and the answers.

## On your party frames

Each bot gets a role icon on its frame. Click it for that bot alone: come to me, stay here, attack my target, stats, best gear, remove from group. A tank adds auto pull on or off; a healer adds **Heal only me** (for a duo) and **Heal the whole group**.

A bot you invited by hand, not through `lfg bot`, is asked `co ?` once to learn its role; the question and its answer stay out of your chat. Only members known as bots are asked (a bot answer, the "Bot" surname, an alt of yours), never a real player; `/sbl roles off` turns it off. The frames also show **Low mana**, **Pulling** and **Rez** without a word of chat.

## World panel

The **World** button (or `/sbl world`), with a CoA Bots 3.0 server or later:

- **Guild**: order an item from the guild, browse the catalogue by category (Trade goods, Consumables, Equipment by slot, Other), and follow each order: served from the guild bank, sent free, crafted or bought at the auction house cash on delivery, or why nobody could serve it.
- **Artisans**: the realm's bot artisans and their recipes, a quote, then the order through to your cash-on-delivery mail.
- **Events**: invasions, gold rushes and capital raids with their countdown, and the latest server firsts.

## Key spells bar

The **Keys** button (or `/sbl keys`): **Heal please**, **CC please** and **Taunt please**, one click or one key each; the bar says which bot acted and with which spell, or why none could. Right-click Keys to switch to the full bar: each bot's big cooldowns (Bloodlust and the like, external saves, a battle res), cast when you click them.

## Version check

At login the server names its CoA Bots version. When the server is ahead of the version the addon was made for, the addon says in chat that a new version is out. Only the first two numbers count: a 3.4 addon is fine on a 3.4.1 server.

## Commands

```
/sbl                 show or hide the bar
/sbl show | hide     show or hide it, said outright
/sbl scale <0.5-2>   bar size (1 = normal; /sbl scale alone says the current one)
/sbl lang fr | en    French or English
/sbl channel <name>  ask in a different channel (a name, not a number)
/sbl alts            your other characters, played as bots
/sbl dashboard       the alts dashboard
/sbl quests          the quests of your group, one column per alt
/sbl spec            the specializations of your group
/sbl keys            the key spells bar
/sbl missions        send your logged-in alts gathering on their own
/sbl world           the World panel (guild, artisans, events)
/sbl dc              the Dungeon clear panel
/sbl bot <name>      the bot sheet of a bot of your group (or of your target)
/sbl icons           the bag icons next to your alts on the group frames
/sbl raidframes on | off  role icons on raid-style party frames
/sbl sheettrade on | off  a trade with one of your bots opens its sheet
/sbl roles on | off  ask bots of unknown role for it
/sbl questask on | off | always  ask whether your alts take the quest you accept
/sbl minimap         show or hide the minimap button
/sbl gm              GM mode
/sbl reset           put the bar back in the middle
```

Ctrl + mouse wheel over the bar also resizes it. The bar's size, place and shown/hidden state are kept per character; the language, channel and other choices stay account-wide.

## Install

The SquidBots launcher installs it and keeps it up to date. To install it by hand, take the zip of the [latest release](https://github.com/Zyth45/squidbots-addon/releases/latest), replace your `Interface/AddOns/SquidBotsLite` folder with the one inside, then `/reload`.

Questions, bugs, ideas: the [SquidBots Discord](https://discord.gg/DTJceaG9Ky).

Everything it sends is a chat command mod-playerbots already understands: it never asks the server for anything a player could not type.

## Changes

**3.7.1** (2026-12-29, for CoA Bots 3.7)
- Artisans tab: the **Profession** button lists the professions again. It opened the menu of the Guild catalogue (#5).
- Artisans tab: the **Search a recipe** box keeps the cursor when you click it, and the recipes are filtered while you type (#6).

**3.7.0** (2026-12-27, for CoA Bots 3.7)
- **Stat weights** (bot sheet, Info tab, or `/sbl weights <name>`): see how much your alt values each stat for its specialization, set any of them, give one or all back. Your own alts only; the alt keeps what it wears until its next loot, or Best gear. Needs CoA Bots 3.7.
- **Fast pull mode** (Dungeon clear panel): runs straight into every pack and hardly stops for mana, for a group that outgears the dungeon. Needs CoA Bots 3.7.
- **Key bindings to recruit**: ask for a tank, a healer or damage (Esc > Key Bindings > SquidBots Manager; no key is set by default).
- Asking for bots: one ask every 2 seconds at most, for the menu, the keys, Complete my group and the classes together, so repeated clicks no longer fill the public channel.
- **Your guild's bots first** in the offers, and picked first by Invite all.
- **First steps**: three short bubbles by the bar on a new install, once. `/sbl tips` shows them again.
- **Complete my group** (Bots menu): one click asks only for the roles missing in your group of 5, then **Invite all** above the offers takes just the bots you need. A member whose role is unknown is named, and counted as damage.
- Bot sheet: Destroy, Best gear, Abandon quest and Automatic talents go to the bot named in the question, even if another sheet opened before you clicked Yes.
- Chat: only the answers the addon asked for are hidden; anything else a bot says right after an automatic question shows again.
- Raids: the grouped "Following" / "Staying"... line works in every language the bots speak.
- Raids: the Specializations panel lists every member of the raid (10 rows, then it scrolls).
- Passive and Auto pull are remembered over a /reload, and forgotten when the group is gone.
- A bot that joins just after another is recognised without waiting for the next group change, and a lost role answer is asked once more.
- A bar hidden with /sbl hide hides again once the last offer is gone.
- World panel: a request without an answer is sent once more (never an order), and "Not on this realm" is no longer said for a feature that worked before.
- Dungeon clear is found whatever the realm's language and with a dead tank, and the answer to Start is never hidden.
- Dungeon clear: **Pause** only pauses and **Resume** only resumes, so a click on Pause no longer sets off a clear that had just paused by itself. A Resume the tank refuses is said in the chat.
- Dungeon clear: after a /reload in the middle of a clear, its line under the bar and its panel show the state again at once.
- Dungeon clear: a dungeon the realm does not open to it is said once, to every player of the group, not only to the bot's master.
- Release: the tooltip says where the bots come back to life in a dungeon.
- Known limit: 5 seconds after you click Resume, the addon tells you if Dungeon clear is still paused. That line can show by mistake if your latency is above 5 seconds, and can be missing if a bot of your group sends you a system message in the meantime.
- Known limit: the lines Dungeon Clear writes (why it stopped, what to do) come from the server, not from the addon: some can stay in English in the French addon. The addon itself is in English and French only.
- "What is this bot doing?" shows on bots only, and its command is no longer said aloud on an older realm.

**3.5.1** (2026-12-23, for CoA Bots 3.5.0 and later)
- Offers: a bot of your guild has a small tabard left of the Invite button (tooltip "A bot of your guild"), on every realm. It says what the server's tabard in the whisper says; the guild roster says it too.

**3.5.0** (2026-12-13, for CoA Bots 3.5.0)
- Version aligned with CoA Bots 3.5.0 (no functional change).

**3.1.4.1** (2026-11-17, for CoA Bots 3.1.4; requested by a player)
- My alts: **Log in my group's bots**; **Sort** by logged in first, name, last played, team or level (up to three teams on each alt); **hide** alts or every alt of a linked account (nothing deleted on the server).
- Teams: **Edit** (click or drag alts in and out, drag for the login order, rename), **Duplicate**, **New team**.
- The logged-in count of My alts is no longer hidden under the icons.

**3.1.4** (2026-11-17, for CoA Bots 3.1.4)
- **Minimap button** (issue #4): show or hide the bar and windows, a menu on right-click, drag it around.
- Guild orders: an order served in several ways is one line ("12 of 20: guild bank 5, bags 2, AH 5"), yellow until complete; when nobody could serve it, the line says why.
- Guild catalogue by category (Trade goods, Consumables, Equipment by slot, Other).
- On a server without Dungeon Clear, the Dungeon button says so and gives the SquidBots dungeon mode.

**3.1.3** (2026-11-15, for CoA Bots 3.1.3)
- **Keys** button: Heal please, CC please, Taunt please, and a full bar of each bot's big cooldowns; two sizes, both remembered.
- **Quests** tab for your group (`/sbl quests`): progress per alt, share, abandon, everyone turns in.
- Guild catalogue Refresh button; guild orders say why nobody could serve them.
- Safer: addon messages only from your group, no bot orders to the players of your group, dot commands never said aloud.

**3.1.1** (2026-11-14, for CoA Bots 3.1.1)
- **Key spells bar** (`/sbl keys`): each bot's big cooldowns, click to cast, cooldown sweeps, right-click to keep a spell for your clicks only.

**3.1** (2026-11-14, for CoA Bots 3.1)
- Compare an item with the bot's gear in its tooltip, the alt's own verdict and upgrade arrows; its four bags; sell or destroy by quality; select several items at once; a scrolling Bags tab; up to 150 recipes per artisan with a search box.

**3.0** (2026-11-12, for CoA Bots 3.0)
- **World** button on the bar (or /sbl world): Guild (order an item for yourself, follow each order: sent free, crafted or bought at the AH cash on delivery, refused and why; gear gifts received), Artisans (bot artisans, their recipes, a quote, then the order; your cash-on-delivery mails), Events (invasions and gold rushes with their countdown, the last server firsts). Needs CoA Bots 3.0 with each feature and its .Addon option on; otherwise the tab says so.
- **Bot soul**: a bot's archetype and traits in its icon's tooltip and on its sheet's Info tab (CoA Bots 3.0, CoaSoul.Addon).
- **Group frames**: a small bag icon next to each of your alts opens its bags. /sbl icons off hides them.
- **Pets** tab on the bot sheet (between Mounts and Info): the alt's companions by use (loot, quests, class trainer, professions: Lootbot 3000, Kleptomanic Demon, Wondrous Wisdomball, the Books of Ascension and Conquest, Book of Artisans). One favourite per use, that the alt summons by itself when needed; Use calls one now, Dismiss sends it away. Needs CoA Bots 3.0.
- **Bots without the "Bot" surname**: the addon asks the server which members of the group are bots (an unseen addon message), so roles, sheets and the alts cleanup keep working when the realm gives random bots no surname or a common one (`AiPlayerbot.CoaBotSurname` 0 or 2). An older realm: the " Bot" surname still tells. Nothing is ever whispered to a real player.
- **LFG**: not in the Zone or Newcomers channel, the addon joins Newcomers (or your /sbl channel) and sends the ask, instead of stopping.

**2.9.5** (2026-11-08, for CoA Bots 2.9.5)
- **LFG specific bot** (Recruit menu): pick a class, then a role it can play (tank, heal, damage), and the addon asks "lfg bot <class> <role>" in the usual channel. Up to 2 bots answer, and each class can be asked once a minute (once it got an offer; the realm sets the delay): only that class greys out with its seconds left, every other class stays available, so a whole group takes a minute. Needs CoA Bots 2.9.5.
- **Start event** (Main Tank bar): when Dungeon clear has a boss event ready (doors, gongs, waves) while you are the main tank, a button under the clear's line says "Start event: <name>". One click and the clear plays it ("dc go" in the group chat); it greys out while the event runs and goes away when it ends or is cancelled. Needs CoA Bots 2.9.5.
- **Loot pet** (bot sheet, Mounts tab > Loot pet): the companion your alt summons out of combat, picked like the favourite mount. The list shows Lootbot 3000 and the Kleptomanic Demon, which loot by themselves; with the Loot-Transfigurator appearance any companion loots: shift-click one into the box (or type its spell id) and press Enter. Automatic choice or No pet. Needs CoA Bots 2.9.5 with AiPlayerbot.AltLootCompanion = 1.
- **Alts bar**: random bots of a raid no longer show among your alts. A team saved from a group could hold random bots, and logging it in made them alts for ever: teams now save and log in only your alts, and one check against the server's character list (a few seconds after login) removes the wrong names already kept. An alt online in your group at that moment comes back once it is seen offline or you log it in again.
- **Alts Dashboard**: shows only your alts. Random bots of past raids kept as alts by 2.9.4 and older (with their gold, professions and to-dos) are removed at login, with what the dashboard and the missions kept for them.
- Main Tank bar: with CoA Bots 2.9.5 the bots' answer has an end, so an off-tank that left goes at once and "no bot can tank" is no longer mixed up with "no answer yet".

**2.9.4** (2026-11-06, for CoA Bots 2.9.4)
- **Main Tank bar** (Dungeon clear panel > Main Tank, or a key binding): in a raid you tank the boss and lead up to two off-tank bots. Per bot: off-tank on my target (the server marks it with an icon), taunt (with its cooldown shown), swap, placement (it comes where you stand), clear, and a tank / damage switch out of combat. A line shows what each one holds. The bar is Main tank: the panel's Main Tank button closes the panel and opens the bar, you are the main tank (a running Dungeon clear stops, you lead); Leave Tank on the bar turns it off and brings the panel back. The bar shows the clear's next boss and the bosses killed (n/N). Dungeon clear started: the bar closes. Key bindings for the bar and off-tank 1 (on my target, taunt, swap, placement), off-tank 2 optional. Needs CoA Bots 2.9.4: on an older realm the bar greys out and says so.
- **Dungeon clear panel opens by itself** once when you enter a dungeon or a raid (after the fight if you are in one), to remind you it is there. Not in battlegrounds or arenas, not again after a reload or a run back from the graveyard. A box in the panel turns it off.
- **Faster**: logging an alt in or out (My alts) shows at once, confirmed by the server's answer instead of a fixed 3 s wait; an item sold, destroyed, deposited or withdrawn on the bot sheet leaves the list at once (a sale the bot cannot make puts it back); the sheet asks its lists again as soon as the server allows, and a Refresh clicked too soon waits its turn instead of being lost. With CoA Bots 2.9.4, alts say when they log in or out, and the bag list ends with "Items: N" so it no longer waits for the bot to go quiet.
- Main Tank bar: key bindings work with the bar closed or never opened; the bar only asks bots, never players. Fear, stun or charm no longer close it nor the Dungeon clear panel (the bar closes with its X or its key).
- **Main Tank button on the bar** (right, next to Bots, shown in a raid of more than 5): one click and you are the main tank: the off-tank bar opens, Main tank on (a running Dungeon clear stops); your bots keep their boss strategies. Lit while the bar is open; click again to Leave Tank.
- Main Tank bar: the off-tanks are the realm's tanks first; in a big fight a lost answer no longer empties the list (another bot is asked). The Dungeon clear panel opens again when you go back into an instance you left alive.
- Main Tank bar: Swap on the target your off-tank already holds gives it back to you; leaving the bar ends the off-tanks' placement; after a reload the realm's Main tank flag follows the closed bar.
- **Mount search** (bot sheet, Mounts tab): a box above the list filters the mounts by name as you type, handy with a large collection. Escape clears it.

**2.9.3** (2026-11-04, for CoA Bots 2.9.3)
- **Raid 15 (Manastorm)**: new button in the Bots menu, next to Raid 10 and Raid 25. It sends `.playerbots coa raid 15`; the server picks the group (1 tank, 2 healers, counting your own role).
- **Your alts take this quest too?**: when you accept a quest with the game's button and alts are in your group, a popup asks whether they take it too (Yes, No, Always). Their answers come back as one line in the chat. `/sbl questask on|off|always` changes it.
- **Link in chat** (bot sheet item menu, and shift-click on items, gear, quests and spells): the chat now opens with the link when no chat box is open.

**2.8.2**
- **Missions** (My alts > Missions, or `/sbl missions`; CoA Bots 2.8.2): send a logged-in alt gathering on its own for 30, 60 or 120 minutes, up to 4 alts at a time (3 before CoA Bots 2.8.4). Each card shows small icons for what that alt can do (mining, herbalism, and from CoA Bots 2.8.4 skinning, fishing, and cloth for everyone), the suggested one framed; one greyed out tells why (no pick, no knife, no pole). Pick, pick a length, **Send**. **Order** opens a small window: suggestions for the activity and the alt's level, a search field over the classic materials, a quantity, or an item dropped from your bags. It leaves the group, gathers, and mails you what it found. The panel shows each alt's state live (on the way, gathering, mailing), its zone, the minutes left, the items gathered and its deaths, with a **Recall** button; a message tells you when the mail has arrived. Through what you can whisper to your own alt: `mission gather [minutes] [mining|herbalism]`, `mission status`, `mission stop`.
- Missions panel: a card per alt with its class icon, a coloured state (free, on a mission, done), the phase icon, a time bar with the time it comes back, the items gathered and the items an hour, deaths only once it died; **Same again** first in the Send menu; a **Watch** eye (the camera follows the alt, same continent, `mission watch` / `mission unwatch`) with a Back to me bar. An **Order** button asks a free alt for a given ore or herb (`mission order <item> [count]`, from a short list or an item dropped from the bags); the order shows on its card. A line over the bar tells how many alts are out; it comes back after a reload.
- My alts: cards with class icons (CoA classes included), icon buttons with tooltips, the mission in short on the alt's line, the window as tall as the list. Flat buttons on every panel; bot sheet tabs with icons, items with one border in their quality colour; a silent first question is asked again once.

**2.8**
- **Dungeon clear** on realms with mod-dungeon-clear: the bar's **Dungeon** button (or `/sbl dc`) opens its panel: the run's state and why it waits, On / Off / Pause / Skip, the pull mode (Dynamic, Leeroy, Advanced) and the dungeon's bosses with their state and a **Go** button, through the player's own `.dc` commands. A line under the bar shows what the tank is doing, and its messages show in the chat. Where the module is off, the panel says so; without the module, Dungeon keeps its dungeon mode, which also stays in the panel and in the bar's right-click menu.
- While a clear runs, the **Auto pull** button is greyed out: the clear chooses the pulls, and the tank's auto pull comes back when it stops.

**2.6.1**
- Wildcard realms: the lfg bot offers of Heroes ("DPS Hero Level 1 ... ready to go!") show their offer window again.
- Role icons stay off nameplates: no more "SetFrameStrata(): Unknown frame strata" error with enemy or friendly
  nameplates shown.

**2.6**
- Warcraft Reborn realms: bots of the WotLK classes (Warrior to Druid) count as bots. Their **Specialization** menu and the Specializations panel show the three classic trees of their class (English or French names) and switch them with `wcr spec 0|1|2`; the current tree is asked with `wcr`, both kept out of the chat. Role icons, Balance the group and the lfg bot offers (class and tree named in the offer) work for them too. CoA realms are unchanged.
- In a raid, bots outside your own subgroup are recognised too: no more "talents spec list" answers flooding the chat, and **My alts** no longer lists the raid's random bots.
- Role icons no longer land on nameplates: they go on the frames of the group alone. This ends the `SetFrameStrata(): Unknown frame strata: UNKNOWN` error on interfaces whose nameplates carry a health bar of their own.

**2.5**
- Ascension's raid-style party frames get the role icons, the bot menu and the alerts too (`/sbl raidframes off` to stop).
- Role icons cut cleanly from Ascension's role texture (no more edge of the next icon).
- **Bots > Take my quests**: every bot next to the quest giver takes your quests, alts included (`accept *`).
- A bot joining from the dungeon finder or a loading screen gets its role icon too (its late answer used to show in
  your chat and leave a "?"); an unknown role is asked again after 30 seconds.

**2.4**
- Ask for all three: up to 8 offers above the bar, and when there are too many, a damage offer goes first, so the tanks and healers stay (the tanks used to vanish).

**2.3**
- New **Auto pull** button on the bar: the tank pulls on its own, or waits (No pull, shield icon) and only fights what you or the group attack (`@tank nc +coa auto pull` / `@tank nc -coa auto pull`). The choice comes back after Passive, and a tank joining later gets it too. A key binding toggles it.

**2.2**
- A bot's menu: **Give me the lead** (the bot leads) or **Make it the leader** (you lead); a tank can **mark its target** with a skull (`rti skull`, `co +mark rti`).
- **Learn from my target (trainer)**: the whole group, or one bot, learns all a class or profession trainer teaches it (`trainer learn`).
- **Gathering**: skill-ups only (CoA Bots 2.2 default) or everything, for the whole group (Bots > Gathering) or one bot (`nc +gather all` / `nc -gather all`).
- Characters of linked accounts stay in My alts once logged in from here.

**2.1**
- **Alts** button on the bar; My alts shows each alt's level, class, specialization and XP, logged-in alts first, and scrolls for a raid of alts.
- **Teams** of alts (log a saved group in or out at once) and linked **Accounts**.
- **Bot sheet**: gear with the bot in 3D and its item level, bags and bank (give, equip, use, sell, drag and drop), quests (abandon), talents (see them, and choose your alts' talents rank by rank, prerequisites followed), favourite mount, stats.
- Menus close a second after the mouse leaves them.

**2.0**
- Same number as CoA Bots 2.0: a 1.9.x addon on a 2.0 server says a new version is out.
- Bar size: `/sbl scale 0.5` to `2`, or Ctrl + mouse wheel over the bar (issue #1).
- `/sbl show` and `/sbl hide`, beside `/sbl` which still switches.
- Size, place and shown/hidden are now saved per character (`SquidBotsLiteCharDB`); each character starts from the account-wide place of 1.9.

**1.9.2**
- Automatic roles ask only members known as bots: real players of the group no longer get the `co ?` whisper (PTR report).
- The addon says in chat when the server's CoA Bots is newer than itself.

**1.9.1**
- Fixed: the party frame's own role icon no longer peeks out under SquidBots' role icon (#5439).

**1.9**
- **Specialization** submenu in each bot's menu: Tank, Healer or Damage in one click, or pick a specialization from its list.
- **Bots > Specializations** (`/sbl spec`, or a key binding): the whole group at a glance, and **Balance the group** (one tank, one healer, your own role counted, everyone else damage).
- A bot gets back the specialization it last played in a role, and the bar's state after a switch.
- Panels with a plain dark background.

**1.8** (from now on, the same number as CoA Bots)
- **My alts** panel (Bots menu, `/sbl alts`): log your other characters in or out as bots, and summon them.

**1.6**
- Bots menu: **Raid of 10 bots** and **Raid of 25 bots** (needs CoA Bots 1.7 on the server).
- GM mode: **Regear level 60+ bots**.
- Offers from `lfg bot` now last 2 minutes instead of 5.

**1.5.2**
- Fixed: a Lua error when a bot lay dead out of range or on a flight path ("bad argument #2 to 'insert'").

**1.5.1**
- Fixed: role badges for bots whose name holds a space ("Name Bot", the default since CoA Bots 1.5).

**1.5**
- Regroup button (`summon`): every bot teleports next to you.
- Release button, shown only while a bot lies dead.
- Right-click menu: orders by role (`@tank`, `@dps`, `@heal`, `@melee`) and formations.
- Bot menu: stats and best gear for every bot; *Heal only me* and *Heal the whole group* for healers.
- Roles of bots invited by hand, learnt quietly with `co ?` (`/sbl roles off` to stop).
- Key bindings for the seven orders.
- The Active / Passive button shows the bots' state, and Passive stops the tank's auto pull: a passive tank used to pull a pack, then stand there.
- Fixed: any order now wakes passive bots (Attack was ignored), and the Dungeon button follows the profiles menu.

**1.4**
- First public release.

## Related

- [mod-playerbots, CoA Bots branch](https://github.com/Zyth45/mod-playerbots)
- [SquidBots dashboard](https://github.com/Zyth45/squidbots-dashboard)
- [SquidBots Discord](https://discord.gg/DTJceaG9Ky): support and news

## License

GPL-2.0, see [LICENSE](LICENSE).
