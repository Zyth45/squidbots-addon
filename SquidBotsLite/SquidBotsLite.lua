-- SquidBots Manager: the minimal take. No window: a thin bar of orders (a Release button joins it while
-- a bot lies dead) and "Bots" to recruit, the bots' roles and alerts drawn on the game's own party
-- frames, and the offers bots whisper as small toasts above the bar, each with an Invite button.

SquidBotsLiteDB = SquidBotsLiteDB or {}

local STRINGS = {
	en = {
		FOLLOW = "Follow", STAY = "Stay", ATTACK = "Target", PASSIVE = "Passive", ACTIVE = "Active", DUNGEON = "Dungeon", ALTS_BAR = "Alts", RECRUIT = "Bots",
		TIP_FOLLOW = "Bots follow you.", TIP_STAY = "Bots stay where they are.", TIP_ATTACK = "Target: your bots attack your target. Only the tank first: the \"Tank pulls my target\" key binding, or right click > Orders by role.",
		TIP_ACTIVE = "Active: bots fight normally. Click to make them passive: no fights, and the tank stops pulling on its own.",
		TIP_PASSIVE = "Bots are passive: no fights, no auto pull. Click, or give any order, to wake them.",
		TOGGLE_PASSIVE = "Passive / Active", BIND_TANKPULL = "Tank pulls my target", BIND_RECALL = "Recall all alts from missions",
		KEY = "Shortcut: %s", NO_KEY = "Shortcut: none yet (Esc > Key Bindings > SquidBots Manager).",
		PULL_ON = "Auto pull", PULL_OFF = "No pull", TOGGLE_PULL = "Tank auto pull on / off",
		RAIDFRAMES_ON = "Role icons and bot menus on the raid-style frames: on.",
		WORLD_BAR = "World", TIP_WORLD = "Guild orders, bot artisans and the world's events (invasions, rushes, server firsts).",
		TIP_BAG_ICON = "Click: its bags.", TIP_SHEET_ICON = "Click: its sheet (gear, spec, soul).",
		TIP_SHEET_ICON_RO = "Click: its sheet, read only (not one of your characters).",
		ICONS_ON = "Bag icons on the group frames: on.", ICONS_OFF = "Bag icons on the group frames: off.",
		RAIDFRAMES_OFF = "Role icons and bot menus on the raid-style frames: off.",
		TIP_PULL_ON = "Auto pull: the tank engages nearby monsters on its own. Click so it waits: it only fights what you or the group attack.",
		TIP_PULL_OFF = "The tank does not pull on its own: you choose the fights. Click to let it pull again.",
		TIP_PULL_DC = "Dungeon clear is running: it chooses the pulls (pull mode in its panel). Auto pull comes back when the clear stops.",
		TIP_DUNGEON = "Dungeon mode: bots stick to you, avoid ground effects, engage with you.",
		MAINTANK_BAR = "Main Tank", TIP_MAINTANK = "You tank: the off-tank bar opens, Main tank on (a running Dungeon clear stops). Your bots keep their boss strategies. Click again: Leave Tank.",
		TIP_MAINTANK_SOLO = "Join a group first.",
		TIP_RECRUIT = "Ask for a tank, a healer or damage. Offers pop up above this bar.",
		KEYS_BAR = "Keys", TIP_KEYS = "Shows or hides the key spells bar: Heal please, CC please, Taunt please, and in full size each bot's big cooldowns.",
		TIP_KEYS_MODE = "Right-click: small or full size.",
		TIP_ALTS = "Your other characters: log them in as bots, summon them, open their sheet (gear, bags, quests, mounts).",
		TIP_MOVE = "Shift-drag to move the bar, Ctrl + mouse wheel to resize it.",
		TIP_PROFILES = "Right click: profiles (farm, strict follow, dungeon).",
		PROFILES = "Profiles", P_FARM = "Farm (hunt, loot, eat)", P_STRICT = "Strict follow",
		P_DUNGEON = "Dungeon mode", P_LEAVE_DUNGEON = "Leave dungeon mode",
		ASK_SOON = "One ask at a time: press again in 2 seconds.",
		TIP1 = "First, the bots", TIP1_T = "Click here to ask for a tank, a healer or damage, or for all your group misses.",
		TIP2 = "Then, their offers", TIP2_T = "Bots who want to come show up above this bar. Click Invite to take one.",
		TIP3 = "Last, the orders", TIP3_T = "Follow, stay, attack... Point at a button to know what it does. Type /sbl to hide or show the bar.",
		TIP_NEXT = "Next (%d/3)", TIP_END = "Got it",
		ASK_TANK = "Ask for a tank", ASK_HEAL = "Ask for a healer", ASK_DPS = "Ask for damage", ASK_ALL = "Ask for all three",
		LFG_CLASS = "LFG specific bot", LFG_CLASS_TITLE = "A bot of a class", LFG_EVERY = "One ask per class every minute", LFG_WAIT = "%s: wait %d s",
		ROLE_TANK_SHORT = "Tank", ROLE_HEAL_SHORT = "Heal", ROLE_DPS_SHORT = "DPS",
		GM_ON = "GM mode on: bots are called with .playerbots coa.",
		GM_OFF = "GM mode off: bots are called with lfg bot, like any player.",
		GEAR = "Best gear for the group",
		GEAR_ASK_ALL = "Every bot of the group gets free gear for its level, replacing what it wears. Sure?",
		GEAR_ASK_ONE = "%s gets free gear for its level, replacing what it wears. Players who earn their gear may not want this. Sure?",
		REPAIR = "Repair the group",
		RAID_10 = "Raid of 10 bots", RAID_15 = "Raid 15 (Manastorm)", RAID_25 = "Raid of 25 bots", REGEAR = "Regear level 60+ bots (GM)",
		TRAIN = "Learn from my target (trainer)", M_TRAIN = "Learn from my target (trainer)",
		QUESTS = "Take my quests (next to the quest giver)",
		M_GATHER_ALL = "Gather everything (grey too)", M_GATHER_SKILLUP = "Gather only what gives skill",
		GATHER = "Gathering (whole group)",
		DC_DISABLED = "Dungeon clear is disabled on this realm.",
		DC_LINE = "Dungeon clear", DC_PAUSED = "paused", DC_STOPPED = "stopped",
		CMD_UNKNOWN = "This realm does not know the command %s.",
		DC_NOT_IN_DUNGEON = "Dungeon clear starts inside a dungeon, with a tank bot in your group: it leads, you follow.", DC_ABSENT = "No dungeon clear on this realm: click Dungeon again for the SquidBots dungeon mode.", DC_NOT_INSTALLED = "Dungeon Clear not installed on this server: click Dungeon again for the SquidBots dungeon mode.",
		TIP_DUNGEON_NODC = "Dungeon mode: bots stick to you, avoid ground effects, engage with you. Dungeon Clear is not installed on this server.", DC_ON = "On", DC_OFF = "Off", DC_PAUSE_B = "Pause", DC_SKIP_B = "Skip",
		DC_P_DYN = "Dynamic", DC_P_LEEROY = "Leeroy", DC_P_ADV = "Advanced", DC_P_FAST = "Fast",
		DC_BOSSES_T = "Bosses", DC_REFRESH = "Refresh", DC_GO = "Go", DC_NEXT = "Next boss: %s", DC_NONE = "none",
		DC_NO_LIST = "No list yet: Refresh, inside a dungeon with a tank bot in your group.",
		DC_STILL_PAUSED = "Dungeon clear is still paused: the tank does not go on. Is someone in your group dead?", DC_PULL_T = "Pull mode", DC_STALLED = "blocked", DC_RESUME = "Resume",
		TIP_DC_ON = "The tank leads the group through the dungeon, boss after boss, clearing the trash on the way. Inside a dungeon, with a tank bot in your group.",
		TIP_DC_OFF = "Ends the clear: the bots come back to follow you.",
		TIP_DC_PAUSE = "The tank stops where it is without ending the clear; click again to go on.",
		TIP_DC_SKIP = "The tank gives up what it is on (a boss it cannot reach, a stuck step) and goes to the next boss. The skipped boss stays in the list: Go takes it back there.",
		TIP_DC_P_DYN = "Pack by pack: walks into an easy one, pulls a big or tight one back to a camp. Best for most dungeons.",
		TIP_DC_P_LEEROY = "Walks straight into every pack and fights there, with the usual stops for mana.",
		TIP_DC_P_FAST = "Runs straight into every pack and hardly stops for mana. For a group that outgears the dungeon.",
		TIP_DC_P_ADV = "Pulls every pack back to a held camp before fighting it. Slowest and safest.",
		TIP_DC_REFRESH = "Asks the tank for the list of bosses again.",
		TIP_DC_GO = "The tank heads straight for this boss (and starts the clear if it was off).",
		DC_ALIVE = "alive", DC_DEAD = "dead", DC_SKIPPED = "skipped", DC_MISSING = "missing", DC_RUNNING = "running",
		TIP_DUNGEON_DC = "Dungeon clear: the tank leads the group through the dungeon. Opens its panel (bosses, Go, pull mode). The old dungeon mode is in the panel and in the bar's right-click menu.",
		DC_MANUAL = "Dungeon mode (you lead)",
		DC_AUTO = "Open in dungeons and raids",
		TIP_DC_AUTO = "Opens this panel once when you enter a dungeon or a raid (after the fight, if there is one).",
		DC_MT = "Main Tank", TIP_DC_MT = "You tank: this panel closes and the raid tank bar opens, Main tank on (a running clear stops, you lead). Leave Tank on the bar brings this panel back.",
		DC_OFF_FOR_MT = "Dungeon Clear off: you lead as main tank.",
		TIP_DC_MANUAL = "The old Dungeon button: bots stick to you, avoid ground effects, engage with you.",
		NO_TRAINER = "Target a trainer first (class or profession): the bots learn all it teaches them.",
		ALTS = "My alts", ALTS_REFRESH = "Refresh", ALTS_ADD = "Log in", ALTS_REMOVE = "Log out", ALTS_SUMMON = "Summon", ALTS_SHEET = "Sheet",
		ALTS_LEVEL = "Level %d %s", ALTS_UNKNOWN = "Level ?", ALTS_NO_SPEC = "no spec",
		TIP_SHEET = "Bot sheet: the gear, bags, quests and mounts of this alt.",
		MISSIONS = "Missions", GQUESTS = "Quests", TEAMS = "Teams", T_LOGIN = "Log in (%d)", T_LOGOUT = "Log out", T_DELETE = "Delete", T_SAVE_GROUP = "Save my group as a team...",
		T_SAVE_ONLINE = "Save the logged-in alts as a team...", T_NAME = "Name of the team:", T_NONE = "No team yet.",
		T_SAVED = "Team %s saved: %d characters.", T_STARTED = "Team %s: logging in %d characters, one a second.",
		T_EMPTY = "Nobody to save: invite or log in your alts first.",
		DASHBOARD = "Dashboard", ACCOUNTS = "Accounts", A_SHOW = "Show my linked accounts", A_LINK = "Link an account...", A_KEY = "Set this account's key...",
		A_LOGIN_ALL = "Log in all its characters", A_UNLINK = "Unlink", A_NAME = "Account name to link:",
		A_KEYFOR = "Security key of %s (set on that account with Set this account's key):", A_MYKEY = "Key for this account (letters and digits):",
		A_BAD = "Letters, digits and _ only.", A_NONE = "No linked account known yet: Show my linked accounts.",
		A_HOWTO = "To play the characters of another account: log on that account once and set its key, then link it from here with that key.",
		ALTS_IN = "logging in...", ALTS_OUT = "logging out...",
		ALTS_WAIT = "Asking the server...", ALTS_EMPTY = "No other character on this account.",
		ALTS_NO_REPLY = "No answer from the server: does it run the bot module?", ALTS_MORE = "%d more not shown.",
		ALTS_HELP = "Click: its sheet. Right-click: hide it.",
		MUTE_BTN = "Mute bots", MUTE_BTN_ON = "Bots muted", TIP_MUTE = "Cuts the chatter of your own bots; they still answer your orders. Click again to let them chat.",
		TIP_MUTE_OLD = "Needs the server's update (CoA Bots 3.1.6).",
		ALTS_COUNT = "%d / %d logged in", ALTS_MISSION = "out: %d min, %d items", TIP_ALTS_REFRESH = "Ask the server for your characters again.",
		TIP_ALT_ADD = "It joins your group as your bot.", TIP_ALT_REMOVE = "Logs it out of the game.",
		TIP_ALT_SUMMON = "Brings it to you: an alt logs in where it logged out.",
		ALTS_LOOK = "Keeps its look (wardrobe, mounts) if the server has CoA.CollectionsForBots = 1.",
		ALTS_TIP_CLICK = "Click: open its bot sheet.", ALTS_GOLD = "Gold: %s", ALTS_XP = "XP: %d%% (rested %d%%)",
		INVITE = "Invite", ASKED = "Asked in %s: %s",
		ASK_NONE = "No %s answered: only bots within 2 levels of you can. Ask again in a minute, or bring one of your alts (My alts).", NO_CHANNEL = "Could not join the %s channel: type /join %s, then ask again (or /sbl channel <name>).", JOINING = "Not in the Zone or Newcomers channel: joining %s, the ask follows.",
		NOT_IN_GROUP = "You are not in a group with bots.",
		LOW_MANA = "Low mana", PULLING = "Pulling", REZ = "Rez",
		M_FOLLOW = "Follow me", M_STAY = "Stay here", M_ATTACK = "Attack my target", M_SUMMON = "Come to me",
		M_AUTOPULL_ON = "Auto pull on", M_AUTOPULL_OFF = "Auto pull off", M_KICK = "Remove from group",
		M_TAKE_LEAD = "Give me the lead", M_MAKE_LEADER = "Make it the leader",
		M_MARK_ON = "Mark its target (skull)", M_MARK_OFF = "Stop marking",
		ALTS_LINKED = "linked account", ALTS_FROM_LINKED = "From a linked account: logged in with it, it stays listed here.",
		M_SHEET = "Bot sheet (gear, bags, quests)", M_STATS = "Stats (bags, money, xp)", M_GEAR = "Best gear", M_HEAL_ME = "Heal only me", M_HEAL_ALL = "Heal the whole group",
		SUMMON = "Regroup", TIP_SUMMON = "Bots teleport next to you. Handy when one is stuck.",
		RELEASE = "Release", TIP_RELEASE = "Shown when a bot is dead: dead bots release their spirit. In a dungeon or a raid they come back to life at the entrance (in a raid, not during a boss fight).",
		ROLE_ORDERS = "Orders by role", R_TANK_ATTACK = "Tank: attack my target", R_DPS_ATTACK = "Damage: attack my target",
		R_HEAL_FOLLOW = "Healers: follow me", R_HEAL_STAY = "Healers: stay here", R_MELEE_FLEE = "Melee: back to me, hold fire",
		FORMATION = "Formation", F_NEAR = "Close (default)", F_LINE = "Line", F_CIRCLE = "Circle", F_SHIELD = "Shield around me",
		F_ARROW = "Arrow", F_QUEUE = "Single file",
		ROLES_ON = "Automatic roles on: a bot of unknown role is asked \"co ?\" once, answer hidden.",
		OUTDATED = "SquidBots Manager %s is older than CoA Bots %s on this server. New version: https://github.com/Zyth45/squidbots-addon/releases/latest",
		ROLES_OFF = "Automatic roles off.",
		ACKS = "%d bots: %s", ACKS_ON = "In a raid, the bots' \"Following\", \"Staying\"... come as one line.",
		ACKS_OFF = "In a raid, each bot's \"Following\", \"Staying\"... shows again.",
		GUILD_BOT = "A bot of your guild",
		COMPLETE = "Complete my group", COMPLETE_ASK = "Completing the group (you: %s). Missing: %s.",
		COMPLETE_UNKNOWN = "Role unknown, counted as damage: %s.", COMPLETE_FULL = "Your group is already full.",
		COMPLETE_RAID = "Complete my group is for a group of 5: in a raid, use the raid lines of this menu.",
		COMPLETE_LEAD = "Only the group's leader can invite.", COMPLETE_DONE = "The group is complete.",
		COMPLETE_MISSING = "Missing: %s", COMPLETE_UNKNOWN_SHORT = "Role unknown: %s", INVITE_ALL = "Invite all (%d)",
		SPECS = "Specializations", SPEC_MENU = "Specialization", SPEC_OPEN = "All the group's specializations...",
		MY_ROLE = "My role:", ROLE_TANK = "Tank", ROLE_HEAL = "Healer", ROLE_DPS = "Damage", SUPPORT = "support",
		SPEC_PICK = "Spec", SPECS_REFRESH = "Refresh", BALANCE = "Balance the group",
		TIP_BALANCE = "One tank and one healer, your own role counted, everyone else damage. A bot that already plays the role it gets keeps its specialization.",
		SPECS_WAIT = "asking...", SPEC_UNKNOWN = "?", SPECS_NONE = "No bot in your group.", SPECS_NO_REPLY = "no answer",
		SPECS_HELP = "Click a role to switch a bot to it (the specialization it last played in that role), or Spec to choose one. Rotation and position follow. An alt keeps your choice, with the talents you gave it for that specialization.",
		TIP_BOT_ICON = "Click: orders and specialization.", SPEC_ALT_NOTE = "Your alt keeps it, with the talents you gave it.",
		SPEC_NOW = "%s is now %s (%s).", SPEC_NO_ROLE = "%s has no specialization for the %s role.",
		BALANCE_DONE = "Group: %s.", BALANCE_MISSING = "No bot in the group can play %s.",
		BALANCE_WAIT = "Asking the bots for their specializations...", BALANCE_RAID = "In a raid, the raid command already sets the roles: pick specializations bot by bot.",
		SPECS_NOT_BOT = "not a bot", SPEC_ASK = "Ask the bot", TIP_ROLE = "Switch to %s.", TIP_NO_ROLE = "No specialization of this role.",
		HELP = "SquidBots Manager: /sbl (show/hide), /sbl show, /sbl hide, /sbl scale 0.5-2, /sbl lang fr|en, /sbl channel <name>, /sbl alts, /sbl dashboard, /sbl quests, /sbl spec, /sbl keys, /sbl missions, /sbl world, /sbl dc, /sbl bot <name>, /sbl weights <name>, /sbl icons, /sbl raidframes on|off, /sbl questask, /sbl sheettrade on|off, /sbl roles on|off, /sbl acks on|off, /sbl minimap (its button), /sbl gm (GM only), /sbl tips (the first steps again), /sbl reset. Key bindings: Esc > Key Bindings > SquidBots Manager.",
		SCALE_SET = "SquidBots Manager bar size: %s (this character).", SCALE_BAD = "Bar size: a number from 0.5 to 2, for example /sbl scale 1.2",
		LANG_SET = "SquidBots Manager language: English.", CHANNEL_SET = "SquidBots Manager asks in: %s",
	},
	fr = {
		FOLLOW = "Suivre", STAY = "Rester", ATTACK = "Cible", PASSIVE = "Passif", ACTIVE = "Actif", DUNGEON = "Donjon", ALTS_BAR = "Alts", RECRUIT = "Bots",
		TIP_FOLLOW = "Les bots vous suivent.", TIP_STAY = "Les bots restent sur place.", TIP_ATTACK = "Cible : vos bots attaquent votre cible. Seul le tank d'abord : le raccourci « Le tank pull ma cible », ou clic droit > Ordres par rôle.",
		TIP_ACTIVE = "Actif : les bots combattent normalement. Cliquez pour les rendre passifs : plus de combat, et le tank arrête de tirer seul.",
		TIP_PASSIVE = "Les bots sont passifs : pas de combat, pas de pull auto. Cliquez, ou donnez n'importe quel ordre, pour les réveiller.",
		TOGGLE_PASSIVE = "Passif / Actif", BIND_TANKPULL = "Le tank pull ma cible", BIND_RECALL = "Rappeler tous les alts en mission",
		KEY = "Raccourci : %s", NO_KEY = "Raccourci : aucun pour l'instant (Échap > Raccourcis > SquidBots Manager).",
		PULL_ON = "Pull auto", PULL_OFF = "Pas de pull", TOGGLE_PULL = "Pull auto du tank oui / non",
		RAIDFRAMES_ON = "Icônes de rôle et menus des bots sur les cadres de style raid : activés.",
		WORLD_BAR = "Monde", TIP_WORLD = "Commandes de guilde, bots artisans et événements du monde (invasions, ruées, server first).",
		TIP_BAG_ICON = "Clic : ses sacs.", TIP_SHEET_ICON = "Clic : sa fiche (équipement, spé, âme).",
		TIP_SHEET_ICON_RO = "Clic : sa fiche, en lecture seule (ce n'est pas un de vos personnages).",
		ICONS_ON = "Icônes sac sur les cadres de groupe : activées.", ICONS_OFF = "Icônes sac sur les cadres de groupe : désactivées.",
		RAIDFRAMES_OFF = "Icônes de rôle et menus des bots sur les cadres de style raid : désactivés.",
		TIP_PULL_ON = "Pull auto : le tank engage tout seul les monstres proches. Cliquez pour qu'il attende : il ne se bat que contre ce que vous ou le groupe attaquez.",
		TIP_PULL_OFF = "Le tank ne tire pas tout seul : vous choisissez les combats. Cliquez pour qu'il tire de nouveau.",
		TIP_PULL_DC = "Dungeon clear est en cours : c'est lui qui choisit les pulls (mode de pull dans son panneau). Le pull auto revient quand le clear s'arrête.",
		TIP_DUNGEON = "Mode donjon : les bots restent avec vous, évitent les zones au sol, engagent avec vous.",
		MAINTANK_BAR = "Main Tank", TIP_MAINTANK = "Vous tankez : la barre des off-tanks s'ouvre, Main tank actif (un Dungeon clear en cours s'arrête). Vos bots gardent leurs stratégies de boss. Nouveau clic : Quitter tank.",
		TIP_MAINTANK_SOLO = "Rejoignez d'abord un groupe.",
		TIP_RECRUIT = "Demandez un tank, un soigneur ou des DPS. Les offres s'affichent au-dessus de la barre.",
		KEYS_BAR = "Clés", TIP_KEYS = "Affiche ou cache la barre des sorts clés : soin, contrôle, provocation, et en grand les gros temps de recharge de chaque bot.",
		TIP_KEYS_MODE = "Clic droit : petite ou grande taille.",
		TIP_ALTS = "Vos autres personnages : connectez-les en bots, appelez-les, ouvrez leur fiche (équipement, sacs, quêtes, montures).",
		TIP_MOVE = "Maj + glisser pour déplacer la barre, Ctrl + molette pour la redimensionner.",
		TIP_PROFILES = "Clic droit : les profils (farm, suivi strict, donjon).",
		PROFILES = "Profils", P_FARM = "Farm (chasse, butin, repas)", P_STRICT = "Suivi strict",
		P_DUNGEON = "Mode donjon", P_LEAVE_DUNGEON = "Quitter le mode donjon",
		ASK_SOON = "Une demande à la fois : appuyez de nouveau dans 2 secondes.",
		TIP1 = "D'abord, les bots", TIP1_T = "Cliquez ici pour demander un tank, un soigneur ou des DPS, ou tout ce qui manque à votre groupe.",
		TIP2 = "Ensuite, leurs offres", TIP2_T = "Les bots qui veulent venir s'affichent au-dessus de la barre. Cliquez sur Inviter pour en prendre un.",
		TIP3 = "Enfin, les ordres", TIP3_T = "Suivre, rester, attaquer... Passez la souris sur un bouton pour savoir ce qu'il fait. Tapez /sbl pour cacher ou montrer la barre.",
		TIP_NEXT = "Suivant (%d/3)", TIP_END = "Compris",
		ASK_TANK = "Demander un tank", ASK_HEAL = "Demander un soigneur", ASK_DPS = "Demander des DPS", ASK_ALL = "Demander les trois",
		LFG_CLASS = "LFG bot précis", LFG_CLASS_TITLE = "Un bot d'une classe", LFG_EVERY = "Une demande par classe par minute", LFG_WAIT = "%s : attendez %d s",
		ROLE_TANK_SHORT = "Tank", ROLE_HEAL_SHORT = "Soin", ROLE_DPS_SHORT = "DPS",
		GM_ON = "Mode GM activé : les bots sont appelés avec .playerbots coa.",
		GM_OFF = "Mode GM désactivé : les bots sont appelés avec lfg bot, comme tout le monde.",
		GEAR = "Meilleur équipement du groupe",
		GEAR_ASK_ALL = "Chaque bot du groupe reçoit un équipement gratuit de son niveau, à la place de ce qu'il porte. Sûr ?",
		GEAR_ASK_ONE = "%s reçoit un équipement gratuit de son niveau, à la place de ce qu'il porte. Les joueurs qui gagnent leur équipement n'en voudront peut-être pas. Sûr ?",
		REPAIR = "Réparer le groupe",
		RAID_10 = "Raid de 10 bots", RAID_15 = "Raid 15 (Manastorm)", RAID_25 = "Raid de 25 bots", REGEAR = "Rééquiper les bots 60+ (MJ)",
		TRAIN = "Apprendre de ma cible (entraîneur)", M_TRAIN = "Apprendre de ma cible (entraîneur)",
		QUESTS = "Prendre mes quêtes (près du donneur)",
		M_GATHER_ALL = "Tout récolter (gris compris)", M_GATHER_SKILLUP = "Récolter seulement ce qui fait monter",
		GATHER = "Récolte (tout le groupe)",
		DC_DISABLED = "Dungeon clear est désactivé sur ce royaume.",
		DC_LINE = "Dungeon clear", DC_PAUSED = "en pause", DC_STOPPED = "arrêté",
		CMD_UNKNOWN = "Ce royaume ne connaît pas la commande %s.",
		DC_NOT_IN_DUNGEON = "Dungeon clear se lance dans un donjon, avec un bot tank dans le groupe : il mène, vous suivez.", DC_NOT_INSTALLED = "Dungeon Clear n'est pas installé sur ce serveur : recliquez sur Donjon pour le mode donjon SquidBots.",
		TIP_DUNGEON_NODC = "Mode donjon : les bots restent avec vous, évitent les zones au sol, engagent avec vous. Dungeon Clear n'est pas installé sur ce serveur.",
		DC_ABSENT = "Pas de dungeon clear sur ce royaume : recliquez sur Donjon pour le mode donjon SquidBots.", DC_ON = "Démarrer", DC_OFF = "Arrêter", DC_PAUSE_B = "Pause", DC_SKIP_B = "Passer",
		DC_P_DYN = "Dynamique", DC_P_LEEROY = "Leeroy", DC_P_ADV = "Avancé", DC_P_FAST = "Rapide",
		DC_BOSSES_T = "Boss", DC_REFRESH = "Actualiser", DC_GO = "Go", DC_NEXT = "Prochain boss : %s", DC_NONE = "aucun",
		DC_NO_LIST = "Pas encore de liste : Actualiser, dans un donjon avec un bot tank dans le groupe.",
		DC_STILL_PAUSED = "Dungeon clear est toujours en pause : le tank ne repart pas. Quelqu'un est mort dans le groupe ?", DC_PULL_T = "Mode de pull", DC_STALLED = "bloqué", DC_RESUME = "Reprendre",
		TIP_DC_ON = "Le tank mène le groupe à travers le donjon, boss après boss, en nettoyant les packs en chemin. Dans un donjon, avec un bot tank dans le groupe.",
		TIP_DC_OFF = "Arrête le clear : les bots reviennent vous suivre.",
		TIP_DC_PAUSE = "Le tank s'arrête sur place sans finir le clear ; recliquez pour repartir.",
		TIP_DC_SKIP = "Le tank abandonne ce qu'il fait (un boss qu'il n'atteint pas, une étape bloquée) et passe au boss suivant. Le boss passé reste dans la liste : Go l'y ramène.",
		TIP_DC_P_DYN = "Pack par pack : fonce sur un pack facile, tire un pack gros ou serré vers un camp. Le meilleur choix pour la plupart des donjons.",
		TIP_DC_P_LEEROY = "Fonce sur chaque pack et se bat sur place, avec les arrêts habituels pour le mana.",
		TIP_DC_P_FAST = "Fonce sur chaque pack et ne s'arrête presque pas pour le mana. Pour un groupe trop fort pour le donjon.",
		TIP_DC_P_ADV = "Tire chaque pack vers un camp avant de le combattre. Le plus lent, le plus sûr.",
		TIP_DC_REFRESH = "Redemande au tank la liste des boss.",
		TIP_DC_GO = "Le tank va droit vers ce boss (et lance le clear s'il était arrêté).",
		DC_ALIVE = "vivant", DC_DEAD = "mort", DC_SKIPPED = "passé", DC_MISSING = "introuvable", DC_RUNNING = "en cours",
		TIP_DUNGEON_DC = "Dungeon clear : le tank mène le groupe à travers le donjon. Ouvre son panneau (boss, Go, mode de pull). L'ancien mode donjon est dans le panneau et dans le menu du clic droit sur la barre.",
		DC_MANUAL = "Mode donjon (vous menez)",
		DC_AUTO = "Ouvrir en donjon et en raid",
		TIP_DC_AUTO = "Ouvre ce panneau une fois quand vous entrez dans un donjon ou un raid (après le combat s'il y en a un).",
		DC_MT = "Main Tank", TIP_DC_MT = "Vous tankez : ce panneau se ferme et la barre des tanks de raid s'ouvre, Main tank actif (un clear en cours s'arrête, vous menez). Quitter tank, sur la barre, ramène ce panneau.",
		DC_OFF_FOR_MT = "Dungeon Clear arrêté : vous menez en main tank.",
		TIP_DC_MANUAL = "L'ancien bouton Donjon : les bots restent avec vous, évitent les zones au sol, engagent avec vous.",
		NO_TRAINER = "Ciblez d'abord un entraîneur (de classe ou de métier) : les bots apprennent tout ce qu'il leur enseigne.",
		ALTS = "Mes alts", ALTS_REFRESH = "Actualiser", ALTS_ADD = "Connecter", ALTS_REMOVE = "Déconnecter", ALTS_SUMMON = "Appeler", ALTS_SHEET = "Fiche",
		ALTS_LEVEL = "Niveau %d %s", ALTS_UNKNOWN = "Niveau ?", ALTS_NO_SPEC = "sans spé",
		TIP_SHEET = "Fiche du bot : l'équipement, les sacs, les quêtes et les montures de cet alt.",
		MISSIONS = "Missions", GQUESTS = "Quêtes", TEAMS = "Équipes", T_LOGIN = "Connecter (%d)", T_LOGOUT = "Déconnecter", T_DELETE = "Supprimer", T_SAVE_GROUP = "Enregistrer mon groupe comme équipe...",
		T_SAVE_ONLINE = "Enregistrer les alts connectés comme équipe...", T_NAME = "Nom de l'équipe :", T_NONE = "Aucune équipe pour l'instant.",
		T_SAVED = "Équipe %s enregistrée : %d personnages.", T_STARTED = "Équipe %s : connexion de %d personnages, un par seconde.",
		T_EMPTY = "Personne à enregistrer : invitez ou connectez d'abord vos alts.",
		DASHBOARD = "Dashboard", ACCOUNTS = "Comptes", A_SHOW = "Voir mes comptes liés", A_LINK = "Lier un compte...", A_KEY = "Définir la clé de ce compte...",
		A_LOGIN_ALL = "Connecter tous ses personnages", A_UNLINK = "Délier", A_NAME = "Nom du compte à lier :",
		A_KEYFOR = "Clé de sécurité de %s (définie sur ce compte avec Définir la clé de ce compte) :", A_MYKEY = "Clé de ce compte (lettres et chiffres) :",
		A_BAD = "Lettres, chiffres et _ seulement.", A_NONE = "Aucun compte lié connu : Voir mes comptes liés.",
		A_HOWTO = "Pour jouer les personnages d'un autre compte : connectez-vous une fois sur ce compte et définissez sa clé, puis liez-le d'ici avec cette clé.",
		ALTS_IN = "connexion...", ALTS_OUT = "déconnexion...",
		ALTS_WAIT = "Demande au serveur...", ALTS_EMPTY = "Aucun autre personnage sur ce compte.",
		ALTS_NO_REPLY = "Pas de réponse du serveur : a-t-il le module des bots ?", ALTS_MORE = "%d de plus, non affichés.",
		ALTS_HELP = "Clic : sa fiche. Clic droit : le cacher.",
		MUTE_BTN = "Bots muets", MUTE_BTN_ON = "Bots muets : oui", TIP_MUTE = "Coupe le bavardage de vos propres bots ; ils répondent toujours à vos ordres. Recliquez pour les laisser parler.",
		TIP_MUTE_OLD = "Demande la mise à jour du serveur (CoA Bots 3.1.6).",
		ALTS_COUNT = "%d / %d connectés", ALTS_MISSION = "parti : %d min, %d objets", TIP_ALTS_REFRESH = "Redemander vos personnages au serveur.",
		TIP_ALT_ADD = "Il rejoint votre groupe comme bot.", TIP_ALT_REMOVE = "Le déconnecte du jeu.",
		TIP_ALT_SUMMON = "L'amène à vous : un alt se connecte là où il s'était déconnecté.",
		ALTS_LOOK = "Garde son apparence (garde-robe, montures) si le serveur a CoA.CollectionsForBots = 1.",
		ALTS_TIP_CLICK = "Clic : ouvrir sa fiche.", ALTS_GOLD = "Or : %s", ALTS_XP = "XP : %d%% (reposé %d%%)",
		INVITE = "Inviter", ASKED = "Demandé dans %s : %s",
		ASK_NONE = "Aucun %s n'a répondu : seuls les bots à 2 niveaux de vous peuvent le faire. Redemandez dans une minute, ou prenez un de vos alts (Mes alts).", NO_CHANNEL = "Impossible de rejoindre le canal %s : tapez /join %s, puis redemandez (ou /sbl channel <nom>).", JOINING = "Pas dans le canal Zone ou Newcomers : SquidBots Manager rejoint %s, la demande suit.",
		NOT_IN_GROUP = "Vous n'êtes pas en groupe avec des bots.",
		LOW_MANA = "Mana bas", PULLING = "Pull", REZ = "Rez",
		M_FOLLOW = "Me suivre", M_STAY = "Rester ici", M_ATTACK = "Attaquer ma cible", M_SUMMON = "Venir à moi",
		M_AUTOPULL_ON = "Auto pull activé", M_AUTOPULL_OFF = "Auto pull désactivé", M_KICK = "Retirer du groupe",
		M_TAKE_LEAD = "Me rendre le lead", M_MAKE_LEADER = "Le nommer chef",
		M_MARK_ON = "Marquer sa cible (tête de mort)", M_MARK_OFF = "Arrêter de marquer",
		ALTS_LINKED = "compte lié", ALTS_FROM_LINKED = "D'un compte lié : connecté une fois d'ici, il reste dans la liste.",
		M_SHEET = "Fiche du bot (équipement, sacs, quêtes)", M_STATS = "Stats (sacs, argent, xp)", M_GEAR = "Meilleur équipement", M_HEAL_ME = "Ne soigner que moi", M_HEAL_ALL = "Soigner tout le groupe",
		SUMMON = "Rappel", TIP_SUMMON = "Les bots se téléportent près de vous. Pratique quand l'un d'eux est coincé.",
		RELEASE = "Libérer", TIP_RELEASE = "Visible quand un bot est mort : les bots morts libèrent leur esprit. En donjon ou en raid, ils reviennent à la vie à l'entrée (en raid, pas pendant un combat de boss).",
		ROLE_ORDERS = "Ordres par rôle", R_TANK_ATTACK = "Tank : attaquer ma cible", R_DPS_ATTACK = "DPS : attaquer ma cible",
		R_HEAL_FOLLOW = "Soigneurs : me suivre", R_HEAL_STAY = "Soigneurs : rester ici", R_MELEE_FLEE = "Corps à corps : revenir sans attaquer",
		FORMATION = "Formation", F_NEAR = "Proche (par défaut)", F_LINE = "Ligne", F_CIRCLE = "Cercle", F_SHIELD = "Bouclier autour de moi",
		F_ARROW = "Flèche", F_QUEUE = "File indienne",
		ROLES_ON = "Rôles automatiques activés : un bot au rôle inconnu reçoit « co ? » une fois, réponse masquée.",
		OUTDATED = "SquidBots Manager %s est plus ancien que CoA Bots %s sur ce serveur. Nouvelle version : https://github.com/Zyth45/squidbots-addon/releases/latest",
		ROLES_OFF = "Rôles automatiques désactivés.",
		ACKS = "%d bots : %s", ACKS_ON = "En raid, les « Following », « Staying »... des bots tiennent en une ligne.",
		ACKS_OFF = "En raid, le « Following », « Staying »... de chaque bot s'affiche de nouveau.",
		GUILD_BOT = "Un bot de votre guilde",
		COMPLETE = "Compléter mon groupe", COMPLETE_ASK = "Groupe à compléter (vous : %s). Il manque : %s.",
		COMPLETE_UNKNOWN = "Rôle inconnu, compté comme DPS : %s.", COMPLETE_FULL = "Votre groupe est déjà complet.",
		COMPLETE_RAID = "Compléter mon groupe vaut pour un groupe de 5 : en raid, prenez les lignes de raid de ce menu.",
		COMPLETE_LEAD = "Seul le chef du groupe peut inviter.", COMPLETE_DONE = "Le groupe est complet.",
		COMPLETE_MISSING = "Il manque : %s", COMPLETE_UNKNOWN_SHORT = "Rôle inconnu : %s", INVITE_ALL = "Tout inviter (%d)",
		SPECS = "Spécialisations", SPEC_MENU = "Spécialisation", SPEC_OPEN = "Toutes les spécialisations du groupe...",
		MY_ROLE = "Mon rôle :", ROLE_TANK = "Tank", ROLE_HEAL = "Soigneur", ROLE_DPS = "DPS", SUPPORT = "soutien",
		SPEC_PICK = "Spé", SPECS_REFRESH = "Actualiser", BALANCE = "Équilibrer le groupe",
		TIP_BALANCE = "Un tank et un soigneur, votre propre rôle compris, tous les autres en DPS. Un bot qui joue déjà le rôle qu'il reçoit garde sa spécialisation.",
		SPECS_WAIT = "demande...", SPEC_UNKNOWN = "?", SPECS_NONE = "Aucun bot dans votre groupe.", SPECS_NO_REPLY = "pas de réponse",
		SPECS_HELP = "Cliquez sur un rôle pour y passer un bot (la spécialisation qu'il a jouée en dernier dans ce rôle), ou sur Spé pour en choisir une. Rotation et placement suivent. Un alt garde votre choix, avec les talents que vous lui avez mis dans cette spécialisation.",
		TIP_BOT_ICON = "Clic : ordres et spécialisation.", SPEC_ALT_NOTE = "Votre alt la garde, avec les talents que vous lui avez mis.",
		SPEC_NOW = "%s joue maintenant %s (%s).", SPEC_NO_ROLE = "%s n'a aucune spécialisation de %s.",
		BALANCE_DONE = "Groupe : %s.", BALANCE_MISSING = "Aucun bot du groupe ne peut jouer %s.",
		BALANCE_WAIT = "Demande de leurs spécialisations aux bots...", BALANCE_RAID = "En raid, la commande de raid répartit déjà les rôles : choisissez les spécialisations bot par bot.",
		SPECS_NOT_BOT = "pas un bot", SPEC_ASK = "Demander au bot", TIP_ROLE = "Passer en %s.", TIP_NO_ROLE = "Aucune spécialisation de ce rôle.",
		HELP = "SquidBots Manager : /sbl (afficher/cacher), /sbl show, /sbl hide, /sbl scale 0.5-2, /sbl lang fr|en, /sbl channel <nom>, /sbl alts, /sbl dashboard, /sbl quests, /sbl spec, /sbl keys, /sbl missions, /sbl world, /sbl dc, /sbl bot <name>, /sbl weights <name>, /sbl icons, /sbl raidframes on|off, /sbl questask, /sbl sheettrade on|off, /sbl roles on|off, /sbl acks on|off, /sbl minimap (son bouton), /sbl gm (MJ), /sbl tips (revoir les premiers pas), /sbl reset. Raccourcis : Échap > Raccourcis > SquidBots Manager.",
		SCALE_SET = "Taille de la barre SquidBots Manager : %s (ce personnage).", SCALE_BAD = "Taille de la barre : un nombre de 0,5 à 2, par exemple /sbl scale 1.2",
		LANG_SET = "Langue de SquidBots Manager : français.", CHANNEL_SET = "SquidBots Manager demande dans : %s",
	},
}

local L
-- 3.0: the file's constants, in one table (a Lua main chunk holds at most 200 locals).
local K = {}
local CLASSES = {
	"Barbarian", "Witch Doctor", "Felsworn", "Witch Hunter", "Stormbringer", "Knight of Xoroth", "Guardian",
	"Templar", "Bloodmage", "Ranger", "Chronomancer", "Necromancer", "Pyromancer", "Cultist", "Starcaller",
	"Sun Cleric", "Tinker", "Venomancer", "Reaper", "Primalist", "Runemaster",
}
K.ROLE_ICON = "Interface\\LFGFrame\\UI-LFG-ICON-ROLES"
-- Ascension's texture is 256 x 256 with 66-pixel icons (leader, heal / tank, dps / a black disc below the tank),
-- not Blizzard's 64 x 64 one with 19-pixel icons.
local ROLE_COORDS = {
	tank = { 1 / 256, 66 / 256, 69 / 256, 130 / 256 },
	heal = { 68 / 256, 132 / 256, 1 / 256, 66 / 256 },
	dps = { 68 / 256, 132 / 256, 68 / 256, 133 / 256 },
}
local CHANNELS = { "Zone", "Newcomers", "World" }
K.OFFER_SECONDS = 120
-- An ask with no offer for a role after this many seconds gets a hint in the chat.
K.ASK_WAIT = 12
-- "Ask for all three" brings 7 offers by default (2 tanks, 2 healers, 3 damage: CoaLfg*Offers on the server).
K.MAX_TOASTS = 8
-- Captions in a smaller font than the game's small text, and buttons spaced by the widest caption of the
-- current language (measured in game): English "Dungeon" needs more room than French "Donjon".
K.CAPTION_SIZE, K.CAPTION_GAP, K.MIN_STEP, K.FALLBACK_STEP = 8, 3, 37, 52
local BAR_ORDER = { "follow", "stay", "attack", "passive", "pull", "dungeon", "summon", "alts", "world", "recruit", "keys", "maintank", "release" }
-- A member of unknown role is asked "co ?" this long after it shows up (a lfg recruit announces
-- its role on its own first), and the "Strategies: ..." answer is hidden for K.PROBE_WINDOW seconds.
-- 3.4: asked once per bot and session (no more retry every 30 s), never in a battleground or arena.
K.PROBE_DELAY, K.PROBE_WINDOW, K.PROBE_AGAIN, K.STATS_WINDOW = 3, 10, 120, 10
local FORMATIONS = { { "near", "F_NEAR" }, { "line", "F_LINE" }, { "circle", "F_CIRCLE" }, { "shield", "F_SHIELD" },
	{ "arrow", "F_ARROW" }, { "queue", "F_QUEUE" } }
-- The Passive button shows the bots' current state: a charge arrow while they fight, Zzz while passive.
K.ICON_ACTIVE, K.ICON_PASSIVE = "Interface\\Icons\\Ability_Warrior_Charge", "Interface\\Icons\\Spell_Nature_Sleep"
-- The tank's auto pull (on by default for a CoA tank): an arrow while it pulls, a shield while it waits.
K.ICON_PULL_ON, K.ICON_PULL_OFF = "Interface\\Icons\\Ability_Marksmanship", "Interface\\Icons\\INV_Shield_06"
-- The panels: a dark plain background under the dialog border, since the dialog background let the floating
-- names of the world show through. The role buttons use square icons, like the bar.
local PANEL_BACKDROP = { bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
	tile = false, edgeSize = 24, insets = { left = 6, right = 6, top = 6, bottom = 6 } }
-- Pieces shared by the My alts and Missions panels (Missions.lua reads them as SquidBotsLite_UI): a card per
-- character, its class icon, square icon buttons with a tooltip, the gathering skills' icons.
local ui = {
	CARD = { bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1,
		insets = { left = 1, right = 1, top = 1, bottom = 1 } },
	SKILL_ICON = { mining = "Interface\\Icons\\Trade_Mining", herbalism = "Interface\\Icons\\INV_Misc_Flower_02",
		skinning = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01", fishing = "Interface\\Icons\\Trade_Fishing",
		cloth = "Interface\\Icons\\INV_Fabric_Linen_01" },
	LOOT_ICON = { mining = "Interface\\Icons\\INV_Ore_Copper_01", herbalism = "Interface\\Icons\\INV_Misc_Herb_07",
		skinning = "Interface\\Icons\\INV_Misc_LeatherScrap_03", fishing = "Interface\\Icons\\INV_Misc_Fish_02",
		cloth = "Interface\\Icons\\INV_Fabric_Linen_01" },
	UNKNOWN = "Interface\\Icons\\INV_Misc_QuestionMark", NOBODY = "Interface\\CharacterFrame\\TempPortrait",
}
SquidBotsLite_UI = ui
ui.PANEL_BACKDROP = PANEL_BACKDROP

-- ui.After(delay, fn): fn runs once, delay seconds later (0: the next frame). One frame runs them all: a frame
-- made for each delay is never freed in 3.3.5.
ui.timers, ui.timerFrame = {}, CreateFrame("Frame")
ui.timerFrame:Hide()
ui.timerFrame:SetScript("OnUpdate", function(self)
	local now, due = GetTime(), {}
	for i = #ui.timers, 1, -1 do
		if ui.timers[i].at <= now then table.insert(due, 1, table.remove(ui.timers, i)) end
	end
	if #ui.timers == 0 then self:Hide() end
	for _, timer in ipairs(due) do
		local ok, err = pcall(timer.fn)
		if not ok then geterrorhandler()(err) end
	end
end)
function ui.After(delay, fn)
	table.insert(ui.timers, { at = GetTime() + (delay or 0), fn = fn })
	ui.timerFrame:Show()
end

-- A card: dark, a thin border that turns gold under the mouse.
function ui.Card(frame)
	frame:SetBackdrop(ui.CARD)
	frame:SetBackdropColor(0.09, 0.09, 0.11, 0.95)
	frame:SetBackdropBorderColor(1, 1, 1, 0.08)
	frame:EnableMouse(true)
	frame:HookScript("OnEnter", function(self) self:SetBackdropBorderColor(1, 0.82, 0, 0.55) end)
	frame:HookScript("OnLeave", function(self) self:SetBackdropBorderColor(1, 1, 1, 0.08) end)
end

-- "Name" in its class colour, as noted in SquidBotsLiteDB.altInfo.
function ui.ClassName(name)
	local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[name]
	local color = info and info.token and RAID_CLASS_COLORS and RAID_CLASS_COLORS[info.token]
	if not color then return name end
	return string.format("|cff%02x%02x%02x%s|r", color.r * 255, color.g * 255, color.b * 255, name)
end

-- Its class icon: the client ships one for every class, CoA ones too, as Interface\Icons\ClassIcon_<token>
-- (ClassIcon_SonOfArugal for SONOFARUGAL). A class not seen yet: its portrait while it is in the group, else
-- the client's blank portrait.
function ui.ClassIcon(texture, name)
	local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[name]
	texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	if info and info.token then
		texture:SetTexture("Interface\\Icons\\ClassIcon_" .. info.token:lower())
		return
	end
	local units = { "player" }
	for i = 1, 4 do table.insert(units, "party" .. i) end
	for i = 1, GetNumRaidMembers() do table.insert(units, "raid" .. i) end
	for _, unit in ipairs(units) do
		if UnitName(unit) == name then
			SetPortraitTexture(texture, unit)
			return
		end
	end
	texture:SetTexture(ui.NOBODY)
end

-- A square icon button; tip(self) returns its title and its line.
function ui.IconButton(parent, size, icon, tip, onClick)
	local button = CreateFrame("Button", nil, parent)
	button:SetWidth(size)
	button:SetHeight(size)
	button.icon = button:CreateTexture(nil, "ARTWORK")
	button.icon:SetAllPoints()
	button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	button.icon:SetTexture(icon)
	button.border = button:CreateTexture(nil, "BACKGROUND")
	button.border:SetTexture("Interface\\Buttons\\WHITE8X8")
	button.border:SetVertexColor(0, 0, 0, 0.9)
	button.border:SetPoint("TOPLEFT", -1, 1)
	button.border:SetPoint("BOTTOMRIGHT", 1, -1)
	button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	button:SetScript("OnMouseDown", function(self) if self:IsEnabled() == 1 then self.icon:SetVertexColor(0.6, 0.6, 0.6) end end)
	button:SetScript("OnMouseUp", function(self) self.icon:SetVertexColor(1, 1, 1) end)
	button:SetScript("OnClick", onClick)
	button:SetScript("OnEnter", function(self)
		local title, line = tip(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(title or "", 1, 0.82, 0)
		if line then GameTooltip:AddLine(line, 1, 1, 1, true) end
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return button
end

function ui.SetIcon(button, icon, enabled)
	button.icon:SetTexture(icon)
	button.icon:SetDesaturated(not enabled)
	if enabled then button:Enable() else button:Disable() end
end

-- The game's red buttons (UIPanelButtonTemplate) made flat: dark, a thin gold border, a gold glow under the
-- mouse and when lit (LockHighlight: the open tab, the active mode). Text, clicks and scripts are unchanged.
K.FLAT_EDGE = { edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 }
function ui.Flatten(button)
	if button.flat then return end
	button.flat = true
	for _, def in ipairs({ { "Normal", 0.13, 0.13, 0.15, 0.95 }, { "Pushed", 0.07, 0.07, 0.08, 0.95 },
		{ "Disabled", 0.09, 0.09, 0.10, 0.8 }, { "Highlight", 1, 0.82, 0, 0.2 } }) do
		button["Set" .. def[1] .. "Texture"](button, "Interface\\Buttons\\WHITE8X8")
		local texture = button["Get" .. def[1] .. "Texture"](button)
		texture:SetTexCoord(0, 1, 0, 1)
		texture:SetVertexColor(def[2], def[3], def[4], def[5])
		texture:ClearAllPoints()
		texture:SetPoint("TOPLEFT", 1, -1)
		texture:SetPoint("BOTTOMRIGHT", -1, 1)
	end
	button:GetHighlightTexture():SetBlendMode("ADD")
	button:SetBackdrop(K.FLAT_EDGE)
	button:SetBackdropBorderColor(1, 0.82, 0, 0.35)
end

-- Every red button under a frame, its children's too.
function ui.FlattenAll(frame)
	for _, child in ipairs({ frame:GetChildren() }) do
		local normal = child.GetNormalTexture and child:GetNormalTexture()
		local path = normal and normal:GetTexture()
		if type(path) == "string" and path:lower():find("ui%-panel%-button%-up") then ui.Flatten(child) end
		ui.FlattenAll(child)
	end
end

-- A thin gold line across a panel, at y from its top.
function ui.Rule(f, y)
	local rule = f:CreateTexture(nil, "ARTWORK")
	rule:SetTexture("Interface\\Buttons\\WHITE8X8")
	rule:SetVertexColor(1, 0.82, 0, 0.18)
	rule:SetHeight(1)
	rule:SetPoint("TOPLEFT", 16, y)
	rule:SetPoint("TOPRIGHT", -16, y)
	return rule
end
local ROLE_BUTTON_ICONS = { tank = "Interface\\Icons\\Ability_Defend", heal = "Interface\\Icons\\Spell_Holy_FlashHeal",
	dps = "Interface\\Icons\\Ability_MeleeDamage" }
local BINDINGS = { { "asktank", "ASK_TANK" }, { "askheal", "ASK_HEAL" }, { "askdps", "ASK_DPS" }, { "follow", "FOLLOW" }, { "stay", "STAY" }, { "attack", "M_ATTACK" }, { "passive", "TOGGLE_PASSIVE" }, { "pull", "TOGGLE_PULL" },
	{ "dungeon", "DUNGEON" }, { "summon", "SUMMON" }, { "alts", "ALTS" }, { "release", "RELEASE" } }

local roleByName, badges, toasts = {}, {}, {}
local firstSeen, probedAt = {}, {}
local state = { order = "follow", passive = false, autoPull = true, probedTwice = {} }
local bar, buttons, overlays, toastFrames = nil, {}, {}, {}

local function Print(text)
	DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffSquidBots Manager|r: " .. text)
end

local function SetLanguage(lang)
	if lang ~= "fr" and lang ~= "en" then
		lang = (GetLocale() == "frFR") and "fr" or "en"
	end
	SquidBotsLiteDB.lang = lang
	L = STRINGS[lang]
	-- Names shown in the game's Key Bindings window (the bindings themselves are in Bindings.xml).
	BINDING_HEADER_SQUIDBOTSLITE = "SquidBots Manager"
	for _, binding in ipairs(BINDINGS) do
		_G["BINDING_NAME_SQUIDBOTSLITE_" .. string.upper(binding[1])] = L[binding[2]]
	end
	BINDING_NAME_SQUIDBOTSLITE_SPECS = L.SPECS
	BINDING_NAME_SQUIDBOTSLITE_TANKPULL = L.BIND_TANKPULL
	BINDING_NAME_SQUIDBOTSLITE_RECALLALL = L.BIND_RECALL
end

-- "autogear" makes new gear on the server and cannot be undone: one Yes/No first, for a bot or the whole group.
StaticPopupDialogs.SQUIDBOTSLITE_AUTOGEAR_GROUP = {
	text = "%s", button1 = YES, button2 = NO, timeout = 0, whileDead = 1, hideOnEscape = 1,
	OnAccept = function(self) if self.data then self.data() end end,
}
local function AskAutogear(text, send)
	StaticPopupDialogs.SQUIDBOTSLITE_AUTOGEAR_GROUP.text = text
	local dialog = StaticPopup_Show("SQUIDBOTSLITE_AUTOGEAR_GROUP")
	if dialog then dialog.data = send end
end

local function SendGroup(...)
	if GetNumPartyMembers() == 0 and GetNumRaidMembers() == 0 then
		Print(L.NOT_IN_GROUP)
		return false
	end
	local channel = GetNumRaidMembers() > 0 and "RAID" or "PARTY"
	for i = 1, select("#", ...) do
		SendChatMessage(select(i, ...), channel)
	end
	return true
end

-- Orders the addon whispers to a bot ("s junk", "repair", "mission status"...) stay out of the chat frame: the
-- player clicked a button, the "To [Alt]: ..." echo only adds noise. Typed whispers are never hidden.
local quietSent = {}
function SquidBotsLite_QuietWhisper(text, name)
	-- The echo comes back at once: 3 s is plenty, and a whisper typed by hand later is not hidden. Old keys go
	-- (a bot gone offline never echoes).
	local now = GetTime()
	for key, until_ in pairs(quietSent) do
		if until_ < now then quietSent[key] = nil end
	end
	quietSent[string.lower(name) .. "" .. text] = now + 3
	SendChatMessage(text, "WHISPER", nil, name)
end
ChatFrame_AddMessageEventFilter("CHAT_MSG_WHISPER_INFORM", function(_, _, message, target)
	local key = string.lower(target or "") .. "" .. (message or "")
	local until_ = quietSent[key]
	if until_ and GetTime() <= until_ then return true end
	quietSent[key] = nil
end)

local function Whisper(name, message)
	SquidBotsLite_QuietWhisper(message, name)
end

-- 3.7: only the addon's own question (its echo) and the answer it knows are hidden. From 3.4 to 3.5.1 every line of
-- the bot was, for 10 s: an AI answer or an error got lost. The realm never talks back to "co ?" or "stats" any more.
-- "No player named 'X' is currently playing.", in the client's language: the name, or nil.
do
	local text = type(ERR_CHAT_PLAYER_NOT_FOUND_S) == "string" and ERR_CHAT_PLAYER_NOT_FOUND_S or "No player named '%s' is currently playing."
	local pattern = "^" .. text:gsub("[%^%$%(%)%.%[%]%*%+%-%?]", "%%%0"):gsub("%%s", "(.-)", 1) .. "$"
	function SquidBotsLite_OfflineName(message) return message and message:match(pattern) end
end

-- The role a member queued as in the Dungeon Finder (3.3.5: three booleans; later clients: one word), else nil.
-- A bot the finder brings has no "Bot" surname and is no alt: this is the role it shows until it answers "co ?".
local function LfgRole(unit)
	if not unit or not UnitGroupRolesAssigned then return end
	local tank, heal, dps = UnitGroupRolesAssigned(unit)
	if type(tank) == "string" then return ({ TANK = "tank", HEALER = "heal", DAMAGER = "dps" })[tank] end
	return tank and "tank" or heal and "heal" or dps and "dps" or nil
end

local function SetRoleIcon(texture, role)
	local c = role and ROLE_COORDS[role]
	if c then
		texture:SetTexture(K.ROLE_ICON)
		texture:SetTexCoord(c[1], c[2], c[3], c[4])
		texture:Show()
	else
		texture:Hide()
	end
end

local function FindChannel()
	local list = { GetChannelList() }
	local joined, i = {}, 1
	while i <= #list do
		if type(list[i]) == "number" and type(list[i + 1]) == "string" then
			table.insert(joined, { id = list[i], name = list[i + 1] })
			i = i + 2
		else
			i = i + 1
		end
	end
	local wanted = {}
	if SquidBotsLiteDB.channel and SquidBotsLiteDB.channel ~= "" then
		table.insert(wanted, SquidBotsLiteDB.channel)
	end
	for _, name in ipairs(CHANNELS) do
		table.insert(wanted, name)
	end
	for _, want in ipairs(wanted) do
		for _, channel in ipairs(joined) do
			-- A plain prefix: a channel name may hold "-", "." or "(", which a pattern would read.
			if string.lower(channel.name):find(string.lower(want), 1, true) == 1 then
				return channel.id, channel.name
			end
		end
	end
end

-- 3.0: "lfg bot ..." goes in the Zone or Newcomers channel (the server listens there). Not in one: the addon joins
-- the chosen one (/sbl channel) or Newcomers, shows it in the main chat frame, and sends once the client lists it.
local joinWait = CreateFrame("Frame")
joinWait.WAIT = 5
joinWait:Hide()
local function SendLfg(message, after)
	local id, name = FindChannel()
	if id then
		SendChatMessage(message, "CHANNEL", nil, id)
		K.askedAt = GetTime()
		Print(string.format(L.ASKED, name, message))
		if after then after() end
		return
	end
	local want = (SquidBotsLiteDB.channel and SquidBotsLiteDB.channel ~= "") and SquidBotsLiteDB.channel or "Newcomers"
	if joinWait:IsShown() then
		-- Already joining: this ask replaces the one waiting.
		joinWait.message, joinWait.after = message, after
		return
	end
	JoinChannelByName(want, nil, DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME:GetID())
	if DEFAULT_CHAT_FRAME and ChatFrame_AddChannel then ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, want) end
	Print(string.format(L.JOINING, want))
	joinWait.message, joinWait.after, joinWait.want, joinWait.untilAt = message, after, want, GetTime() + joinWait.WAIT
	joinWait:Show()
end
-- The wait for an offer after an ask (set below Ask).
local AskWait
joinWait:SetScript("OnUpdate", function(self)
	local id, name = FindChannel()
	if id then
		self:Hide()
		SendChatMessage(self.message, "CHANNEL", nil, id)
		K.askedAt = GetTime()
		Print(string.format(L.ASKED, name, self.message))
		if self.after then self.after() end
	elseif GetTime() > self.untilAt then
		self:Hide()
		Print(string.format(L.NO_CHANNEL, self.want, self.want))
	end
end)

local function Ask(roles)
	if SquidBotsLiteDB.gm then
		for role in roles:gmatch("%a+") do
			SquidBotsLite_Command(".playerbots coa " .. role)
		end
		return
	end
	SendLfg("lfg bot " .. roles, function() AskWait(roles) end)
end

-- The channel is public: one ask every 2 s for the keys, the menu, "Complete my group" and the classes together.
-- Another ask too soon is said, the same one again is just a double press.
function state.MayAsk(what)
	if state.askKeyAt and GetTime() - state.askKeyAt < 2 then
		if what ~= state.askKey then Print(L.ASK_SOON) end
		return
	end
	state.askKey, state.askKeyAt = what, GetTime()
	return true
end

-- The "Bots" menu's asks and their key bindings (no key set by default).
function SquidBotsLite_AskRole(role)
	if bar and state.MayAsk(role) then Ask(role) end
end

-- No offer at all for a role a while later: say why (the server only sends bots close to the player's level)
-- and what to do, instead of leaving the player waiting.
AskWait = function(roles)
	local asked = GetTime()
	state.askTimer = state.askTimer or CreateFrame("Frame")
	state.askTimer:SetScript("OnUpdate", function(frame)
		if GetTime() - asked < K.ASK_WAIT then return end
		frame:SetScript("OnUpdate", nil)
		local missing = {}
		for role in roles:gmatch("%a+") do
			local found = false
			for _, offer in ipairs(toasts) do
				if offer.role == role and offer.expires - K.OFFER_SECONDS >= asked then found = true end
			end
			if not found then table.insert(missing, L["ROLE_" .. string.upper(role)] or role) end
		end
		if #missing > 0 then Print(string.format(L.ASK_NONE, string.lower(table.concat(missing, ", ")))) end
	end)
end

-- 2.9.5: "lfg bot <class> <role>" (CoA Bots 2.9.5): one bot of a class, in the same channel as the other asks.
-- Up to 2 bots answer. The server allows one ask per class and account every CoaLfgClassCooldown seconds (60 by
-- default, the realm may change it) and answers an ask on cooldown by role only ("You can ask for a Tinker again in N s"): the addon keeps
-- the end of each class's cooldown (account-wide) and greys only that class, the others stay clickable.
-- ROLES: the roles the server can match for each class.
local lfgc = { COOLDOWN = 60, OFFER_WAIT = 20, ROLES = {
	Barbarian = { "dps" }, ["Witch Doctor"] = { "heal", "dps" }, Felsworn = { "tank", "dps" },
	["Witch Hunter"] = { "tank", "dps" }, Stormbringer = { "dps" }, ["Knight of Xoroth"] = { "tank", "dps" },
	Guardian = { "tank", "dps" }, Templar = { "tank", "dps" },
	-- Its tank spec (Eternal) is set aside by default (CoaExcludedSpecializations).
	Bloodmage = { "heal", "dps" }, Ranger = { "dps" }, Chronomancer = { "heal", "dps" }, Necromancer = { "dps" },
	Pyromancer = { "heal", "dps" }, Cultist = { "tank", "heal", "dps" }, Starcaller = { "tank", "heal", "dps" },
	["Sun Cleric"] = { "tank", "heal", "dps" }, Tinker = { "heal", "dps" }, Venomancer = { "tank", "heal", "dps" },
	Reaper = { "tank", "dps" }, Primalist = { "tank", "dps" }, Runemaster = { "dps" },
} }

-- The seconds left for a class, or nil. (2.9.5 RC1 kept one number for every class: dropped.)
function lfgc.Wait(class)
	local untils = SquidBotsLiteDB.lfgClassUntil
	if type(untils) ~= "table" then return end
	local left = untils[class] and untils[class] - time()
	if left and left > 0 and left <= 3600 then return math.ceil(left) end
end

function lfgc.SetUntil(class, at)
	if type(SquidBotsLiteDB.lfgClassUntil) ~= "table" then SquidBotsLiteDB.lfgClassUntil = {} end
	SquidBotsLiteDB.lfgClassUntil[class] = at
end

function lfgc.Send(class, role)
	if not state.MayAsk(class .. " " .. role) then return end
	SendLfg("lfg bot " .. string.lower(class) .. " " .. role, function()
		lfgc.asked = lfgc.asked or {}
		lfgc.asked[class] = GetTime()
	end)
end

-- The cooldown starts only once a class ask got an offer: an offer of that class soon after the ask starts it.
function lfgc.OnOffer(class)
	local at = class and lfgc.asked and lfgc.asked[class]
	if at and GetTime() - at < lfgc.OFFER_WAIT then
		lfgc.SetUntil(class, time() + lfgc.COOLDOWN - math.floor(GetTime() - at))
		lfgc.asked[class] = nil
	end
end

-- On cooldown the server says which class and how long is left (and answers by role): the exact count.
function lfgc.OnSystem(message)
	local class, left = message:match("^You can ask for an? (.+) again in (%d+) s")
	if not class then return end
	for _, name in ipairs(CLASSES) do
		if string.lower(name) == string.lower(class) then
			lfgc.SetUntil(name, time() + tonumber(left))
			if lfgc.asked then lfgc.asked[name] = nil end
		end
	end
end

function lfgc.Menu()
	local items = { { text = L.LFG_CLASS_TITLE, isTitle = true, notCheckable = true },
		{ text = L.LFG_EVERY, isTitle = true, notCheckable = true } }
	for _, class in ipairs(CLASSES) do
		local wait = lfgc.Wait(class)
		local roles = {}
		for _, role in ipairs(lfgc.ROLES[class] or { "tank", "heal", "dps" }) do
			table.insert(roles, { text = L["ROLE_" .. string.upper(role) .. "_SHORT"], notCheckable = true,
				func = function() lfgc.Send(class, role) end })
		end
		table.insert(items, { text = wait and string.format(L.LFG_WAIT, class, wait) or class, notCheckable = true, disabled = wait and true or nil,
			hasArrow = not wait, menuList = not wait and roles or nil })
	end
	return items
end

-- A menu closes on its own once the mouse has left it this many seconds (the game keeps it open otherwise).
K.MENU_HIDE_DELAY = 1
local menuFrame = CreateFrame("Frame", "SquidBotsLiteMenu", UIParent, "UIDropDownMenuTemplate")
-- The game closes a menu only on a click in the world, not over an addon window, and its own hide delay does
-- not apply to these menus: a menu of the addon closes a second after the mouse left it, or on a click on our panels.
-- A menu opens at the cursor, the mouse on its very edge (or beside it, when the game flips it near the screen
-- bottom): it was closed a second later while the player had not moved yet (2.9.1). The mouse now has to
-- enter it once (with a few pixels to spare) before leaving counts, and an untouched menu stays FIRST seconds.
local menuWatch = CreateFrame("Frame")
menuWatch.FIRST, menuWatch.MARGIN = 6, 6
menuWatch:Hide()
local function MouseOverMenu(list)
	local m = menuWatch.MARGIN
	return list and list:IsShown() and MouseIsOver(list, m, -m, -m, m)
end
menuWatch:SetScript("OnUpdate", function(self)
	local list1 = _G.DropDownList1
	if not list1 or not list1:IsShown() then self:Hide() return end
	local now = GetTime()
	if MouseOverMenu(list1) or MouseOverMenu(_G.DropDownList2) then
		self.entered, self.left = true, nil
	elseif not self.entered then
		-- The game's own countdown (the hide delay given to EasyMenu) waits too, if it already runs.
		if UIDropDownMenu_StopCounting then UIDropDownMenu_StopCounting(list1) end
		if now - self.opened > self.FIRST then
			CloseDropDownMenus()
			self:Hide()
		end
	else
		self.left = self.left or now
		if now - self.left > K.MENU_HIDE_DELAY then
			CloseDropDownMenus()
			self:Hide()
		end
	end
end)

function SquidBotsLite_WatchMenu()
	menuWatch.left, menuWatch.entered, menuWatch.opened = nil, nil, GetTime()
	menuWatch:Show()
end

local function ShowMenu(items)
	-- A second click on the button that opened it closes it.
	if _G.DropDownList1 and DropDownList1:IsShown() and UIDROPDOWNMENU_OPEN_MENU == menuFrame then
		CloseDropDownMenus()
		return
	end
	EasyMenu(items, menuFrame, "cursor", 0, 0, "MENU", K.MENU_HIDE_DELAY)
	SquidBotsLite_WatchMenu()
end

-- "trainer learn": the bot learns all that the player's target teaches it (class spells, a profession and its ranks).
local function TargetIsNpc()
	if UnitExists("target") and not UnitIsPlayer("target") then return true end
	Print(L.NO_TRAINER)
	return false
end

local ShowAlts, ShowSpecs
-- Dungeon clear (mod-dungeon-clear on the server): the player's own ".dc" commands, sent in /say like ".playerbots".
-- Whether the realm has the module is asked once a session: ".dc status" whispered to oneself, so that without
-- the module the line never shows in /say (the server pretends a command it lacks does not exist, and the
-- whisper comes back). The answer is kept out of the chat. dc.module: nil (not known yet), "on", "off" (installed,
-- DungeonClear.Enable = 0), "absent".
-- One table for all of it: the client allows 200 locals in a file's main chunk.
local dc = { module = nil, probeAt = nil, waitUntil = nil, pull = nil, PROBE_DELAY = 8, PROBE_WAIT = 5, HELLO_WAIT = 2, LINE_KEEP = 6,
	REPROBE_GAP = 10, ABSENT_KEEP = 60 }

-- The player's dot commands (.dc, .playerbots, .coaworld) are whispered to oneself, never said: the server runs a
-- command whatever the chat type, and one it lacks comes back as a whisper instead of being said in /say (an
-- account key said aloud). The echo (sent and, without the command, received) is kept out of the chat.
dc.sent = {}
function SquidBotsLite_Command(text)
	dc.sent[text] = GetTime()
	SendChatMessage(text, "WHISPER", nil, UnitName("player"))
end
for _, event in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM" }) do
	ChatFrame_AddMessageEventFilter(event, function(frame, kind, message, sender)
		local at = message and dc.sent[message]
		if not (at and sender == UnitName("player") and GetTime() - at < 10) then return end
		-- Come back as a whisper: the realm does not have it. Said once, in the addon's words.
		if kind == "CHAT_MSG_WHISPER" and frame == DEFAULT_CHAT_FRAME then
			dc.sent[message] = nil
			Print(string.format(L.CMD_UNKNOWN, message:match("^(%S+)") or message))
		end
		return true
	end)
end

function dc.Send(args)
	SquidBotsLite_Command(".dc " .. args)
end

-- 3.7: the same orders as addon messages, whispered to oneself: their answers ("DC" HELLO, DISABLED, STATUS, ERROR)
-- are the same in every language, when the sentences of ".dc" are translated by the realm.
function dc.Cmd(args)
	SendAddonMessage("DC", "CMD\t" .. args, "WHISPER", UnitName("player"))
end

-- Pause and Resume say which one they mean (".dc pause" only toggles): a click on Pause can no longer set off again
-- a clear that has just paused by itself. The button's label that changed under the mouse: that click is dropped.
function dc.Pause()
	local now = GetTime()
	if dc.flipAt and now - dc.flipAt < 0.5 then return end
	-- A safety only: the panel's button is off until a STATUS says a clear runs. Called with the state unknown, it asks
	-- for it first, and dc.OnAddon pauses only a clear that runs. No answer in 2 s: the next call goes as it is.
	if not dc.state and not dc.noHello and not (dc.stateAt and now - dc.stateAt >= 2) then
		if not dc.stateAt then
			dc.stateAt, dc.orderAt = now, now
			dc.Cmd("status\tsilent")
		end
		dc.pauseAt = now
		return
	end
	local resume = dc.state == "paused"
	if dc.noHello then
		dc.Send("pause")
	else
		dc.orderAt = now
		dc.Cmd("pause\t" .. (resume and "resume" or "pause"))
	end
	-- The tank's refusal (someone dead) only reaches the bot's master: said to the others by dc.Tick.
	dc.resumeUntil = resume and now + 5 or nil
end

-- ".dc on" needs to be inside a dungeon; the tank bot leads (a player tanking has no tank bot to lead).
function dc.Start()
	local inside, kind = IsInInstance()
	if not inside or (kind ~= "party" and kind ~= "raid") then
		Print(L.DC_NOT_IN_DUNGEON)
		return
	end
	-- 2.9.4: the clear moves the group and overrides the tank orders: Main tank goes off first (MainTank.lua).
	if SquidBotsLite_MainTankOffForDc then SquidBotsLite_MainTankOffForDc() end
	dc.Send("on")
end

function dc.Tick()
	if buttons.dungeon then
		buttons.dungeon.tip = (dc.module == "on" or dc.module == "off") and "TIP_DUNGEON_DC" or dc.noDc and "TIP_DUNGEON_NODC" or "TIP_DUNGEON"
	end
	-- The Dungeon button clicked while the answer was not known: the panel as soon as it is.
	if dc.openOnAnswer and dc.module then
		dc.openOnAnswer = nil
		if dc.module == "on" or dc.module == "off" then
			dc.ShowPanel()
		else
			dc.absentAt = GetTime()
			Print(dc.noDc and L.DC_NOT_INSTALLED or L.DC_ABSENT)
		end
	end
	-- 3.1.4: the server's capabilities (SQBW CAPS?), asked with the first probe; no answer (older server): as before.
	if not dc.capsAsked and dc.probeAt and GetTime() >= dc.probeAt and SquidBotsLite_World then
		dc.capsAsked = true
		SquidBotsLite_World.Send("CAPS?", "caps")
	end
	local now = GetTime()
	if dc.resumeUntil and now > dc.resumeUntil then
		dc.resumeUntil = nil
		if dc.enabled and dc.state == "paused" then Print(L.DC_STILL_PAUSED) end
	end
	if dc.module or not dc.probeAt then return end
	if not dc.waitUntil then
		if now < dc.probeAt then return end
		-- 3.7: the addon message first; ".dc status" only without an answer (no module, or one before 2.8.1).
		if not dc.helloUntil then
			dc.helloUntil, dc.lastProbe = now + dc.HELLO_WAIT, now
			dc.Cmd("hello")
			return
		end
		if now <= dc.helloUntil then return end
		dc.helloUntil, dc.noHello = nil, true
		dc.waitUntil, dc.lastProbe = now + dc.PROBE_WAIT, now
		SendChatMessage(".dc status", "WHISPER", nil, UnitName("player"))
	elseif now > dc.waitUntil then
		dc.module, dc.waitUntil = "absent", nil
	end
end

-- 3.1.4 (SquidBot 3c454edf): SQBW CAPS, "dc=0": no Dungeon Clear on this server, for sure (no probe, no panel,
-- the Dungeon button says so and offers the SquidBots dungeon mode). "dc=1": the module is there, its ".dc status"
-- probe tells on or off; a probe that missed it ("absent") is made again.
function SquidBotsLite_OnCaps(caps)
	if caps.dc == "0" then
		dc.noDc, dc.module, dc.waitUntil, dc.helloUntil = true, "absent", nil, nil
		if dc.panel then dc.panel:Hide() end
	elseif caps.dc == "1" then
		dc.noDc = nil
		if dc.module == "absent" then dc.module, dc.waitUntil, dc.probeAt = nil, nil, GetTime() end
	end
end

function dc.Probing()
	return dc.helloUntil or dc.waitUntil and GetTime() <= dc.waitUntil
end

function dc.InDungeon()
	local inside, kind = IsInInstance()
	return inside and (kind == "party" or kind == "raid")
end

-- 3.1: the probe again when the module is not known to be there (entering a dungeon, the group changing, the
-- Dungeon button). One probe, 8 s after loading, could miss: the module then stayed unknown and the button ran the
-- old dungeon mode. open: the panel opens on the answer.
function dc.Reprobe(open)
	if open then dc.openOnAnswer = true end
	-- The server said it has no Dungeon Clear: no probe again (the answer is said by dc.Tick).
	if dc.noDc then return end
	if dc.module == "on" or dc.module == "off" or dc.Probing() then return end
	local now = GetTime()
	-- Not before the first probe (the chat is not ready right after loading), nor too often on its own.
	if not dc.probeAt or (dc.probeAt > now and not dc.lastProbe) then return end
	if not open and dc.lastProbe and now - dc.lastProbe < dc.REPROBE_GAP then return end
	dc.module, dc.waitUntil, dc.probeAt = nil, nil, now
end

-- The probe's answers: a system line from the module, or the whisper back to oneself without it. The chat
-- frames see an event before our frame does, so their filter only reads, and the handler decides.
function dc.IsAnswer(message)
	return message:find("^mod%-dungeon%-clear is disabled on this server") or message == "No tank bot found in your group."
		or message == "Aucun bot tank dans ton groupe." or message == "Kein Tank-Bot in deiner Gruppe."
		or message == "This command must be used in-game."
end

-- An order of the player's (Start, Go...) just sent: its answer is never taken for the probe's and hidden.
function dc.JustOrdered()
	for text, at in pairs(dc.sent) do
		if text:find("^%.dc ") and GetTime() - at < 3 then return true end
	end
end

function dc.JustAnswered()
	return dc.Probing() or (dc.answeredAt and GetTime() - dc.answeredAt < 1)
end

-- "Tanky|cfff00000: why" or "Tanky, Other|cfff00000: why", a bot's words to its master: the words, when one of the
-- names is in the group. The colour is taken out first.
function dc.BotLine(message)
	local names, text = message:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):match("^([^:]+): (.+)$")
	for name in (names or ""):gmatch("[^,%s]+") do
		if name ~= UnitName("player") and SquidBotsLite_InGroup(name) then return text end
	end
end

function dc.OnSystem(message)
	local words = dc.BotLine(message)
	if words then
		dc.heard, dc.heardAt = words, GetTime()
		-- The master reads why the tank does not go on: no need for our own line after it.
		dc.resumeUntil = nil
	end
	if message:find("^mod%-dungeon%-clear is disabled on this server") then
		if dc.Probing() then dc.answeredAt = GetTime() end
		dc.module, dc.waitUntil, dc.helloUntil = "off", nil, nil
	elseif dc.Probing() and dc.IsAnswer(message) then
		dc.module, dc.waitUntil, dc.helloUntil, dc.answeredAt = "on", nil, nil, GetTime()
	end
end

function dc.OnWhisperBack(message, name)
	if message == ".dc status" and name == UnitName("player") and dc.Probing() then
		dc.module, dc.waitUntil, dc.helloUntil, dc.answeredAt = "absent", nil, nil, GetTime()
	end
end

-- 3.7: "Complete my group": one ask for the roles missing in a group of 5, then "Invite all" above the offers
-- (its functions are below CurrentRole).
local complete = { invited = {}, queue = {}, PENDING = 20 }

local function RecruitMenu()
	local items = {
		{ text = L.RECRUIT, isTitle = true, notCheckable = true },
		{ text = L.COMPLETE, notCheckable = true, func = function() complete.Start() end },
		{ text = L.ASK_TANK, notCheckable = true, func = function() SquidBotsLite_AskRole("tank") end },
		{ text = L.ASK_HEAL, notCheckable = true, func = function() SquidBotsLite_AskRole("heal") end },
		{ text = L.ASK_DPS, notCheckable = true, func = function() SquidBotsLite_AskRole("dps") end },
		{ text = L.ASK_ALL, notCheckable = true, func = function() SquidBotsLite_AskRole("tank heal dps") end },
		{ text = L.LFG_CLASS, notCheckable = true, func = function()
			-- The game closes its menus right after the click: the class list opens a frame later.
			lfgc.opener = lfgc.opener or CreateFrame("Frame")
			lfgc.opener:SetScript("OnUpdate", function(self)
				self:SetScript("OnUpdate", nil)
				ShowMenu(lfgc.Menu())
			end)
		end },
		-- The server answers with a system message: raid built, or how long to wait (players: 30 min).
		{ text = L.RAID_10, notCheckable = true, func = function() SquidBotsLite_Command(".playerbots coa raid 10") end },
		{ text = L.RAID_15, notCheckable = true, func = function() SquidBotsLite_Command(".playerbots coa raid 15") end },
		{ text = L.RAID_25, notCheckable = true, func = function() SquidBotsLite_Command(".playerbots coa raid 25") end },
		{ text = L.ALTS, notCheckable = true, func = function() ShowAlts() end },
		{ text = L.SPECS, notCheckable = true, func = function() ShowSpecs() end },
		{ text = L.GEAR, notCheckable = true, func = function()
			AskAutogear(L.GEAR_ASK_ALL, function() SendGroup("autogear") end)
		end },
		{ text = L.REPAIR, notCheckable = true, func = function() SendGroup("repair") end },
		{ text = L.TRAIN, notCheckable = true, func = function() if TargetIsNpc() then SendGroup("trainer learn") end end },
		-- "accept *": each bot takes every quest offered by the quest givers within reach of it (alts too).
		{ text = L.QUESTS, notCheckable = true, func = function() SendGroup("accept *") end },
		{ text = L.GATHER, hasArrow = true, notCheckable = true, menuList = {
			{ text = L.M_GATHER_SKILLUP, notCheckable = true, func = function() SendGroup("nc -gather all") end },
			{ text = L.M_GATHER_ALL, notCheckable = true, func = function() SendGroup("nc +gather all") end },
		} },
	}
	if SquidBotsLiteDB.gm then
		table.insert(items, { text = L.REGEAR, notCheckable = true, func = function() SquidBotsLite_Command(".playerbots coa regear") end })
	end
	return items
end

-- Set by the bar and by the menus alike, so the lit button always matches the last order sent.
local Highlight
local function SetOrder(order)
	state.order = order
	Highlight()
end

-- "co +passive" only holds the combat engine, while the tank's auto pull runs out of combat: a passive
-- tank would still pull, then stand there. So passive also stops its auto pull, and waking restores it
-- (it is on by default for a CoA tank).
local function SetPassive(on)
	if on then
		return SendGroup("co +passive", "@tank nc -coa auto pull")
	end
	return SendGroup("co -passive", state.autoPull and "@tank nc +coa auto pull" or "@tank nc -coa auto pull")
end

-- 3.7: Passive and Auto pull are kept for the character: after a /reload the bar said "Active" over bots still
-- passive. Forgotten once the player has been alone for a while (new bots start active, auto pull on).
state.ALONE = 10
function state.Save()
	SquidBotsLiteCharDB.bots = (state.passive or not state.autoPull) and { passive = state.passive, noPull = not state.autoPull } or nil
end
function state.Restore()
	local kept = SquidBotsLiteCharDB.bots
	if type(kept) ~= "table" then return end
	state.passive, state.autoPull = kept.passive == true, kept.noPull ~= true
end
function state.Tick(now)
	if GetNumPartyMembers() > 0 or GetNumRaidMembers() > 0 then state.aloneAt = nil return end
	state.aloneAt = state.aloneAt or now
	if now - state.aloneAt >= state.ALONE and (state.passive or not state.autoPull) then
		state.passive, state.autoPull = false, true
		state.Save()
		Highlight()
	end
end

-- The Auto pull button: passive bots keep it off until they wake, then the choice applies.
local function SetAutoPull(on)
	if not state.passive and not SendGroup(on and "@tank nc +coa auto pull" or "@tank nc -coa auto pull") then return false end
	state.autoPull = on
	state.Save()
	Highlight()
	return true
end

-- For every group order: follow, stay and tank attack already end "passive" on the bots, and "attack"
-- is ignored by a passive bot. So any order wakes the bots first, and the Passive button follows.
local function SendOrder(...)
	if state.passive then
		if not SetPassive(false) then return false end
		state.passive = false
		state.Save()
		Highlight()
	end
	return SendGroup(...)
end

-- Key binding: only the tank attacks the player's target (the "Orders by role" menu's first line).
function SquidBotsLite_TankPull()
	SendOrder("@tank attack")
end

local function ProfileMenu()
	local roleOrders = {
		{ text = L.R_TANK_ATTACK, notCheckable = true, func = function() SendOrder("@tank attack") end },
		{ text = L.R_DPS_ATTACK, notCheckable = true, func = function() SendOrder("@dps attack") end },
		{ text = L.R_HEAL_FOLLOW, notCheckable = true, func = function() SendOrder("@heal follow") end },
		{ text = L.R_HEAL_STAY, notCheckable = true, func = function() SendOrder("@heal stay") end },
		{ text = L.R_MELEE_FLEE, notCheckable = true, func = function() SendGroup("@melee flee") end },
	}
	local formations = {}
	for _, f in ipairs(FORMATIONS) do
		table.insert(formations, { text = L[f[2]], notCheckable = true, func = function() SendGroup("formation " .. f[1]) end })
	end
	return {
		{ text = L.PROFILES, isTitle = true, notCheckable = true },
		{ text = L.P_FARM, notCheckable = true, func = function() SendGroup("nc +grind,+loot,+food") end },
		{ text = L.P_STRICT, notCheckable = true, func = function()
			if SendOrder("nc +follow,-grind,-rpg,-move random", "follow") then SetOrder("follow") end
		end },
		{ text = L.P_DUNGEON, notCheckable = true, func = function()
			if SendOrder("co -wait for attack,+avoid aoe", "follow") then SetOrder("dungeon") end
		end },
		{ text = L.P_LEAVE_DUNGEON, notCheckable = true, func = function()
			if SendGroup("co -wait for attack,-avoid aoe,-mark rti") and state.order == "dungeon" then SetOrder("follow") end
		end },
		{ text = L.ROLE_ORDERS, hasArrow = true, notCheckable = true, menuList = roleOrders },
		{ text = L.FORMATION, hasArrow = true, notCheckable = true, menuList = formations },
		{ text = L.GEAR, notCheckable = true, func = function()
			AskAutogear(L.GEAR_ASK_ALL, function() SendGroup("autogear") end)
		end },
		{ text = L.REPAIR, notCheckable = true, func = function() SendGroup("repair") end },
	}
end

-- ---------------------------------------------------------------------------
-- Specializations: a bot's specialization (its role, rotation, talents and position follow), one by one or
-- the whole group balanced in a click
-- ---------------------------------------------------------------------------
-- "talents spec list" answers one line per specialization of the bot's class, "> " before the active one:
-- "> Houndmaster - damage, ranged", "  Black Knight - tank, close", ", support" after a damage dealer that
-- carries the group. "talents spec <name>" answers "Now Houndmaster - damage, ranged, running ...". Both work
-- on a player's own bots (alts, recruits, class bots) without any GM right, and an alt keeps the choice: the
-- server never overrides it. The lists come from the bots, so every class and the specs of a later release
-- show up without a table here.
-- Only members known to be bots are asked anything: one that answered like a bot ("co ?", a lfg offer, a
-- "joins as" line, a list) or carries the "Bot" surname. Nothing is switched blind: a role waits for the bot's
-- list.
-- A WotLK class has no CoA specialization: on a Warcraft Reborn realm every bot is one, with the three classic
-- trees of its class (Blizzard order). Their list is the table below, "wcr" asks the bot its tree and
-- "wcr spec <0-2>" switches it; an answer naming one of the class's trees (in English) gives the active one.
K.SPEC_WAIT, K.SPEC_HIDE, K.SPEC_REASK, K.REAPPLY_AFTER = 5, 8, 30, 1.5   -- seconds
local ROLE_WORDS = { tank = "tank", healer = "heal", damage = "dps" }
local ROLE_KEYS = { tank = "ROLE_TANK", heal = "ROLE_HEAL", dps = "ROLE_DPS" }
local ROLES = { "tank", "heal", "dps" }
local WOTLK_TOKENS = { WARRIOR = true, PALADIN = true, HUNTER = true, ROGUE = true, PRIEST = true, DEATHKNIGHT = true,
	SHAMAN = true, MAGE = true, WARLOCK = true, DRUID = true }
-- The classic trees, index 0 to 2 as "wcr spec" takes them: English name, French name, role.
local WCR_SPECS = {
	WARRIOR = { { "Arms", "Armes", "dps" }, { "Fury", "Fureur", "dps" }, { "Protection", "Protection", "tank" } },
	PALADIN = { { "Holy", "Sacré", "heal" }, { "Protection", "Protection", "tank" }, { "Retribution", "Vindicte", "dps" } },
	HUNTER = { { "Beast Mastery", "Maîtrise des bêtes", "dps" }, { "Marksmanship", "Précision", "dps" }, { "Survival", "Survie", "dps" } },
	ROGUE = { { "Assassination", "Assassinat", "dps" }, { "Combat", "Combat", "dps" }, { "Subtlety", "Finesse", "dps" } },
	PRIEST = { { "Discipline", "Discipline", "heal" }, { "Holy", "Sacré", "heal" }, { "Shadow", "Ombre", "dps" } },
	DEATHKNIGHT = { { "Blood", "Sang", "tank" }, { "Frost", "Givre", "dps" }, { "Unholy", "Impie", "dps" } },
	SHAMAN = { { "Elemental", "Élémentaire", "dps" }, { "Enhancement", "Amélioration", "dps" }, { "Restoration", "Restauration", "heal" } },
	MAGE = { { "Arcane", "Arcanes", "dps" }, { "Fire", "Feu", "dps" }, { "Frost", "Givre", "dps" } },
	WARLOCK = { { "Affliction", "Affliction", "dps" }, { "Demonology", "Démonologie", "dps" }, { "Destruction", "Destruction", "dps" } },
	DRUID = { { "Balance", "Équilibre", "dps" }, { "Feral Combat", "Combat farouche", "tank" }, { "Restoration", "Restauration", "heal" } },
}
-- The WotLK classes as the lfg offers name them (English), with their token and French name.
local WCR_CLASSES = {
	{ "Death Knight", "DEATHKNIGHT", "Chevalier de la mort" }, { "Warrior", "WARRIOR", "Guerrier" }, { "Paladin", "PALADIN", "Paladin" },
	{ "Hunter", "HUNTER", "Chasseur" }, { "Rogue", "ROGUE", "Voleur" }, { "Priest", "PRIEST", "Prêtre" },
	{ "Shaman", "SHAMAN", "Chaman" }, { "Mage", "MAGE", "Mage" }, { "Warlock", "WARLOCK", "Démoniste" }, { "Druid", "DRUID", "Druide" },
}
-- Set aside by the server (CoaExcludedSpecializations): nothing in the core lets Bloodmage Eternal tank.
local EXCLUDED_SPECS = { Eternal = true }
-- Orders the addon sends to one bot after a switch (the server resets its strategies), kept out of the chat.
local REAPPLY_ORDERS = { ["co +passive"] = true, ["nc -coa auto pull"] = true, ["co -wait for attack,+avoid aoe"] = true, stay = true }
K.SPEC_ROWS, K.SPEC_ROW_H = 10, 26   -- 3.7: 10 rows, the rest of a raid scrolls
local knownBot = {}
-- 3.0: who is a bot, asked to the server instead of read from the name (AiPlayerbot.CoaBotSurname 0 or 2 gives
-- random bots no "Bot" surname, or a common one). The addon sends "WHO?" on the group's addon channel (SQBA, unseen
-- by players); each bot of the group whispers back "IAM <random|alt> <master|->". Kept per realm. The " Bot"
-- surname still tells too (a realm answers only with CoaBotIdentify = 1 or CoaBotSurname ~= 1, older ones never). Nothing is ever whispered to a member that
-- is not known as a bot. Protocol: docs/BOT-DETECTION-3.0.md.
local who = { asked = 0, ASK_GAP = 10, RETRY = 300, askedName = {} }

function who.Store()
	SquidBotsLiteDB.botKind = SquidBotsLiteDB.botKind or {}
	local realm = GetRealmName() or "?"
	SquidBotsLiteDB.botKind[realm] = SquidBotsLiteDB.botKind[realm] or {}
	local store = SquidBotsLiteDB.botKind[realm]
	-- Once a session: past 400 random bots met, they are forgotten (asked again when met); the alts stay.
	if not who.pruned then
		who.pruned = true
		local randoms = 0
		for _, kind in pairs(store) do if kind == "random" then randoms = randoms + 1 end end
		if randoms > 400 then
			for name, kind in pairs(store) do if kind == "random" then store[name] = nil end end
		end
	end
	return store
end

function who.Supported()
	return SquidBotsLiteDB.whoRealms and SquidBotsLiteDB.whoRealms[GetRealmName() or "?"] == true
end

-- "random", "alt", or nil (not known as a bot).
function who.Kind(name)
	if not name then return end
	local kind = who.Store()[name]
	if kind then return kind end
	-- A player's name has no space: "X Bot" is always a bot (a realm may answer WHO? or not: CoaBotIdentify).
	if name:find(" Bot$") then return "random" end
end

-- 3.5: in a battleground or an arena the group's channel is BATTLEGROUND, and a member known as a bot but of unknown
-- role is asked too: nothing is whispered there (the "co ?" probe stays off), a realm that adds the role to its
-- answer ("IAM <kind> <master> <tank|heal|dps>") fills the role icons without a word in the chat.
function who.Channel(raid)
	local _, instanceType = IsInInstance()
	if instanceType == "pvp" or instanceType == "arena" then return "BATTLEGROUND", true end
	return raid and "RAID" or "PARTY", false
end

function who.Ask()
	local raid = GetNumRaidMembers() > 0
	if not raid and GetNumPartyMembers() == 0 then return end
	local now = GetTime()
	-- 3.7: too soon after the last question: asked at the end of the wait, not at the group's next change.
	if now - who.asked < who.ASK_GAP then who.again = who.asked + who.ASK_GAP return end
	who.again = nil
	local channel, pvp = who.Channel(raid)
	local store, unknown = who.Store(), {}
	local count = raid and GetNumRaidMembers() or GetNumPartyMembers()
	for i = 1, count do
		local name = UnitName((raid and "raid" or "party") .. i)
		-- Not named yet by the client: looked at again.
		if not name or name == UNKNOWNOBJECT then who.again = now + who.ASK_GAP end
		if name and name ~= UNKNOWNOBJECT and name ~= UnitName("player") and (not store[name] or (pvp and not roleByName[name]))
			and not (who.askedName[name] and now - who.askedName[name] < who.RETRY) then
			table.insert(unknown, name)
		end
	end
	if #unknown == 0 then return end
	who.asked = now
	for _, name in ipairs(unknown) do who.askedName[name] = now end
	SendAddonMessage("SQBA", "WHO?", channel)
end

function who.OnAddon(prefix, message, channel, sender)
	if prefix ~= "SQBA" or channel ~= "WHISPER" or not sender then return end
	-- Only a group member that "WHO?" was just asked about: anyone on the realm can whisper an addon message.
	local asked = who.askedName[sender]
	if not (asked and GetTime() - asked < 60 and SquidBotsLite_InGroup(sender)) then return end
	local kind = message and message:match("^IAM\t(%a+)")
	if kind ~= "random" and kind ~= "alt" then return end
	who.Store()[sender] = kind
	knownBot[sender] = true
	-- 3.5: a fourth field, when the realm sends it, is the bot's role.
	local role = message:match("^IAM	%a+	[^	]*	(%a+)")
	if (role == "tank" or role == "heal" or role == "dps") and not roleByName[sender] then roleByName[sender] = role end
	SquidBotsLiteDB.whoRealms = SquidBotsLiteDB.whoRealms or {}
	SquidBotsLiteDB.whoRealms[GetRealmName() or "?"] = true
end

who.frame = CreateFrame("Frame")
for _, event in ipairs({ "CHAT_MSG_ADDON", "PARTY_MEMBERS_CHANGED", "RAID_ROSTER_UPDATE", "PLAYER_ENTERING_WORLD" }) do
	who.frame:RegisterEvent(event)
end
who.frame:SetScript("OnEvent", function(_, event, ...)
	if not SquidBotsLiteDB then return end
	if event == "CHAT_MSG_ADDON" then who.OnAddon(...) else who.Ask() end
end)
function who.Tick()
	if who.again and GetTime() >= who.again then
		who.again = nil
		who.Ask()
	end
end
local specsByName, specAskedAt, specHideUntil, pendingRole, reapplyAt, specAskedOnce, specSilent = {}, {}, {}, {}, {}, {}, {}
local specsFrame, specRows = nil, {}
local balancePending

-- A party member's unit id, or nil.
local function UnitOf(name)
	for i = 1, 4 do
		if UnitName("party" .. i) == name then return "party" .. i end
	end
	-- In a raid, party1-4 hold only the player's own subgroup.
	for i = 1, GetNumRaidMembers() do
		if UnitName("raid" .. i) == name then return "raid" .. i end
	end
end

-- The group's leader: in a raid the roster says it (rank 2), in a party UnitIsPartyLeader.
local function IsGroupLeader(name)
	local raid = GetNumRaidMembers()
	if raid > 0 then
		for i = 1, raid do
			local member, rank = GetRaidRosterInfo(i)
			if member == name then return rank == 2 end
		end
		return false
	end
	if name == UnitName("player") then return IsPartyLeader() == 1 or IsPartyLeader() == true end
	local unit = UnitOf(name)
	return unit and UnitIsPartyLeader(unit) and true or false
end

-- The WotLK class token of a party member (a Warcraft Reborn bot, or an alt of an old class), else nil.
local function WcrToken(name)
	local unit = UnitOf(name)
	if not unit then return end
	local _, token = UnitClass(unit)
	if token and WOTLK_TOKENS[token] then return token end
end

-- A bot of the player's group, CoA class or WotLK class alike.
local function IsCoaBot(name)
	-- An alt of this account (seen offline in My alts, or logged in by the player) is a bot of theirs too.
	return knownBot[name] or who.Kind(name) ~= nil or (SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[name]) == true
end
function SquidBotsLite_IsBot(name) return name and IsCoaBot(name) end
-- The player, or a member of the player's party or raid (any subgroup).
function SquidBotsLite_InGroup(name)
	return name ~= nil and (name == UnitName("player") or UnitOf(name) ~= nil)
end
function SquidBotsLite_BotKind(name) return who.Kind(name) end

-- The three trees of a WotLK class bot, named in the addon's language: no list to wait for.
local function WcrList(token)
	local list, fr = {}, SquidBotsLiteDB.lang == "fr"
	for i, tree in ipairs(WCR_SPECS[token]) do
		table.insert(list, { name = fr and tree[2] or tree[1], en = tree[1], index = i - 1, role = tree[3] })
	end
	return list
end

-- True when the question went out: a member not known as a bot yet is asked once it is (TickSpecs).
local function AskSpecs(name)
	if not IsCoaBot(name) then return false end
	specAskedAt[name] = GetTime()
	specAskedOnce[name] = GetTime()
	specSilent[name] = nil
	specHideUntil[name] = GetTime() + K.SPEC_HIDE
	local token = WcrToken(name)
	if token then
		local info = specsByName[name]
		if not info or info.wcr ~= token then specsByName[name] = { list = WcrList(token), wcr = token } end
		Whisper(name, "wcr")
	else
		Whisper(name, "talents spec list")
	end
	return true
end

local function SpecOf(name, specName)
	local info = specsByName[name]
	if not info or not specName then return end
	for _, spec in ipairs(info.list) do
		if spec.name == specName then return spec end
	end
end

local function CurrentRole(name)
	local info = specsByName[name]
	local spec = info and SpecOf(name, info.current)
	return spec and spec.role or roleByName[name]
end

-- What a group of 5 misses: one tank, one healer, damage for the rest. The player counts in the role set in the
-- Specializations panel. A member of unknown role takes a place as damage, and is named. A bot invited a moment
-- ago counts already. nil and a string key when nothing can be asked.
function complete.Plan()
	if GetNumRaidMembers() > 0 then return nil, "COMPLETE_RAID" end
	local me = UnitName("player")
	if GetNumPartyMembers() > 0 and not IsGroupLeader(me) then return nil, "COMPLETE_LEAD" end
	local have, unknown, free, now = { tank = 0, heal = 0, dps = 0 }, {}, 4, GetTime()
	local mine = SquidBotsLiteDB.myRole or "dps"
	have[mine] = have[mine] + 1
	local inGroup = {}
	for i = 1, GetNumPartyMembers() do
		local name = UnitName("party" .. i)
		free = free - 1
		if name then inGroup[name] = true end
		local role = name and (CurrentRole(name) or LfgRole("party" .. i))
		if role then have[role] = have[role] + 1 else table.insert(unknown, name or "?") end
	end
	for name, invite in pairs(complete.invited) do
		if inGroup[name] or now - invite.at > complete.PENDING then
			complete.invited[name] = nil
		else
			free = free - 1
			have[invite.role] = have[invite.role] + 1
		end
	end
	local need = {}
	free = math.max(0, free)
	need.tank = math.min(free, have.tank > 0 and 0 or 1)
	need.heal = math.min(free - need.tank, have.heal > 0 and 0 or 1)
	need.dps = free - need.tank - need.heal
	return need, nil, unknown, free
end

function complete.Words(need)
	local parts = {}
	for _, role in ipairs({ "tank", "heal", "dps" }) do
		if need[role] > 0 then table.insert(parts, need[role] .. " " .. string.lower(L["ROLE_" .. string.upper(role)])) end
	end
	return table.concat(parts, ", ")
end

function complete.Start()
	local need, why, unknown, free = complete.Plan()
	if not need then Print(L[why]) return end
	if free == 0 then Print(L.COMPLETE_FULL) return end
	if not state.MayAsk("complete") then return end
	Print(string.format(L.COMPLETE_ASK, L["ROLE_" .. string.upper(SquidBotsLiteDB.myRole or "dps")], complete.Words(need)))
	if #unknown > 0 then Print(string.format(L.COMPLETE_UNKNOWN, table.concat(unknown, ", "))) end
	local roles = {}
	for _, role in ipairs({ "tank", "heal", "dps" }) do
		-- One word per role is enough in the channel (up to 3 damage offers come); a GM's command makes one bot each.
		for _ = 1, SquidBotsLiteDB.gm and need[role] or math.min(1, need[role]) do table.insert(roles, role) end
	end
	if not SquidBotsLiteDB.gm then complete.untilAt = GetTime() + K.OFFER_SECONDS end
	Ask(table.concat(roles, " "))
end

-- The offers that fill the missing roles, in the order they are shown.
function complete.Pick(need)
	local left, picked = { tank = need.tank, heal = need.heal, dps = need.dps }, {}
	for _, offer in ipairs(complete.Order()) do
		if not complete.invited[offer.name] and (left[offer.role] or 0) > 0 then
			left[offer.role] = left[offer.role] - 1
			table.insert(picked, offer)
		end
	end
	return picked
end

function complete.Invite(name)
	for _, offer in ipairs(toasts) do
		if offer.name == name then complete.invited[name] = { role = offer.role, at = GetTime() } end
	end
	InviteUnit(name)
end

function complete.InviteAll()
	local need = complete.Plan()
	if need then complete.queue = complete.Pick(need) end
end

-- With the offers' refresh, every 0.3 s: one invitation at a time, then the button and what is still missing.
function complete.Tick()
	local offer = table.remove(complete.queue, 1)
	if offer then
		for _, still in ipairs(toasts) do
			if still.name == offer.name then complete.Invite(offer.name) break end
		end
	end
	local button = complete.button
	if not button then return end
	if not complete.untilAt then button:Hide() return end
	if GetNumPartyMembers() >= 4 and GetNumRaidMembers() == 0 then
		-- Full: the offers left over could not be invited any more.
		complete.untilAt, complete.queue = nil, {}
		for i = #toasts, 1, -1 do table.remove(toasts, i) end
		Print(L.COMPLETE_DONE)
		button:Hide()
		return
	end
	if #toasts == 0 and GetTime() > complete.untilAt then complete.untilAt = nil end
	local need, _, unknown = complete.Plan()
	if not need or #toasts == 0 then button:Hide() return end
	local count = #complete.Pick(need)
	button:SetText(string.format(L.INVITE_ALL, count))
	if count > 0 and #complete.queue == 0 then button:Enable() else button:Disable() end
	local words = complete.Words(need)
	local text = words ~= "" and string.format(L.COMPLETE_MISSING, words) or ""
	if #unknown > 0 then text = text .. "\n|cffffcc00" .. string.format(L.COMPLETE_UNKNOWN_SHORT, table.concat(unknown, ", ")) .. "|r" end
	button.info:SetText(text)
	button:ClearAllPoints()
	button:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 12 + #toasts * 36)
	button:Show()
end

-- The specializations of a role a bot can play, the ones set aside by the server left out.
local function SpecsForRole(name, role)
	local found = {}
	local info = specsByName[name]
	if info then
		for _, spec in ipairs(info.list) do
			if spec.role == role and not EXCLUDED_SPECS[spec.name] then table.insert(found, spec) end
		end
	end
	return found
end

-- The specialization a bot last played in each role, kept between sessions: switching a tank back to damage
-- gives it its own damage specialization again, not the first of the list.
local function Remember(name, specName, role)
	SquidBotsLiteDB.altInfo = SquidBotsLiteDB.altInfo or {}
	SquidBotsLiteDB.altInfo[name] = SquidBotsLiteDB.altInfo[name] or {}
	SquidBotsLiteDB.altInfo[name].spec, SquidBotsLiteDB.altInfo[name].role = specName, role
	SquidBotsLiteDB.altInfo[name].noSpec = nil
	SquidBotsLiteDB.lastSpec = SquidBotsLiteDB.lastSpec or {}
	SquidBotsLiteDB.lastSpec[name] = SquidBotsLiteDB.lastSpec[name] or {}
	SquidBotsLiteDB.lastSpec[name][role] = specName
end

-- The switch shows at once: the server drops an answer identical to one it sent less than 2 s before, so a
-- quick Tank > Damage > Tank would never hear the last "Now ...".
local function PickSpec(name, specName)
	local spec = SpecOf(name, specName)
	if not spec then return end
	specsByName[name].current = specName
	roleByName[name] = spec.role
	Remember(name, specName, spec.role)
	specHideUntil[name] = GetTime() + K.SPEC_HIDE
	reapplyAt[name] = GetTime() + K.REAPPLY_AFTER
	if spec.index then
		Whisper(name, "wcr spec " .. spec.index)
	else
		Whisper(name, "talents spec " .. specName)
	end
end

-- A role: nothing if the bot already plays it, else the specialization it last played in that role, else
-- its first one. Without its list yet, the bot is asked and the role waits for the answer (a WotLK class bot
-- has its list at once).
local function PickRole(name, role)
	if not specsByName[name] then
		AskSpecs(name)
		if not (specsByName[name] and specsByName[name].wcr) then
			pendingRole[name] = role
			return
		end
	end
	if CurrentRole(name) == role then return end
	local specs = SpecsForRole(name, role)
	local last = SquidBotsLiteDB.lastSpec and SquidBotsLiteDB.lastSpec[name] and SquidBotsLiteDB.lastSpec[name][role]
	for _, spec in ipairs(specs) do
		if spec.name == last then
			PickSpec(name, last)
			return
		end
	end
	if specs[1] then
		PickSpec(name, specs[1].name)
	else
		Print(string.format(L.SPEC_NO_ROLE, name, L[ROLE_KEYS[role]]))
	end
end

-- The server resets a bot's strategies on a switch: the bar's state is given back to that bot.
local function Reapply(name)
	specHideUntil[name] = GetTime() + K.SPEC_HIDE
	if state.passive then
		Whisper(name, "co +passive")
		if CurrentRole(name) == "tank" then Whisper(name, "nc -coa auto pull") end
	elseif not state.autoPull and CurrentRole(name) == "tank" then
		Whisper(name, "nc -coa auto pull")
	end
	if state.order == "dungeon" then
		Whisper(name, "co -wait for attack,+avoid aoe")
	elseif state.order == "stay" then
		Whisper(name, "stay")
	end
end

local function PartyNames()
	-- 3.7: the whole raid (party1-4 are only the player's own subgroup there).
	local names, raid, me = {}, GetNumRaidMembers(), UnitName("player")
	for i = 1, raid > 0 and raid or 4 do
		local name = UnitName((raid > 0 and "raid" or "party") .. i)
		if name and name ~= UNKNOWNOBJECT and name ~= me then table.insert(names, name) end
	end
	return names
end

-- One tank and one healer (the player's own role and the known role of members without a list counted),
-- everyone else damage. A role goes first to a bot that already plays it, then to the bot with the fewest
-- other key roles to offer, so that the only bot able to heal is not made the tank. Members without a list
-- (humans, silent bots) are never switched. In a raid the server's raid command sets the roles.
local function BalanceGroup()
	if GetNumRaidMembers() > 0 then
		Print(L.BALANCE_RAID)
		return
	end
	local members = PartyNames()
	if #members == 0 then
		Print(L.SPECS_NONE)
		return
	end
	if not balancePending then
		local asked = false
		for _, name in ipairs(members) do
			if not specsByName[name] and IsCoaBot(name) then
				asked = true
				AskSpecs(name)
			end
		end
		if asked then
			balancePending = GetTime()
			Print(L.BALANCE_WAIT)
			return
		end
	end
	balancePending = nil
	local bots, filled = {}, { [SquidBotsLiteDB.myRole or "dps"] = true }
	for _, name in ipairs(members) do
		if specsByName[name] then
			table.insert(bots, name)
		elseif roleByName[name] then
			filled[roleByName[name]] = true
		end
	end
	local assigned = {}
	for _, role in ipairs({ "tank", "heal" }) do
		if not filled[role] then
			local best, bestScore
			for _, name in ipairs(bots) do
				if not assigned[name] and #SpecsForRole(name, role) > 0 then
					local current = CurrentRole(name)
					local score = current == role and -10 or 0
					for _, other in ipairs({ "tank", "heal" }) do
						if other ~= role then
							if #SpecsForRole(name, other) > 0 then score = score + 1 end
							if current == other then score = score + 5 end
						end
					end
					if not bestScore or score < bestScore then best, bestScore = name, score end
				end
			end
			if best then
				assigned[best] = role
			else
				Print(string.format(L.BALANCE_MISSING, L[ROLE_KEYS[role]]))
			end
		end
	end
	local parts = {}
	for _, name in ipairs(bots) do
		local role = assigned[name] or "dps"
		PickRole(name, role)
		table.insert(parts, name .. " " .. L[ROLE_KEYS[role]])
	end
	if #parts > 0 then Print(string.format(L.BALANCE_DONE, table.concat(parts, ", "))) end
end

-- The parsed list of a "talents spec list" answer, or nil when the message is not one: every line must read
-- "[>] Name - role, position[, support]".
local function ParseSpecList(message)
	local list, current = {}, nil
	for line in (message .. "\n"):gmatch("([^\n]*)\n") do
		if strtrim(line) ~= "" then
			local mark, name, roleWord, rest = line:match("^%s*(>?)%s*(.-)%s+%-%s+(%a+),%s*%a+(.*)$")
			if not name or not ROLE_WORDS[roleWord] or name == "" then return end
			table.insert(list, { name = name, role = ROLE_WORDS[roleWord], support = rest:find("support", 1, true) ~= nil })
			if mark == ">" then current = name end
		end
	end
	if #list > 0 then return list, current end
end

local function ParseNow(message)
	local picked, word = message:match("^Now (.-) %- (%a+),")
	if picked and ROLE_WORDS[word] then return picked, ROLE_WORDS[word] end
end

-- The tree a WotLK class bot names in its answer to "wcr" or "wcr spec <n>", read only for a few seconds after
-- the addon asked: the one tree of its class named, else the one marked active (">", "*", "active", "current"),
-- else the index after "spec".
local function ParseWcr(name, message)
	local info = specsByName[name]
	if not (info and info.wcr) or not specHideUntil[name] or GetTime() > specHideUntil[name] then return end
	-- The answer to "co ?" names strategies such as "frost" or "holy": not a tree.
	if message:find("^Strategies: ") then return end
	-- "wcr spec <n>" is followed by the list of the trees ("spec 0: Holy (heal)"), the active one marked ">spec":
	-- a list line only lists, it is hidden without changing the spec read from the "WCR spec <n>:" header.
	if message:find("^%s*>?%s*spec%s*%d") then return nil, true end
	local function TreeIn(text)
		local found, count = nil, 0
		local lower = string.lower(text)
		for _, spec in ipairs(info.list) do
			local word = string.lower(spec.en)
			if lower:find(word, 1, true) or (spec.en == "Feral Combat" and lower:find("feral", 1, true)) then
				found, count = spec, count + 1
			end
		end
		return found, count
	end
	local found, count = TreeIn(message)
	if count == 1 then return found end
	if count > 1 then
		for part in (message .. "\n"):gmatch("([^,;|\n]+)") do
			local lower = string.lower(part)
			if part:find(">", 1, true) or part:find("*", 1, true) or lower:find("active", 1, true) or lower:find("current", 1, true) then
				local spec, n = TreeIn(part)
				if n == 1 then return spec end
			end
		end
	end
	local index = tonumber(string.lower(message):match("spec%s*[:=]?%s*(%d)"))
	if index and info.list[index + 1] then return info.list[index + 1] end
end

-- An answer of a bot about its specializations: true when it was one.
local function OnSpecReply(message, sender)
	local tree, listLine = ParseWcr(sender, message)
	if listLine then return true end
	if tree then
		knownBot[sender] = true
		local info = specsByName[sender]
		local asked = specAskedAt[sender] ~= nil
		specAskedAt[sender] = nil
		info.current = tree.name
		roleByName[sender] = tree.role
		Remember(sender, tree.name, tree.role)
		if not asked then Print(string.format(L.SPEC_NOW, sender, tree.name, L[ROLE_KEYS[tree.role]])) end
		if pendingRole[sender] then
			local wanted = pendingRole[sender]
			pendingRole[sender] = nil
			PickRole(sender, wanted)
		end
		return true
	end
	local picked, role = ParseNow(message)
	if picked then
		knownBot[sender] = true
		local info = specsByName[sender]
		if info then info.current = picked end
		roleByName[sender] = role
		Remember(sender, picked, role)
		Print(string.format(L.SPEC_NOW, sender, picked, L[ROLE_KEYS[role]]))
		return true
	end
	if not specAskedAt[sender] then return false end
	local list, current = ParseSpecList(message)
	if not list then return false end
	knownBot[sender] = true
	specAskedAt[sender] = nil
	specsByName[sender] = { list = list, current = current }
	-- A character rushed with .level has specializations to pick, none active: My alts says so.
	SquidBotsLiteDB.altInfo = SquidBotsLiteDB.altInfo or {}
	SquidBotsLiteDB.altInfo[sender] = SquidBotsLiteDB.altInfo[sender] or {}
	SquidBotsLiteDB.altInfo[sender].noSpec = current == nil or nil
	if current == nil then SquidBotsLiteDB.altInfo[sender].spec = nil end
	local active = SpecOf(sender, current)
	if active then
		roleByName[sender] = active.role
		Remember(sender, active.name, active.role)
	end
	if pendingRole[sender] then
		local wanted = pendingRole[sender]
		pendingRole[sender] = nil
		PickRole(sender, wanted)
	end
	return true
end

-- Only the addon's own questions and orders, and the exact answers, stay out of the chat, for a few seconds
-- after it asked; an error ("I have no specialization called ...", "I cannot switch to ...") still shows.
local function HideSpecChat(_, event, message, name)
	local untilTime = specHideUntil[name]
	if not untilTime or GetTime() > untilTime then return end
	if event == "CHAT_MSG_WHISPER_INFORM" then
		return message:find("^talents spec ") ~= nil or message == "wcr" or message:find("^wcr spec %d$") ~= nil
			or REAPPLY_ORDERS[message] ~= nil
	end
	return ParseWcr(name, message) ~= nil or ParseNow(message) ~= nil or ParseSpecList(message) ~= nil
end
-- A bot answers on the channel of the last order it got within a second, so the group channels too.
for _, e in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER",
	"CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER" }) do
	ChatFrame_AddMessageEventFilter(e, HideSpecChat)
end

local function SpecMenu(name)
	local items = { { text = L.SPEC_MENU, isTitle = true, notCheckable = true } }
	local info = specsByName[name]
	if info then
		for _, role in ipairs(ROLES) do
			table.insert(items, { text = L[ROLE_KEYS[role]], disabled = #SpecsForRole(name, role) == 0,
				checked = CurrentRole(name) == role, func = function() PickRole(name, role) end })
		end
		table.insert(items, { text = name, isTitle = true, notCheckable = true })
		if SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[name] then
			table.insert(items, { text = "|cffaaaaaa" .. L.SPEC_ALT_NOTE .. "|r", notCheckable = true, disabled = true })
		end
		for _, spec in ipairs(info.list) do
			local label = spec.name .. " |cffaaaaaa(" .. L[ROLE_KEYS[spec.role]] .. (spec.support and ", " .. L.SUPPORT or "") .. ")|r"
			table.insert(items, { text = label, checked = spec.name == info.current, disabled = EXCLUDED_SPECS[spec.name],
				func = function() PickSpec(name, spec.name) end })
		end
	elseif IsCoaBot(name) then
		table.insert(items, { text = specAskedAt[name] and L.SPECS_WAIT or L.SPEC_ASK, notCheckable = true,
			disabled = specAskedAt[name] ~= nil, func = function() AskSpecs(name) end })
	else
		table.insert(items, { text = L.SPECS_NOT_BOT, notCheckable = true, disabled = true })
	end
	table.insert(items, { text = L.SPEC_OPEN, notCheckable = true, func = function() ShowSpecs() end })
	return items
end

local function RefreshSpecs()
	if not specsFrame or not specsFrame:IsShown() then return end
	local members = PartyNames()
	FauxScrollFrame_Update(specsFrame.scroll, #members, K.SPEC_ROWS, K.SPEC_ROW_H)
	local offset = FauxScrollFrame_GetOffset(specsFrame.scroll)
	for i, row in ipairs(specRows) do
		local name = members[offset + i]
		row.botName = name
		if name then
			local info = specsByName[name]
			local spec = info and SpecOf(name, info.current)
			row.name:SetText(name)
			if spec then
				row.spec:SetText(spec.name)
			elseif specAskedAt[name] then
				row.spec:SetText(L.SPECS_WAIT)
			elseif not IsCoaBot(name) then
				row.spec:SetText(L.SPECS_NOT_BOT)
			else
				row.spec:SetText((not info and specSilent[name]) and L.SPECS_NO_REPLY or L.SPEC_UNKNOWN)
			end
			for _, role in ipairs(ROLES) do
				local button = row[role]
				button.can = info ~= nil and #SpecsForRole(name, role) > 0
				button.icon:SetDesaturated(not button.can)
				button:SetAlpha(button.can and 1 or 0.35)
				if button.can and CurrentRole(name) == role then button.ring:Show() else button.ring:Hide() end
			end
			row:Show()
		else
			row:Hide()
		end
	end
	for role, button in pairs(specsFrame.myRole) do
		local mine = (SquidBotsLiteDB.myRole or "dps") == role
		button:SetAlpha(mine and 1 or 0.6)
		if mine then button.ring:Show() else button.ring:Hide() end
	end
	-- As tall as the rows shown: no empty space under one or two bots.
	local shown = math.max(1, math.min(#members, K.SPEC_ROWS))
	if specsFrame.rowsShown ~= shown then
		specsFrame.rowsShown = shown
		specsFrame:SetHeight(176 + shown * 26)
		specsFrame.balance:ClearAllPoints()
		specsFrame.balance:SetPoint("TOPLEFT", 16, -74 - shown * 26)
	end
	specsFrame.status:SetText(#members == 0 and L.SPECS_NONE or (balancePending and L.SPECS_WAIT) or "")
end

local function SpecsTexts()
	if not specsFrame then return end
	specsFrame.title:SetText("SquidBots Manager - " .. L.SPECS)
	specsFrame.myRoleLabel:SetText(L.MY_ROLE)
	specsFrame.balance:SetText(L.BALANCE)
	specsFrame.refresh:SetText(L.SPECS_REFRESH)
	specsFrame.help:SetText(L.SPECS_HELP)
	for _, row in ipairs(specRows) do
		row.pick:SetText(L.SPEC_PICK)
	end
end

-- A small square button showing a role icon, with a tooltip.
local function RoleButton(parent, role, size, tipFunc, onClick)
	local button = CreateFrame("Button", nil, parent)
	button:SetWidth(size)
	button:SetHeight(size)
	button.icon = button:CreateTexture(nil, "ARTWORK")
	button.icon:SetAllPoints()
	button.icon:SetTexture(ROLE_BUTTON_ICONS[role])
	button.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	button.ring = button:CreateTexture(nil, "OVERLAY")
	button.ring:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
	button.ring:SetBlendMode("ADD")
	button.ring:SetWidth(size * 1.8)
	button.ring:SetHeight(size * 1.8)
	button.ring:SetPoint("CENTER")
	button.ring:SetVertexColor(1, 0.82, 0)
	button.ring:Hide()
	button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	button:SetScript("OnClick", onClick)
	button:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(tipFunc(self))
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return button
end

-- Asks the bots shown in the rows: four at once, the others one by one (TickSpecs), so that a raid does not send
-- a burst of whispers.
local function AskShownSpecs()
	specsFrame.queue = {}
	for i, row in ipairs(specRows) do
		if row.botName then
			if i <= 4 then AskSpecs(row.botName) else table.insert(specsFrame.queue, row.botName) end
		end
	end
end

local function BuildSpecs()
	specsFrame = CreateFrame("Frame", "SquidBotsLiteSpecs", UIParent)
	specsFrame:SetWidth(400)
	specsFrame:SetHeight(176 + K.SPEC_ROWS * 26)
	specsFrame:SetPoint("CENTER")
	specsFrame:SetBackdrop(PANEL_BACKDROP)
	specsFrame:SetBackdropColor(0.04, 0.04, 0.05, 1)
	specsFrame:SetFrameStrata("DIALOG")
	specsFrame:SetMovable(true)
	specsFrame:EnableMouse(true)
	specsFrame:SetClampedToScreen(true)
	specsFrame:RegisterForDrag("LeftButton")
	specsFrame:SetScript("OnDragStart", specsFrame.StartMoving)
	specsFrame:SetScript("OnDragStop", specsFrame.StopMovingOrSizing)
	table.insert(UISpecialFrames, "SquidBotsLiteSpecs")
	specsFrame.title = specsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	specsFrame.title:SetPoint("TOP", 0, -14)
	local close = CreateFrame("Button", nil, specsFrame, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	-- The player's own role, counted by "Balance the group".
	specsFrame.myRoleLabel = specsFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	specsFrame.myRoleLabel:SetPoint("TOPLEFT", 18, -40)
	specsFrame.myRole = {}
	for i, role in ipairs(ROLES) do
		local button = RoleButton(specsFrame, role, 20, function() return L[ROLE_KEYS[role]] end, function()
			SquidBotsLiteDB.myRole = role
			RefreshSpecs()
		end)
		button:SetPoint("TOPLEFT", 100 + (i - 1) * 24, -36)
		specsFrame.myRole[role] = button
	end
	for i = 1, K.SPEC_ROWS do
		local row = CreateFrame("Frame", nil, specsFrame)
		row:SetWidth(368)
		row:SetHeight(24)
		row:SetPoint("TOPLEFT", 16, -66 - (i - 1) * 26)
		-- No role icon in front of the name: the active role button already shows it, gold-ringed.
		row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		row.name:SetPoint("LEFT", 4, 0)
		row.name:SetWidth(128)
		row.name:SetJustifyH("LEFT")
		row.spec = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		row.spec:SetPoint("LEFT", 136, 0)
		row.spec:SetWidth(100)
		row.spec:SetJustifyH("LEFT")
		for j, role in ipairs(ROLES) do
			local button = RoleButton(row, role, 18, function(self)
				return self.can and string.format(L.TIP_ROLE, L[ROLE_KEYS[role]]) or L.TIP_NO_ROLE
			end, function(self)
				local name = self:GetParent().botName
				if name and self.can then PickRole(name, role) end
			end)
			button:SetPoint("LEFT", 240 + (j - 1) * 22, 0)
			row[role] = button
		end
		row.pick = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
		row.pick:SetWidth(54)
		row.pick:SetHeight(18)
		row.pick:SetPoint("LEFT", 310, 0)
		row.pick:SetScript("OnClick", function(self)
			local name = self:GetParent().botName
			if name then ShowMenu(SpecMenu(name)) end
		end)
		row:Hide()
		specRows[i] = row
	end
	specsFrame.scroll = CreateFrame("ScrollFrame", "SquidBotsLiteSpecsScroll", specsFrame, "FauxScrollFrameTemplate")
	specsFrame.scroll:SetPoint("TOPLEFT", 16, -66)
	specsFrame.scroll:SetWidth(350)
	specsFrame.scroll:SetHeight(K.SPEC_ROWS * K.SPEC_ROW_H)
	specsFrame.scroll:SetScript("OnVerticalScroll", function(self, offset)
		FauxScrollFrame_OnVerticalScroll(self, offset, K.SPEC_ROW_H, RefreshSpecs)
	end)
	-- Under the rows, as in My alts: the buttons take the clicks, the rows pass the wheel on.
	specsFrame.scroll:SetFrameLevel(specsFrame:GetFrameLevel())
	for _, row in ipairs(specRows) do
		row:EnableMouseWheel(true)
		row:SetScript("OnMouseWheel", function(_, delta)
			local slider = _G.SquidBotsLiteSpecsScrollScrollBar
			slider:SetValue(slider:GetValue() - delta * K.SPEC_ROW_H)
		end)
	end
	specsFrame.balance = CreateFrame("Button", nil, specsFrame, "UIPanelButtonTemplate")
	specsFrame.balance:SetWidth(150)
	specsFrame.balance:SetHeight(22)
	specsFrame.balance:SetPoint("TOPLEFT", 16, -74 - K.SPEC_ROWS * 26)
	specsFrame.balance:SetScript("OnClick", function()
		if not balancePending then BalanceGroup() end
	end)
	specsFrame.balance:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(L.BALANCE)
		GameTooltip:AddLine(L.TIP_BALANCE, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	specsFrame.balance:SetScript("OnLeave", function() GameTooltip:Hide() end)
	specsFrame.refresh = CreateFrame("Button", nil, specsFrame, "UIPanelButtonTemplate")
	specsFrame.refresh:SetWidth(90)
	specsFrame.refresh:SetHeight(22)
	specsFrame.refresh:SetPoint("LEFT", specsFrame.balance, "RIGHT", 8, 0)
	specsFrame.refresh:SetScript("OnClick", AskShownSpecs)
	specsFrame.status = specsFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	specsFrame.status:SetPoint("LEFT", specsFrame.refresh, "RIGHT", 8, 0)
	specsFrame.status:SetWidth(110)
	specsFrame.status:SetJustifyH("LEFT")
	specsFrame.help = specsFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	specsFrame.help:SetPoint("BOTTOMLEFT", 16, 18)
	specsFrame.help:SetWidth(368)
	specsFrame.help:SetJustifyH("LEFT")
	specsFrame:Hide()
	SpecsTexts()
end

ShowSpecs = function()
	specsFrame:Show()
	RefreshSpecs()
	AskShownSpecs()
	RefreshSpecs()
end

-- Called with the other refreshes: a silent bot is marked, a bot that joins while the panel is open is asked,
-- a pending "Balance the group" goes on once every bot answered (or after K.SPEC_WAIT), and a switched bot gets
-- the bar's state back.
local function TickSpecs()
	local now = GetTime()
	for name, at in pairs(specAskedAt) do
		if now - at > K.SPEC_WAIT then
			specAskedAt[name] = nil
			pendingRole[name] = nil
			specSilent[name] = true
		end
	end
	for name, at in pairs(reapplyAt) do
		if now >= at then
			reapplyAt[name] = nil
			Reapply(name)
		end
	end
	if specsFrame and specsFrame:IsShown() then
		local queued = specsFrame.queue and table.remove(specsFrame.queue, 1)
		if queued and not specAskedAt[queued] then AskSpecs(queued) end
		for _, row in ipairs(specRows) do
			local name = not queued and row.botName
			if name and not specsByName[name] and not specAskedAt[name]
				and (not specAskedOnce[name] or now - specAskedOnce[name] > K.SPEC_REASK) then
				-- In a raid, one bot at a time.
				if AskSpecs(name) and GetNumRaidMembers() > 0 then break end
			end
		end
	end
	if balancePending then
		local waiting = false
		for _, name in ipairs(PartyNames()) do
			if specAskedAt[name] then waiting = true end
		end
		if not waiting or now - balancePending > K.SPEC_WAIT then BalanceGroup() end
	end
	RefreshSpecs()
end

local function BotMenu(name)
	local items = {
		{ text = name, isTitle = true, notCheckable = true },
		{ text = L.M_FOLLOW, notCheckable = true, func = function() Whisper(name, "follow") end },
		{ text = L.M_STAY, notCheckable = true, func = function() Whisper(name, "stay") end },
		{ text = L.M_ATTACK, notCheckable = true, func = function() Whisper(name, "attack") end },
		{ text = L.M_SUMMON, notCheckable = true, func = function() Whisper(name, "summon") end },
		{ text = L.SPEC_MENU, hasArrow = true, notCheckable = true, menuList = SpecMenu(name) },
		{ text = L.M_TRAIN, notCheckable = true, func = function() if TargetIsNpc() then Whisper(name, "trainer learn") end end },
		-- CoA Bots 2.2 skips what is grey for the bot's gathering skill; "gather all" gathers it anyway.
		{ text = L.M_GATHER_ALL, notCheckable = true, func = function() Whisper(name, "nc +gather all") end },
		{ text = L.M_GATHER_SKILLUP, notCheckable = true, func = function() Whisper(name, "nc -gather all") end },
	}
	-- "give leader": a bot that leads the group (the player's old main, played as a bot now) hands the lead back.
	if IsGroupLeader(name) then
		table.insert(items, { text = L.M_TAKE_LEAD, notCheckable = true, func = function() Whisper(name, "give leader") end })
	elseif IsGroupLeader(UnitName("player")) then
		table.insert(items, { text = L.M_MAKE_LEADER, notCheckable = true, func = function() PromoteToLeader(name) end })
	end
	if roleByName[name] == "tank" then
		table.insert(items, { text = L.M_AUTOPULL_ON, notCheckable = true, func = function() Whisper(name, "nc +coa auto pull") end })
		table.insert(items, { text = L.M_AUTOPULL_OFF, notCheckable = true, func = function() Whisper(name, "nc -coa auto pull") end })
		-- "mark rti" puts the "rti" icon (skull) on the target it fights.
		table.insert(items, { text = L.M_MARK_ON, notCheckable = true, func = function()
			Whisper(name, "rti skull")
			Whisper(name, "co +mark rti")
		end })
		table.insert(items, { text = L.M_MARK_OFF, notCheckable = true, func = function() Whisper(name, "co -mark rti") end })
	elseif roleByName[name] == "heal" then
		-- "focus heal" makes the healer heal ONLY the listed players: meant for a duo, undone by "clear".
		local me = UnitName("player")
		table.insert(items, { text = L.M_HEAL_ME, notCheckable = true, func = function() Whisper(name, "focus heal +" .. me) end })
		table.insert(items, { text = L.M_HEAL_ALL, notCheckable = true, func = function() Whisper(name, "focus heal clear") end })
	end
	-- Bot sheet: Manager.lua (beta).
	if SquidBotsLite_OpenSheet then
		table.insert(items, { text = L.M_SHEET, notCheckable = true, func = function() SquidBotsLite_OpenSheet(name) end })
	end
	table.insert(items, { text = L.M_STATS, notCheckable = true, func = function() Whisper(name, "stats") end })
	table.insert(items, { text = L.M_GEAR, notCheckable = true, func = function()
		AskAutogear(string.format(L.GEAR_ASK_ONE, name), function() Whisper(name, "autogear") end)
	end })
	table.insert(items, { text = L.M_KICK, notCheckable = true, func = function() UninviteUnit(name) end })
	return items
end

-- ---------------------------------------------------------------------------
-- The bar
-- ---------------------------------------------------------------------------
Highlight = function()
	local tanking = SquidBotsLite_MainTankShown and SquidBotsLite_MainTankShown()
	for key, button in pairs(buttons) do
		local active = key == state.order or (key == "passive" and state.passive) or (key == "pull" and not state.autoPull)
			or (key == "maintank" and tanking) or (key == "keys" and SquidBotsLiteDB and SquidBotsLiteDB.keyBarShown)
		button.ring:SetVertexColor(active and 1 or 0.35, active and 0.82 or 0.35, active and 0 or 0.35)
	end
	local passive = buttons.passive
	if passive then
		passive.icon:SetTexture(state.passive and K.ICON_PASSIVE or K.ICON_ACTIVE)
		passive.label = state.passive and "PASSIVE" or "ACTIVE"
		passive.tip = state.passive and "TIP_PASSIVE" or "TIP_ACTIVE"
		passive.caption:SetText(L[passive.label])
	end
	local pull = buttons.pull
	if pull then
		pull.icon:SetTexture(state.autoPull and K.ICON_PULL_ON or K.ICON_PULL_OFF)
		pull.label = state.autoPull and "PULL_ON" or "PULL_OFF"
		pull.tip = state.autoPull and "TIP_PULL_ON" or "TIP_PULL_OFF"
		-- While a clear runs, mod-dungeon-clear takes "coa auto pull" off the tank and puts it back after: greyed out.
		if dc.enabled then pull.tip = "TIP_PULL_DC" end
		pull.icon:SetDesaturated(dc.enabled and 1 or nil)
		pull.caption:SetText(L[pull.label])
	end
end

-- The Main Tank bar opened or closed (MainTank.lua): the button on the bar follows.
function SquidBotsLite_RefreshBar()
	if bar then Highlight() end
end


-- Size and place of the bar, and whether it shows, are kept per character (SquidBotsLiteCharDB): a healer
-- and a tank of the same account rarely want the bar at the same spot.
K.SCALE_MIN, K.SCALE_MAX = 0.5, 2

local function PlaceBar()
	local p = SquidBotsLiteCharDB.point
	bar:ClearAllPoints()
	if p then
		bar:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	else
		bar:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 150)
	end
end

local function SetBarScale(scale, quiet)
	scale = math.floor(math.max(K.SCALE_MIN, math.min(K.SCALE_MAX, scale)) * 100 + 0.5) / 100
	SquidBotsLiteCharDB.scale = scale
	if bar then bar:SetScale(scale) end
	if not quiet then Print(string.format(L.SCALE_SET, scale)) end
end

local function SetBarShown(shown)
	SquidBotsLiteCharDB.hidden = not shown
	if shown then bar:Show() else bar:Hide() end
end

local function BarButton(key, icon, label, tip, onClick)
	local button = CreateFrame("Button", nil, bar)
	button:SetWidth(34)
	button:SetHeight(34)
	local texture = button:CreateTexture(nil, "ARTWORK")
	texture:SetAllPoints()
	texture:SetTexture(icon)
	button.icon = texture
	texture:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	button.ring = button:CreateTexture(nil, "OVERLAY")
	button.ring:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
	button.ring:SetBlendMode("ADD")
	button.ring:SetWidth(62)
	button.ring:SetHeight(62)
	button.ring:SetPoint("CENTER")
	button.ring:SetAlpha(0.8)
	button.caption = button:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	local font, _, flags = button.caption:GetFont()
	button.caption:SetFont(font, K.CAPTION_SIZE, flags)
	button.caption:SetPoint("TOP", button, "BOTTOM", 0, -1)
	button.label, button.tip, button.onClick = label, tip, onClick
	button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	button:RegisterForDrag("LeftButton")
	button:SetScript("OnDragStart", function() if IsShiftKeyDown() then bar:StartMoving() end end)
	button:SetScript("OnDragStop", function()
		bar:StopMovingOrSizing()
		local point, _, relativePoint, x, y = bar:GetPoint()
		SquidBotsLiteCharDB.point = { point, relativePoint, x, y }
	end)
	-- Ctrl + mouse wheel over the bar: bigger or smaller, by steps of 0.05.
	button:EnableMouseWheel(true)
	button:SetScript("OnMouseWheel", function(_, delta)
		if IsControlKeyDown() then SetBarScale((SquidBotsLiteCharDB.scale or 1) + 0.05 * delta, true) end
	end)
	button:SetScript("OnClick", function(self, mouse)
		-- Right click anywhere on the bar: the profiles (farm, strict follow, dungeon...).
		if mouse == "RightButton" and key ~= "keys" then
			ShowMenu(ProfileMenu())
		else
			onClick(self, mouse)
		end
	end)
	button:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(L[self.label])
		GameTooltip:AddLine(L[self.tip], 1, 1, 1, true)
		-- Its key binding, when it has one in the game's Key Bindings window.
		if key == "follow" or key == "stay" or key == "attack" or key == "pull" or key == "summon" or key == "keys" then
			local bound = GetBindingKey("SQUIDBOTSLITE_" .. string.upper(key))
			if bound then
				GameTooltip:AddLine(string.format(L.KEY, bound), 0.4, 0.8, 1)
			else
				GameTooltip:AddLine(L.NO_KEY, 0.4, 0.8, 1, true)
			end
		end
		GameTooltip:AddLine(key == "keys" and L.TIP_KEYS_MODE or L.TIP_PROFILES, 0.6, 0.6, 0.6, true)
		GameTooltip:AddLine(L.TIP_MOVE, 0.6, 0.6, 0.6, true)
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function() GameTooltip:Hide() end)
	buttons[key] = button
	return button
end

-- Spaces the buttons evenly by the widest caption, "Active" and "Passive" both counted so that the bar
-- does not move when the Passive button flips.
-- Spaces the buttons evenly, as close as two neighbouring captions allow: the step is the widest pair of
-- neighbours (half of each caption either side of its icon), not the widest caption twice. "Active" and
-- "Passive" are both counted, so the bar does not move when the button flips.
local function LayoutBar()
	-- A hidden Main Tank button leaves no gap (Release, hidden too, is last and keeps its place).
	local order = {}
	for _, key in ipairs(BAR_ORDER) do
		if key ~= "maintank" or not buttons.maintank or buttons.maintank:IsShown() then table.insert(order, key) end
	end
	local measure = buttons.follow.caption
	local shown = measure:GetText()
	local function Width(text)
		measure:SetText(text)
		return measure:GetStringWidth() or 0
	end
	local widths = {}
	for i, key in ipairs(order) do
		local button = buttons[key]
		widths[i] = key == "passive" and math.max(Width(L.ACTIVE), Width(L.PASSIVE))
			or key == "pull" and math.max(Width(L.PULL_ON), Width(L.PULL_OFF)) or Width(L[button.label])
	end
	measure:SetText(shown)
	local step = 0
	for i = 1, #widths - 1 do
		step = math.max(step, (widths[i] + widths[i + 1]) / 2)
	end
	step = step > 0 and math.max(K.MIN_STEP, math.ceil(step) + K.CAPTION_GAP) or K.FALLBACK_STEP
	for i, key in ipairs(order) do
		buttons[key]:ClearAllPoints()
		buttons[key]:SetPoint("TOPLEFT", 3 + (i - 1) * step, 0)
	end
	bar:SetWidth(#order * step)
	-- The bar runs a little past its last button: what sits over it (Missions.lua) lines up on that button.
	bar.last = buttons[order[#order]]
end

-- 2.9.4: the Main Tank button shows only in a raid of more than 5. Hidden while the Main Tank bar is open, the
-- bar stays: its Leave Tank turns Main tank off.
local function RefreshMainTankButton()
	local button = buttons.maintank
	if not button then return end
	local show = GetNumRaidMembers() > 5
	if show == (button:IsShown() and true or false) then return end
	if show then button:Show() else button:Hide() end
	LayoutBar()
end

local function RefreshTexts()
	for _, button in pairs(buttons) do
		button.caption:SetText(L[button.label])
	end
	if buttons.follow then LayoutBar() end
	for _, toast in ipairs(toastFrames) do
		toast.invite:SetText(L.INVITE)
	end
end

-- Party members lying dead, spirit not yet released (a ghost is already on its way back).
-- Bots only (a player is never whispered "release"), in any subgroup of a raid.
local function DeadMembers()
	local dead = {}
	local raid = GetNumRaidMembers()
	for i = 1, raid > 0 and raid or 4 do
		local unit = (raid > 0 and "raid" or "party") .. i
		if UnitExists(unit) and UnitIsDead(unit) and not UnitIsGhost(unit) then
			-- The name only: UnitName also returns the realm, "" for a member out of range or on a flight
			-- path, and table.insert took it for a position (#5441).
			local name = UnitName(unit)
			if name and name ~= UnitName("player") and IsCoaBot(name) then table.insert(dead, name) end
		end
	end
	return dead
end

local function BuildBar()
	bar = CreateFrame("Frame", "SquidBotsLiteBar", UIParent)
	bar:SetWidth(#BAR_ORDER * K.FALLBACK_STEP)
	bar:SetHeight(48)
	bar:SetMovable(true)
	bar:SetClampedToScreen(true)
	bar:SetScale(SquidBotsLiteCharDB.scale or 1)
	PlaceBar()
	local defs = {
		{ "follow", "Interface\\Icons\\Ability_Hunter_Pathfinding", "FOLLOW", "TIP_FOLLOW", function()
			if SendOrder("follow") then SetOrder("follow") end
		end },
		{ "stay", "Interface\\Icons\\Spell_Nature_TimeStop", "STAY", "TIP_STAY", function()
			if SendOrder("stay") then SetOrder("stay") end
		end },
		{ "attack", "Interface\\Icons\\Ability_DualWield", "ATTACK", "TIP_ATTACK", function()
			if SendOrder("attack") then SetOrder("attack") end
		end },
		{ "passive", K.ICON_ACTIVE, "ACTIVE", "TIP_ACTIVE", function()
			if SetPassive(not state.passive) then state.passive = not state.passive; state.Save(); Highlight() end
		end },
		{ "pull", K.ICON_PULL_ON, "PULL_ON", "TIP_PULL_ON", function()
			if dc.enabled then Print(L.TIP_PULL_DC) return end
			SetAutoPull(not state.autoPull)
		end },
		-- On a realm with mod-dungeon-clear (on, or off: the panel then says so), the panel; elsewhere the old dungeon mode.
		{ "dungeon", "Interface\\Icons\\Achievement_Dungeon_ClassicDungeonMaster", "DUNGEON", "TIP_DUNGEON", function()
			if dc.module == "on" or dc.module == "off" then
				dc.TogglePanel()
			elseif dc.InDungeon() and not (dc.module == "absent" and dc.absentAt and GetTime() - dc.absentAt < dc.ABSENT_KEEP) then
				-- Not known yet in a dungeon: asked again, the panel opens on the answer (never the old mode by mistake).
				dc.Reprobe(true)
			else
				dc.DungeonMode()
			end
		end },
		{ "summon", "Interface\\Icons\\Spell_Arcane_PortalDalaran", "SUMMON", "TIP_SUMMON", function()
			SendGroup("summon")
		end },
		-- Alts: the My alts panel, where each logged-in alt also opens its bot sheet.
		{ "alts", "Interface\\Icons\\INV_Misc_Head_Human_01", "ALTS_BAR", "TIP_ALTS", function()
			ShowAlts()
		end },
		-- 3.0: the World panel (World.lua): guild orders, artisans, events.
		{ "world", "Interface\\Icons\\INV_Misc_Map_01", "WORLD_BAR", "TIP_WORLD", function()
			if SquidBotsLite_World then SquidBotsLite_World.Toggle() end
		end },
		{ "recruit", "Interface\\Icons\\Spell_Frost_SummonWaterElemental", "RECRUIT", "TIP_RECRUIT", function()
			ShowMenu(RecruitMenu())
		end },
		-- 3.1.3: the key spells bar (KeySpells.lua), as /sbl keys; it comes back where and as it was left.
		-- Right click: small or full size, shown.
		{ "keys", "Interface\\Icons\\Spell_Holy_PowerWordShield", "KEYS_BAR", "TIP_KEYS", function(_, mouse)
			local ks = SquidBotsLite_KeySpells
			if not ks then return end
			if mouse == "RightButton" then
				ks.SetMode(ks.Mode() == "full" and "small" or "full")
			else
				SquidBotsLite_ToggleKeySpells()
			end
		end },
		-- Whispered to the dead only: "release" tells a living bot to stop following and wait.
		-- 2.9.4: the off-tank bar (MainTank.lua), the same as the Dungeon clear panel's Main Tank button.
		{ "maintank", "Interface\\Icons\\INV_Shield_05", "MAINTANK_BAR", "TIP_MAINTANK", function()
			dc.MainTank()
		end },
		{ "release", "Interface\\Icons\\Spell_Holy_Resurrection", "RELEASE", "TIP_RELEASE", function()
			for _, name in ipairs(DeadMembers()) do Whisper(name, "release") end
		end },
	}
	for _, def in ipairs(defs) do
		BarButton(def[1], def[2], def[3], def[4], def[5])
	end
	buttons.release:Hide()
	buttons.maintank:Hide()
	RefreshTexts()
	RefreshMainTankButton()
	Highlight()
	if SquidBotsLiteCharDB.hidden then
		bar:Hide()
	end
end

local function RefreshRelease()
	-- No SetShown on the 3.3.5 client.
	if #DeadMembers() > 0 then buttons.release:Show() else buttons.release:Hide() end
end

-- ---------------------------------------------------------------------------
-- Party frame overlays: role icon (click for the bot's menu) and alert text
-- ---------------------------------------------------------------------------
local function OverlayClick(self)
	local name = self.unit and UnitName(self.unit)
	-- A player of the group gets no bot menu: its orders would be whispered to them.
	if name and IsCoaBot(name) then ShowMenu(BotMenu(name)) end
end

-- Nothing told that the icon opens the bot's menu.
local function OverlayTooltip(self)
	local name = self.unit and UnitName(self.unit)
	if not name then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText(name)
	local info = specsByName[name]
	local role = CurrentRole(name)
	if info and info.current then
		GameTooltip:AddLine(info.current .. (role and (" - " .. L[ROLE_KEYS[role]]) or ""), 1, 1, 1)
	elseif role then
		GameTooltip:AddLine(L[ROLE_KEYS[role]], 1, 1, 1)
	end
	local W = SquidBotsLite_World
	if W and IsCoaBot(name) then
		local arch, traits = W.SoulText(name)
		if arch then
			GameTooltip:AddLine(W.T("SOUL") .. ": " .. arch, 1, 0.82, 0)
			GameTooltip:AddLine(traits, 0.8, 0.8, 0.8, true)
		else
			W.Soul(name)
		end
	end
	GameTooltip:AddLine(L.TIP_BOT_ICON, 0.6, 0.6, 0.6)
	GameTooltip:Show()
end

-- 3.0: a small bag icon by an alt's frame: its bags. (A sheet icon was tried and left out after the user's test: the
-- sheet stays on the usual click and menu; its button is made but never shown.) /sbl icons off hides it.
function ui.MiniIcons(overlay, size)
	local function Mini(texture, tip, onClick)
		local b = CreateFrame("Button", nil, overlay:GetParent() == UIParent and UIParent or overlay)
		b:SetWidth(size)
		b:SetHeight(size)
		b.icon = b:CreateTexture(nil, "OVERLAY")
		b.icon:SetAllPoints()
		b.icon:SetTexture(texture)
		b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		b:SetScript("OnClick", function()
			local name = overlay.unit and UnitName(overlay.unit)
			if name then onClick(name) end
		end)
		b:SetScript("OnEnter", function(self)
			local name = overlay.unit and UnitName(overlay.unit)
			if not name then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(name)
			GameTooltip:AddLine(L[tip(name)], 0.6, 0.6, 0.6)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function() GameTooltip:Hide() end)
		b:Hide()
		return b
	end
	local function IsAlt(name) return SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[name] end
	overlay.bagIcon = Mini("Interface\\Icons\\INV_Misc_Bag_08", function() return "TIP_BAG_ICON" end, function(name)
		if SquidBotsLite_OpenSheet and IsAlt(name) then SquidBotsLite_OpenSheet(name, "bags") end
	end)
	overlay.sheetIcon = Mini("Interface\\Icons\\INV_Misc_Note_01", function(name)
		return IsAlt(name) and "TIP_SHEET_ICON" or "TIP_SHEET_ICON_RO"
	end, function(name)
		if SquidBotsLite_OpenSheet then SquidBotsLite_OpenSheet(name, "gear", not IsAlt(name)) end
	end)
end

function ui.RefreshMiniIcons(overlay, name)
	if not overlay.bagIcon then return end
	local show = name and SquidBotsLiteDB.frameIcons ~= false and IsCoaBot(name)
	local alt = show and SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[name]
	if alt then overlay.bagIcon:Show() else overlay.bagIcon:Hide() end
	overlay.sheetIcon:Hide()
	if overlay.bagIcon:GetParent() == UIParent then
		local strata, level = overlay:GetFrameStrata(), overlay:GetFrameLevel()
		for _, b in ipairs({ overlay.bagIcon, overlay.sheetIcon }) do
			if strata and strata ~= "UNKNOWN" then b:SetFrameStrata(strata) end
			b:SetFrameLevel(level)
		end
	end
end

local function BuildOverlays()
	for i = 1, 4 do
		local frame = _G["PartyMemberFrame" .. i]
		if frame then
			local overlay = CreateFrame("Button", nil, frame)
			overlay:SetWidth(18)
			overlay:SetHeight(18)
			overlay:SetPoint("TOPLEFT", frame, "TOPLEFT", -4, 4)
			overlay:SetFrameLevel(frame:GetFrameLevel() + 5)
			-- The party frame's own role icon peeked out under ours (#5439): ours shows the role, the native one is hidden.
			local nativeRole = _G["PartyMemberFrame" .. i .. "RoleIcon"]
			if nativeRole then nativeRole:SetAlpha(0) end
			overlay.icon = overlay:CreateTexture(nil, "OVERLAY")
			overlay.icon:SetAllPoints()
			overlay.badge = overlay:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
			overlay.badge:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 46, 10)
			overlay.unit = "party" .. i
			overlay:SetScript("OnClick", OverlayClick)
			overlay:SetScript("OnEnter", OverlayTooltip)
			overlay:SetScript("OnLeave", function() GameTooltip:Hide() end)
			-- Who plays what at a glance: the specialization name, small, right of the health bar.
			overlay.spec = overlay:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
			local healthBar = _G["PartyMemberFrame" .. i .. "HealthBar"]
			-- 3.0: the bag and sheet icons right of the health bar, then the specialization.
			ui.MiniIcons(overlay, 13)
			overlay.bagIcon:SetPoint("LEFT", healthBar or frame, "RIGHT", 10, 0)
			overlay.sheetIcon:SetPoint("LEFT", overlay.bagIcon, "RIGHT", 2, 0)
			overlay.spec:SetPoint("LEFT", healthBar or frame, "RIGHT", 28, 0)
			overlays[i] = overlay
		end
	end
end

local function RefreshOverlays()
	local now = GetTime()
	for _, overlay in pairs(overlays) do
		local name = UnitName(overlay.unit)
		if name then
			overlay:Show()
			local role = roleByName[name] or LfgRole(overlay.unit)
			SetRoleIcon(overlay.icon, role or "none")
			if not role then
				overlay.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
				overlay.icon:SetTexCoord(0, 1, 0, 1)
				overlay.icon:Show()
			end
			local info = specsByName[name]
			overlay.spec:SetText(info and info.current or "")
			ui.RefreshMiniIcons(overlay, name)
			local badge = badges[name]
			if badge and badge.untilTime > now then
				overlay.badge:SetText(badge.text)
				overlay.badge:SetTextColor(badge.r, badge.g, badge.b)
			else
				overlay.badge:SetText("")
			end
		else
			overlay:Hide()
		end
	end
end

-- Raid-style frames (Ascension_CompactRaidFrames, "Use raid-style party frames"): the same role icon and
-- bot menu, and the alert text inside the frame. Their frames are made on demand and change units, so
-- they are looked for every few seconds and the unit is read from the frame at each refresh. Our icons
-- belong to UIParent and are only anchored to those secure frames, which keeps them out of combat locks.
-- Looking through every frame costs: every 10 seconds in a group, and half a second after the group changes.
local compact = { overlays = {}, scanAt = 0, groupSize = -1, SCAN = 10, RESCAN = 0.5 }

function compact.Unit(frame)
	local unit = frame.displayedUnit or frame.unit
	if type(unit) ~= "string" and frame.GetAttribute then unit = frame:GetAttribute("unit") end
	return type(unit) == "string" and unit or nil
end

function compact.IsFrame(frame)
	-- A CompactUnitFrame: a unit and a "healthBar" (the old party and target frames have "healthbar"). Ascension's
	-- CompactRaidFrameN have no "name" field.
	-- A nameplate carries a healthBar and a unit of its own ("nameplate1"): only the frames of the group are ours,
	-- and a nameplate's strata reads back as "UNKNOWN", which SetFrameStrata then refuses.
	local unit = frame.healthBar and compact.Unit(frame)
	if not unit or not (unit == "player" or string.find(unit, "^party%d") or string.find(unit, "^raid%d")) then
		return nil
	end
	return unit
end

function compact.Overlay(frame)
	local overlay = CreateFrame("Button", nil, UIParent)
	overlay:SetWidth(14)
	overlay:SetHeight(14)
	overlay:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
	overlay.icon = overlay:CreateTexture(nil, "OVERLAY")
	overlay.icon:SetAllPoints()
	overlay.badge = overlay:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	overlay.badge:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 3, 3)
	overlay.badge:SetPoint("RIGHT", frame, "RIGHT", -3, 0)
	overlay.badge:SetJustifyH("LEFT")
	overlay:SetScript("OnClick", OverlayClick)
	overlay:SetScript("OnEnter", OverlayTooltip)
	overlay:SetScript("OnLeave", function() GameTooltip:Hide() end)
	overlay.frame = frame
	-- 3.0: the sheet and bag icons, left of the role icon.
	ui.MiniIcons(overlay, 12)
	overlay.bagIcon:SetPoint("RIGHT", overlay, "LEFT", -2, 0)
	overlay.sheetIcon:SetPoint("RIGHT", overlay.bagIcon, "LEFT", -2, 0)
	compact.overlays[frame] = overlay
	return overlay
end

function compact.Scan()
	local frame = EnumerateFrames()
	while frame do
		if not compact.overlays[frame] and compact.IsFrame(frame) then compact.Overlay(frame) end
		frame = EnumerateFrames(frame)
	end
end

function compact.Refresh()
	if SquidBotsLiteDB.raidFrames == false then
		for _, overlay in pairs(compact.overlays) do overlay:Hide(); ui.RefreshMiniIcons(overlay, nil) end
		return
	end
	local now = GetTime()
	local size = GetNumRaidMembers() + GetNumPartyMembers()
	if size ~= compact.groupSize then
		compact.groupSize = size
		compact.scanAt = math.min(compact.scanAt, now + compact.RESCAN)
	end
	if size > 0 and now >= compact.scanAt then
		compact.scanAt = now + compact.SCAN
		if _G.CompactUnitMixin or IsAddOnLoaded("Ascension_CompactRaidFrames") or IsAddOnLoaded("CompactRaidFrame")
			or _G.CompactRaidFrameContainer then
			compact.Scan()
		end
	end
	for frame, overlay in pairs(compact.overlays) do
		local unit = frame:IsVisible() and compact.Unit(frame)
		local name = unit and not UnitIsUnit(unit, "player") and UnitName(unit)
		if name then
			overlay.unit = unit
			-- A frame can report a strata SetFrameStrata does not take back ("UNKNOWN"): keep the one we have.
			local strata = frame:GetFrameStrata()
			if strata and strata ~= "UNKNOWN" then overlay:SetFrameStrata(strata) end
			overlay:SetFrameLevel(frame:GetFrameLevel() + 10)
			if frame.roleIcon then frame.roleIcon:SetAlpha(0) end
			local role = roleByName[name] or LfgRole(overlay.unit)
			SetRoleIcon(overlay.icon, role or "none")
			if not role then
				overlay.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
				overlay.icon:SetTexCoord(0, 1, 0, 1)
				overlay.icon:Show()
			end
			local badge = badges[name]
			if badge and badge.untilTime > now then
				overlay.badge:SetText(badge.text)
				overlay.badge:SetTextColor(badge.r, badge.g, badge.b)
			else
				overlay.badge:SetText("")
			end
			overlay:Show()
			ui.RefreshMiniIcons(overlay, name)
		else
			overlay.unit = nil
			overlay:Hide()
			ui.RefreshMiniIcons(overlay, nil)
		end
	end
end

-- ---------------------------------------------------------------------------
-- Offer toasts
-- ---------------------------------------------------------------------------
-- 3.5.1: an offer from a bot of the player's guild has a tabard left of Invite. The server marks such an offer
-- with the same tabard (TabardGossipIcon) before the whisper; the guild roster says it too, should the mark be
-- missing. The roster is asked for again at each offer (the client throttles it).
local guildTabard = { ICON = "Interface\\GossipFrame\\TabardGossipIcon", names = {} }

function guildTabard.Refresh()
	wipe(guildTabard.names)
	if not IsInGuild() then return end
	for i = 1, GetNumGuildMembers(true) do
		local name = GetGuildRosterInfo(i)
		if name then guildTabard.names[name] = true end
	end
end

function guildTabard.Marked(message)
	return message and message:find("TabardGossipIcon", 1, true) ~= nil or false
end

function guildTabard.Is(offer)
	return offer.guild or (IsInGuild() and guildTabard.names[offer.name]) or false
end

-- 3.7: the offers as shown: the guild's bots first (nearest the bar), then the others, each group in the order they
-- came. Every offer is in it; `toasts` itself keeps the order of arrival.
function complete.Order()
	local order = {}
	for _, offer in ipairs(toasts) do if guildTabard.Is(offer) then table.insert(order, offer) end end
	for _, offer in ipairs(toasts) do if not guildTabard.Is(offer) then table.insert(order, offer) end end
	return order
end

-- What the rows show. With the mouse over them the rows keep their place, new offers last: a guild offer coming in
-- must not slide another bot under a click on Invite.
function complete.Rows(held)
	local order = complete.Order()
	if held and complete.shown then
		local kept, seen = {}, {}
		for _, old in ipairs(complete.shown) do
			for _, offer in ipairs(order) do
				if offer.name == old.name then table.insert(kept, offer); seen[offer] = true end
			end
		end
		for _, offer in ipairs(order) do if not seen[offer] then table.insert(kept, offer) end end
		order = kept
	end
	complete.shown = order
	return order
end

-- Half a second after a row took another offer, its buttons answer again.
function complete.Settled(toast)
	return GetTime() - (toast.changedAt or 0) >= 0.5
end

guildTabard.frame = CreateFrame("Frame")
guildTabard.frame:RegisterEvent("GUILD_ROSTER_UPDATE")
guildTabard.frame:RegisterEvent("PLAYER_GUILD_UPDATE")
guildTabard.frame:SetScript("OnEvent", function() guildTabard.Refresh() end)

local function BuildToasts()
	for i = 1, K.MAX_TOASTS do
		local toast = CreateFrame("Frame", nil, bar)
		toast:SetWidth(330)
		toast:SetHeight(34)
		toast:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		toast:SetBackdropColor(0, 0, 0, 0.85)
		toast:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 8 + (i - 1) * 36)
		toast.role = toast:CreateTexture(nil, "ARTWORK")
		toast.role:SetWidth(16)
		toast.role:SetHeight(16)
		toast.role:SetPoint("LEFT", 6, 0)
		toast.text = toast:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		toast.text:SetPoint("TOPLEFT", 28, -4)
		toast.text:SetWidth(200)
		toast.text:SetJustifyH("LEFT")
		toast.info = toast:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		toast.info:SetPoint("TOPLEFT", 28, -18)
		toast.info:SetWidth(200)
		toast.info:SetJustifyH("LEFT")
		toast.invite = CreateFrame("Button", nil, toast, "UIPanelButtonTemplate")
		toast.invite:SetWidth(56)
		toast.invite:SetHeight(18)
		toast.invite:SetPoint("RIGHT", -22, 0)
		toast.guild = CreateFrame("Frame", nil, toast)
		toast.guild:SetWidth(16)
		toast.guild:SetHeight(16)
		toast.guild:SetPoint("RIGHT", toast.invite, "LEFT", -2, 0)
		toast.guild:EnableMouse(true)
		toast.guild.icon = toast.guild:CreateTexture(nil, "ARTWORK")
		toast.guild.icon:SetAllPoints()
		toast.guild.icon:SetTexture(guildTabard.ICON)
		toast.guild:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(L.GUILD_BOT)
			GameTooltip:Show()
		end)
		toast.guild:SetScript("OnLeave", function() GameTooltip:Hide() end)
		toast.guild:Hide()
		toast.invite:SetScript("OnClick", function(self)
			local name = self:GetParent().offerName
			if name and complete.Settled(self:GetParent()) then complete.Invite(name) end
		end)
		toast.close = CreateFrame("Button", nil, toast, "UIPanelCloseButton")
		toast.close:SetWidth(20)
		toast.close:SetHeight(20)
		toast.close:SetPoint("RIGHT", 0, 0)
		toast.close:SetScript("OnClick", function(self)
			local name = self:GetParent().offerName
			if not complete.Settled(self:GetParent()) then return end
			for i = #toasts, 1, -1 do
				if toasts[i].name == name then table.remove(toasts, i) end
			end
		end)
		toast:Hide()
		toastFrames[i] = toast
	end
	local all = CreateFrame("Button", nil, bar, "UIPanelButtonTemplate")
	all:SetWidth(130)
	all:SetHeight(22)
	all:SetScript("OnClick", complete.InviteAll)
	all.info = all:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	all.info:SetPoint("LEFT", all, "RIGHT", 8, 0)
	all.info:SetWidth(240)
	all.info:SetJustifyH("LEFT")
	all:Hide()
	complete.button = all
end

local function RefreshToasts()
	local now = GetTime()
	-- In a raid too: a bot already invited to any subgroup has its offer gone.
	local members = {}
	local raid = GetNumRaidMembers()
	for i = 1, raid > 0 and raid or 4 do
		local name = UnitName((raid > 0 and "raid" or "party") .. i)
		if name then members[name] = true end
	end
	for i = #toasts, 1, -1 do
		if toasts[i].expires < now or members[toasts[i].name] then
			table.remove(toasts, i)
		end
	end
	complete.Tick()
	local held = false
	for _, toast in ipairs(toastFrames) do
		if toast.offerName and MouseIsOver(toast) then held = true end
	end
	local rows = complete.Rows(held)
	for i, toast in ipairs(toastFrames) do
		local offer = rows[i]
		if offer then
			-- Another bot in this row: its buttons wait a moment, so a double click does not take the next bot too.
			if toast.offerName ~= offer.name then toast.changedAt = now end
			toast.offerName = offer.name
			toast.text:SetText(offer.name)
			toast.info:SetText("|cffaaaaaa" .. offer.class .. " " .. offer.level .. "|r")
			SetRoleIcon(toast.role, offer.role)
			if guildTabard.Is(offer) then toast.guild:Show() else toast.guild:Hide() end
			toast:Show()
		else
			toast.offerName = nil
			toast:Hide()
		end
	end
	-- 3.7: a bar hidden by the player and shown for the offers hides again with the last one.
	if state.barForOffer and #toasts == 0 then
		state.barForOffer = nil
		if SquidBotsLiteCharDB.hidden then bar:Hide() end
	end
end

-- ---------------------------------------------------------------------------
-- 3.7: first steps, three bubbles by the bar, one after the other. Only for a new install, once for the account: noted
-- as seen when the first one shows, so neither a reload nor another character plays them again. /sbl tips on demand.
-- ---------------------------------------------------------------------------
local tips = { DELAY = 5, STEPS = { "recruit", "bar", "follow" } }

function tips.Build()
	local f = CreateFrame("Frame", "SquidBotsLiteTips", bar)
	f:SetWidth(270)
	f:SetHeight(116)
	f:SetFrameStrata("DIALOG")
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	f:SetBackdropColor(0.05, 0.05, 0.08, 0.95)
	f:SetBackdropBorderColor(1, 0.82, 0)
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOPLEFT", 12, -10)
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.text:SetPoint("TOPLEFT", 12, -28)
	f.text:SetWidth(246)
	f.text:SetJustifyH("LEFT")
	f.close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	f.close:SetPoint("TOPRIGHT", 2, 2)
	f.close:SetScript("OnClick", function() tips.Show(nil) end)
	f.next = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.next:SetWidth(110)
	f.next:SetHeight(20)
	f.next:SetPoint("BOTTOMRIGHT", -10, 8)
	f.next:SetScript("OnClick", function() tips.Show(tips.step and tips.step < #tips.STEPS and tips.step + 1 or nil) end)
	f:Hide()
	-- Escape closes it, for good, but only while it can be seen: hidden with the bar it is still "shown" itself and
	-- comes back with it, so it leaves the game's list meanwhile (not when Escape closes it: the game is reading the list).
	f:SetScript("OnHide", function(self)
		if not self:IsShown() then tips.step = nil return end
		for i = #UISpecialFrames, 1, -1 do
			if UISpecialFrames[i] == "SquidBotsLiteTips" then table.remove(UISpecialFrames, i) end
		end
	end)
	f:SetScript("OnShow", function()
		-- Back after a fear, a stun or a charm: the same bubble.
		tips.step = tips.step or tips.last
		for _, name in ipairs(UISpecialFrames) do if name == "SquidBotsLiteTips" then return end end
		table.insert(UISpecialFrames, "SquidBotsLiteTips")
	end)
	SquidBotsLite_KeepOnControlLoss(f)
	tips.frame = f
end

-- Under the bar; above it, and above the offers, when the bar is low on the screen.
function tips.Place()
	local f, key = tips.frame, tips.STEPS[tips.step]
	local anchor = key == "bar" and bar or buttons[key]
	f:ClearAllPoints()
	if (bar:GetBottom() or 0) > 150 then
		f:SetPoint("TOP", anchor, "BOTTOM", 0, -16)
	else
		local offers = #toasts * 36 + (complete.button and complete.button:IsShown() and 28 or 0)
		f:SetPoint("BOTTOM", anchor, "TOP", 0, 12 + offers)
	end
end

-- Bubble `step`, or none: closed for good.
function tips.Show(step)
	tips.step = step
	if not step then
		if tips.frame then tips.frame:Hide() end
		return
	end
	tips.last = step
	SquidBotsLiteDB.tips = 1
	if not tips.frame then tips.Build() end
	local f = tips.frame
	f.title:SetText(L["TIP" .. step])
	f.text:SetText(L["TIP" .. step .. "_T"])
	f.next:SetText(step < #tips.STEPS and string.format(L.TIP_NEXT, step) or L.TIP_END)
	tips.Place()
	f:Show()
end

-- Every 0.3 s: the first bubble once the bar is on screen (not during a new character's opening film), out of combat;
-- then its place, as the bar moves or offers come.
function tips.Tick(now)
	if tips.step then tips.Place() return end
	if not tips.fresh then return end
	if not bar:IsVisible() or UnitAffectingCombat("player") then tips.at = nil return end
	tips.at = tips.at or now
	if now - tips.at >= tips.DELAY then
		tips.fresh = nil
		tips.Show(1)
	end
end

-- ---------------------------------------------------------------------------
-- My alts: the player's other characters, logged in as bots
-- ---------------------------------------------------------------------------
K.ALT_ROWS = 8
K.ALT_ROW_H = 50
K.ALT_TOP = 74
-- "Bot list" names the alts only; their level and class are noted whenever they are seen (played, or in the
-- group) and kept account-wide in SquidBotsLiteDB.altInfo.
K.SHEET_ICON = "Interface\\Icons\\Achievement_Character_Human_Male"
K.ROSTER_WAIT, K.AFTER_TOGGLE = 5, 3   -- seconds: answer to "bot list", new list after a log in / out
local WOTLK_CLASSES = { Druid = true, Hunter = true, Mage = true, Paladin = true, Priest = true, Rogue = true,
	Shaman = true, Warlock = true, Warrior = true, DeathKnight = true }
local altsFrame, altRows, roster = nil, {}, {}
local rosterAskedAt, refreshAt, hideRosterUntil

local function BotCommand(text)
	SquidBotsLite_Command(".playerbots bot " .. text)
end

local function AskRoster()
	rosterAskedAt, refreshAt = GetTime(), nil
	altsFrame.status:SetText(L.ALTS_WAIT)
	BotCommand("list")
end
-- For Missions.lua: ask the roster again, and the alts logged in as bots now.
SquidBotsLite_AskRoster = function()
	if altsFrame and not (rosterAskedAt and GetTime() - rosterAskedAt < K.ROSTER_WAIT) then AskRoster() end
end
function SquidBotsLite_OnlineAlts()
	local list = {}
	for _, alt in ipairs(roster) do
		if alt.online and SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[alt.name] then table.insert(list, alt.name) end
	end
	return list
end

-- "Bot roster: +First Alt , -Secondalt Warrior": + logged in as a bot, - offline. The server names the class only
-- for the WotLK classes (blank for a CoA class), and a CoA name may hold a space. The random bots of the
-- group come last with a +, so a + counts only for a name once seen offline (an alt) or out of the group.
local function ParseRoster(text)
	local list, inParty, seen, signs = {}, {}, {}, {}
	for i = 1, 4 do
		local name = UnitName("party" .. i)
		if name then inParty[name] = true end
	end
	for i = 1, GetNumRaidMembers() do
		local name = UnitName("raid" .. i)
		if name then inParty[name] = true end
	end
	SquidBotsLiteDB.alts = SquidBotsLiteDB.alts or {}
	for entry in (text .. ","):gmatch("([^,]+),") do
		local sign, rest = strtrim(entry):match("^([%+%-])(.*)$")
		if sign then
			rest = strtrim(rest)
			local head, last = rest:match("^(.-)%s+(%S+)$")
			local name = (last and WOTLK_CLASSES[last]) and head or rest
			if name ~= "" then
				signs[name] = sign
				if sign == "-" then
					SquidBotsLiteDB.alts[name] = true
					if SquidBotsLiteDB.altsUnsure then SquidBotsLiteDB.altsUnsure[name] = nil end
					-- Seen offline in "bot list": a character of this account, not of a linked one.
					if SquidBotsLiteDB.linkedAlts then SquidBotsLiteDB.linkedAlts[name] = nil end
				end
				if sign == "-" or SquidBotsLiteDB.alts[name] or not inParty[name] then
					table.insert(list, { name = name, online = sign == "+", linked = SquidBotsLiteDB.linkedAlts and SquidBotsLiteDB.linkedAlts[name] })
					seen[name] = true
				end
			end
		end
	end
	-- 2.9.5: one cleanup of the alts kept by older versions: a team saved from a group with random bots in it, then
	-- logged in, made "add: <random bot> - ok" lines, taken for alts for ever (and older SavedVariables may hold
	-- others). "bot list" names every character of the account, "-" offline and "+" online; a random bot is
	-- only ever there as a "+" of the group. So: "-", or "+" out of the group, an alt; not listed, gone (unless of a
	-- linked account, which the list never names); "+" in the group, an alt or a random bot: off the alts until seen
	-- offline or logged in again by the player ("add: X - ok").
	if SquidBotsLiteDB.altsChecked ~= 1 then
		SquidBotsLiteDB.altsUnsure = SquidBotsLiteDB.altsUnsure or {}
		for name in pairs(SquidBotsLiteDB.alts) do
			local sign, linked = signs[name], SquidBotsLiteDB.linkedAlts and SquidBotsLiteDB.linkedAlts[name]
			if sign == "+" and inParty[name] then
				SquidBotsLiteDB.alts[name], SquidBotsLiteDB.altsUnsure[name] = nil, true
				if SquidBotsLiteDB.linkedAlts then SquidBotsLiteDB.linkedAlts[name] = nil end
			elseif not sign and not linked then
				SquidBotsLiteDB.alts[name] = nil
			end
		end
		SquidBotsLiteDB.altsChecked = 1
		for i = #list, 1, -1 do
			if not SquidBotsLiteDB.alts[list[i].name] and signs[list[i].name] ~= "-" and inParty[list[i].name] then table.remove(list, i) end
		end
	end
	-- 2.9.5: every roster (3.0: a random bot as the server says, else its " Bot" surname). "Example Bot" was taken for an alt by older
	-- versions (a team's "add: X - ok", kept as a linked account's). The roster wins: a name it gives as this
	-- account's ("-", or "+" out of the group) stays an alt whatever its shape ("First Alt", "Second Alt"). A " Bot"
	-- name it does not give so is a random bot; any other name it does not list and not linked is gone.
	local function OwnInRoster(name)
		return signs[name] == "-" or (signs[name] == "+" and not inParty[name])
	end
	local function RandomBot(name)
		return who.Kind(name) == "random" and not OwnInRoster(name)
	end
	for name in pairs(SquidBotsLiteDB.alts) do
		if RandomBot(name) or (next(signs) and not signs[name] and not (SquidBotsLiteDB.linkedAlts and SquidBotsLiteDB.linkedAlts[name])) then
			SquidBotsLiteDB.alts[name] = nil
		end
	end
	for name in pairs(SquidBotsLiteDB.linkedAlts or {}) do
		if RandomBot(name) then SquidBotsLiteDB.linkedAlts[name] = nil end
	end
	for i = #list, 1, -1 do
		if RandomBot(list[i].name) then table.remove(list, i) end
	end
	SquidBotsLite_PurgeNonAlts()
	-- "bot list" names only this account's characters: those of a linked account logged in from here are kept
	-- (SquidBotsLiteDB.linkedAlts), offline when the server does not list them.
	for name in pairs(SquidBotsLiteDB.linkedAlts or {}) do
		if not seen[name] then table.insert(list, { name = name, online = false, linked = true }) end
	end
	table.sort(list, function(a, b)
		if a.online ~= b.online then return a.online end
		return a.name < b.name
	end)
	return list
end

-- 2.9.5: what the dashboard, the missions and the sheets kept for names that are not alts (random bots of
-- yesterday's raids, taken for alts by older versions) goes. The character played keeps its own card.
function SquidBotsLite_PurgeNonAlts()
	local alts, me = SquidBotsLiteDB.alts or {}, UnitName("player")
	local function Keep(name, entry)
		return alts[name] or name == me or (type(entry) == "table" and entry.self)
			or (SquidBotsLiteDB.altsUnsure and SquidBotsLiteDB.altsUnsure[name])
	end
	local function Purge(t)
		if type(t) ~= "table" then return end
		for name, entry in pairs(t) do
			if type(name) == "string" and not Keep(name, entry) then t[name] = nil end
		end
	end
	for _, store in pairs(SquidBotsLiteDB.dashboard or {}) do Purge(store) end
	for _, key in ipairs({ "missionOut", "missionSkill", "missionOrder", "missionLast", "missionPick", "missionMinutes",
		"missionTotal", "altInfo" }) do
		Purge(SquidBotsLiteDB[key])
	end
end

local function NoteAlt(unit)
	local name = UnitName(unit)
	if not name or name == UNKNOWNOBJECT then return end
	local level = UnitLevel(unit)
	if not level or level <= 0 then return end
	local class, token = UnitClass(unit)
	SquidBotsLiteDB.altInfo = SquidBotsLiteDB.altInfo or {}
	local info = SquidBotsLiteDB.altInfo[name] or {}
	if info.level ~= level then info.xp, info.rest = nil, nil end
	info.level, info.class, info.token = level, class, token
	if unit == "player" then
		local max = UnitXPMax("player")
		if max and max > 0 and level < (MAX_PLAYER_LEVEL or 60) then
			info.xp = math.floor(100 * UnitXP("player") / max)
			info.rest = math.floor(100 * (GetXPExhaustion() or 0) / max)
		else
			info.xp = nil
		end
	end
	SquidBotsLiteDB.altInfo[name] = info
end

-- "12g 3s 4c, ..., |cff00ff0045|cffffd333/|cff00ff0012%|cffffffff XP" (StatsAction): xp and rested, in %.
function SquidBotsLite_NoteStats(name, message)
	local plain = (message or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	SquidBotsLiteDB.altInfo = SquidBotsLiteDB.altInfo or {}
	local info = SquidBotsLiteDB.altInfo[name] or {}
	if not plain:find("^%d+[gsc]") then return end
	local xp, rest = plain:match("(%d+)/(%d+)%% XP")
	info.xp, info.rest = tonumber(xp), tonumber(rest)
	if plain:find("^%d+[gsc]") then info.gold = plain:match("^([^,]+)") end
	SquidBotsLiteDB.altInfo[name] = info
end

local function NoteGroup()
	NoteAlt("player")
	for i = 1, 4 do NoteAlt("party" .. i) end
	-- Five alts or more make a raid: party1-4 then hold only the player's own subgroup.
	for i = 1, GetNumRaidMembers() do NoteAlt("raid" .. i) end
end

local function AltLine(name)
	local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[name]
	if not info or not info.level then return "|cff808080" .. L.ALTS_UNKNOWN .. "|r" end
	local color = info.token and RAID_CLASS_COLORS and RAID_CLASS_COLORS[info.token]
	local class = info.class or ""
	if color then class = string.format("|cff%02x%02x%02x%s|r", color.r * 255, color.g * 255, color.b * 255, class) end
	local line = string.format(L.ALTS_LEVEL, info.level, class)
	if info.spec then line = line .. " |cffaaaaaa- " .. info.spec .. "|r"
	elseif info.noSpec and (info.level or 0) >= 10 then line = line .. " |cffff9933- " .. L.ALTS_NO_SPEC .. "|r" end
	return line
end

local function ShowXP(bar, name)
	local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[name]
	if info and info.xp then
		bar:SetValue(info.xp)
		bar.rest:SetWidth(math.max(1, bar:GetWidth() * math.min(100 - info.xp, info.rest or 0) / 100))
		if (info.rest or 0) > 0 then bar.rest:Show() else bar.rest:Hide() end
		bar:Show()
	else
		bar:Hide()
	end
end

-- The online alts are asked "stats" now and then (at most once a minute each), for their xp: answer hidden.
local altStatsAt, altSpecAsked = {}, {}
local function AskAltStats()
	local now = GetTime()
	for _, alt in ipairs(roster) do
		if alt.online and (not altStatsAt[alt.name] or now - altStatsAt[alt.name] > 60) then
			altStatsAt[alt.name] = now
			Whisper(alt.name, "stats")
		end
		-- Its specialization too, once a session, if it is in the group (the panel of specializations asks the same).
		local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[alt.name]
		if alt.online and not (info and info.spec) and not altSpecAsked[alt.name] then
			altSpecAsked[alt.name] = true
			AskSpecs(alt.name)
		end
	end
end

local function IsStatsAnswer(message, name)
	return altStatsAt[name] and GetTime() - altStatsAt[name] < K.STATS_WINDOW
		and (message:find("%|cffffffff XP", 1, true) or message:find("|h|cffffffff Bag", 1, true)) and true or false
end
-- A bot answers on the channel of the last order it got within a second, so the group channels too.
for _, e in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER" }) do
	ChatFrame_AddMessageEventFilter(e, function(_, _, message, name)
		if IsStatsAnswer(message, name) then return true end
	end)
end

local function RefreshAlts()
	if not altsFrame then return end
	NoteGroup()
	-- 25 alts for a raid: the list scrolls (wheel or bar), K.ALT_ROWS at a time.
	-- After 3.1.4: the list as the player sorts it, the hidden alts out (AltsList.lua); the count stays the roster's.
	local AL = SquidBotsLite_AltsList
	local view = AL and AL.View(roster) or roster
	if altsFrame.sort then altsFrame.sort:SetText(AL and AL.SortLabel() or "") end
	if SquidBotsLite_MuteChanged then SquidBotsLite_MuteChanged() end
	altsFrame:SetHeight(K.ALT_TOP + math.max(1, math.min(#view, K.ALT_ROWS)) * K.ALT_ROW_H + 44)
	FauxScrollFrame_Update(altsFrame.scroll, #view, K.ALT_ROWS, K.ALT_ROW_H)
	local offset = FauxScrollFrame_GetOffset(altsFrame.scroll)
	local online = 0
	for _, alt in ipairs(roster) do if alt.online then online = online + 1 end end
	altsFrame.count:SetText(#roster > 0 and string.format(L.ALTS_COUNT, online, #roster) or "")
	for i, row in ipairs(altRows) do
		local alt = view[i + offset]
		row.alt = alt
		if alt then
			-- Logging in or out (2.9.4): shown at once as it will be, the toggle off until the server says so.
			local isOn = alt.online
			if alt.pending then isOn = alt.pending == "in" end
			local name = isOn and ui.ClassName(alt.name) or ("|cff9d9d9d" .. alt.name .. "|r")
			if alt.linked then name = name .. " |cff8888aa(" .. L.ALTS_LINKED .. ")|r" end
			row.name:SetText(name .. (AL and AL.NameSuffix(alt.name) or ""))
			-- Level, class, spec; its gathering skill as an icon, and a gold word while it is out on a mission.
			local line = AltLine(alt.name)
			local skill = SquidBotsLiteDB.missionSkill and SquidBotsLiteDB.missionSkill[alt.name]
			if skill and ui.SKILL_ICON[skill] then line = line .. "  |T" .. ui.SKILL_ICON[skill] .. ":12:12|t" end
			local mission = SquidBotsLite_MissionOf and SquidBotsLite_MissionOf(alt.name)
			if mission then
				line = line .. "  |cffffd100" .. string.format(L.ALTS_MISSION, mission.minutes, mission.items) .. "|r"
			end
			if alt.pending then line = line .. "  |cffffd100" .. (alt.pending == "in" and L.ALTS_IN or L.ALTS_OUT) .. "|r" end
			row.info:SetText(line .. (AL and AL.InfoSuffix(alt.name) or ""))
			ShowXP(row.xp, alt.name)
			ui.ClassIcon(row.icon, alt.name)
			row.icon:SetDesaturated(not isOn)
			row.icon:SetAlpha(isOn and 1 or 0.55)
			row.dot:SetTexture(alt.pending and "Interface\\FriendsFrame\\StatusIcon-Away"
				or isOn and "Interface\\FriendsFrame\\StatusIcon-Online" or "Interface\\FriendsFrame\\StatusIcon-Offline")
			row:SetBackdropColor(isOn and 0.10 or 0.07, isOn and 0.10 or 0.07, isOn and 0.12 or 0.08, 0.95)
			ui.SetIcon(row.toggle, isOn and "Interface\\Icons\\Spell_ChargeNegative" or "Interface\\Icons\\Spell_ChargePositive",
				not alt.pending)
			if alt.online and not alt.pending then row.summon:Show() else row.summon:Hide() end
			if alt.online and not alt.pending and SquidBotsLite_OpenSheet then row.sheet:Show() else row.sheet:Hide() end
			row:Show()
		else
			row:Hide()
		end
	end
	if #roster == 0 then
		altsFrame.status:SetText(L.ALTS_EMPTY)
	else
		altsFrame.status:SetText("")
	end
end

local function AltsTexts()
	if not altsFrame then return end
	altsFrame.title:SetText("SquidBots Manager - " .. L.ALTS)
	altsFrame.teams:SetText(L.TEAMS)
	altsFrame.dashboard:SetText(L.DASHBOARD)
	altsFrame.missions:SetText(L.MISSIONS)
	altsFrame.gquests:SetText(L.GQUESTS)
	altsFrame.help:SetText(L.ALTS_HELP)
end

-- Teams: named lists of characters kept account-wide (SquidBotsLiteDB.teams), logged in one a second with the same
-- ".playerbots bot add" a player types; a sixth member turns the party into a raid on the server's side.
local loginQueue, loginNext = {}, 0

local function QueueBots(command, names)
	for _, name in ipairs(names) do table.insert(loginQueue, command .. " " .. name) end
end

-- A team's alts (a team saved before 2.9.5 from a group may name random bots: left out).
local function TeamNames(name)
	local names = {}
	for _, n in ipairs((SquidBotsLiteDB.teams or {})[name] or {}) do
		if SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[n] then table.insert(names, n) end
	end
	return names
end

local function GroupNames()
	local names, me = {}, UnitName("player")
	local raid = GetNumRaidMembers()
	for i = 1, (raid > 0 and raid or 4) do
		local n = UnitName((raid > 0 and "raid" or "party") .. i)
		-- Only the player's alts: a random bot of the group logged in by "add" would be taken for an alt.
		if n and n ~= me and n ~= UNKNOWNOBJECT and SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[n] then
			table.insert(names, n)
		end
	end
	return names
end

-- After 3.1.4: the alts of the group that are offline (their names stay in the group), to log in at once.
local function GroupOfflineAlts()
	local names, me = {}, UnitName("player")
	local raid = GetNumRaidMembers()
	local db = SquidBotsLiteDB
	for i = 1, (raid > 0 and raid or 4) do
		local unit = (raid > 0 and "raid" or "party") .. i
		local n = UnitName(unit)
		if n and n ~= me and n ~= UNKNOWNOBJECT and not UnitIsConnected(unit)
			and ((db.alts and db.alts[n]) or (db.altsUnsure and db.altsUnsure[n])) then
			table.insert(names, n)
		end
	end
	return names
end

local function OnlineAltNames()
	local names = {}
	for _, alt in ipairs(roster) do
		if alt.online and SquidBotsLiteDB.alts and SquidBotsLiteDB.alts[alt.name] then table.insert(names, alt.name) end
	end
	return names
end

local pendingTeam
StaticPopupDialogs.SQUIDBOTSLITE_TEAM = {
	text = "%s", button1 = OKAY, button2 = CANCEL, hasEditBox = 1, maxLetters = 24, timeout = 0, whileDead = 1,
	hideOnEscape = 1,
	OnAccept = function(self)
		local box = _G[self:GetName() .. "EditBox"]
		local name = strtrim(box:GetText() or "")
		if name == "" or not pendingTeam then return end
		SquidBotsLiteDB.teams = SquidBotsLiteDB.teams or {}
		SquidBotsLiteDB.teams[name] = pendingTeam
		Print(string.format(L.T_SAVED, name, #pendingTeam))
		pendingTeam = nil
	end,
	EditBoxOnEnterPressed = function(self)
		StaticPopupDialogs.SQUIDBOTSLITE_TEAM.OnAccept(self:GetParent())
		self:GetParent():Hide()
	end,
	EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

local function SaveTeam(names)
	if #names == 0 then Print(L.T_EMPTY) return end
	pendingTeam = names
	StaticPopupDialogs.SQUIDBOTSLITE_TEAM.text = L.T_NAME
	StaticPopup_Show("SQUIDBOTSLITE_TEAM")
end

local function TeamsMenu()
	local items = { { text = L.TEAMS, isTitle = true, notCheckable = true } }
	local AL = SquidBotsLite_AltsList
	local offline = GroupOfflineAlts()
	table.insert(items, { text = string.format(AL.T("GROUP_LOGIN"), #offline), notCheckable = true, disabled = #offline == 0,
		func = function()
			QueueBots("add", offline)
			Print(string.format(AL.T("GROUP_STARTED"), #offline))
		end })
	local names = {}
	for name in pairs(SquidBotsLiteDB.teams or {}) do table.insert(names, name) end
	table.sort(names)
	if #names == 0 then table.insert(items, { text = L.T_NONE, notCheckable = true, disabled = true }) end
	for _, name in ipairs(names) do
		local members = TeamNames(name)
		table.insert(items, { text = name, hasArrow = true, notCheckable = true, menuList = {
			{ text = table.concat(members, ", "), notCheckable = true, disabled = true },
			{ text = string.format(L.T_LOGIN, #members), notCheckable = true, func = function()
				QueueBots("add", members)
				Print(string.format(L.T_STARTED, name, #members))
			end },
			{ text = L.T_LOGOUT, notCheckable = true, func = function() QueueBots("remove", members) end },
			AL.TeamItems(name)[1], AL.TeamItems(name)[2],
			{ text = L.T_DELETE, notCheckable = true, func = function() SquidBotsLiteDB.teams[name] = nil end },
		} })
	end
	table.insert(items, { text = AL.T("NEW"), notCheckable = true, func = function() AL.EditTeam(nil) end })
	table.insert(items, { text = L.T_SAVE_GROUP, notCheckable = true, func = function() SaveTeam(GroupNames()) end })
	table.insert(items, { text = L.T_SAVE_ONLINE, notCheckable = true, func = function() SaveTeam(OnlineAltNames()) end })
	ShowMenu(items)
end

-- Linked accounts: ".playerbots account setKey / link / linkedAccounts / unlink" and ".playerbots bot addaccount".
-- The server puts the account name straight into its SQL: the addon sends only letters, digits and _.
local function SafeName(text)
	text = strtrim(text or "")
	if text == "" or text:find("[^%w_]") then Print(L.A_BAD) return end
	return text
end

local function AccountCommand(text)
	SquidBotsLite_Command(".playerbots account " .. text)
end

local linkStep = {}
StaticPopupDialogs.SQUIDBOTSLITE_ACCOUNT = {
	text = "%s", button1 = OKAY, button2 = CANCEL, hasEditBox = 1, maxLetters = 32, timeout = 0, whileDead = 1,
	hideOnEscape = 1,
	OnAccept = function(self)
		local value = SafeName(_G[self:GetName() .. "EditBox"]:GetText())
		if not value then return end
		if linkStep.kind == "key" then
			AccountCommand("setKey " .. value)
		elseif linkStep.kind == "name" then
			linkStep = { kind = "keyfor", account = value }
			local nextAsk = function()
				StaticPopupDialogs.SQUIDBOTSLITE_ACCOUNT.text = string.format(L.A_KEYFOR, value)
				StaticPopup_Show("SQUIDBOTSLITE_ACCOUNT")
			end
			-- The same dialog cannot show again while it is closing: the next frame asks for the key.
			ui.After(0, nextAsk)
			return
		elseif linkStep.kind == "keyfor" then
			AccountCommand("link " .. linkStep.account .. " " .. value)
			SquidBotsLiteDB.linked = SquidBotsLiteDB.linked or {}
			SquidBotsLiteDB.linked[linkStep.account] = true
		end
		linkStep = {}
	end,
	EditBoxOnEnterPressed = function(self)
		local parent = self:GetParent()
		StaticPopupDialogs.SQUIDBOTSLITE_ACCOUNT.OnAccept(parent)
		parent:Hide()
	end,
	EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

local function AskAccount(kind, text)
	linkStep = { kind = kind }
	StaticPopupDialogs.SQUIDBOTSLITE_ACCOUNT.text = text
	StaticPopup_Show("SQUIDBOTSLITE_ACCOUNT")
end

local function AccountsMenu()
	local items = { { text = L.ACCOUNTS, isTitle = true, notCheckable = true } }
	local names = {}
	for name in pairs(SquidBotsLiteDB.linked or {}) do table.insert(names, name) end
	table.sort(names)
	if #names == 0 then table.insert(items, { text = L.A_NONE, notCheckable = true, disabled = true }) end
	for _, name in ipairs(names) do
		table.insert(items, { text = name, hasArrow = true, notCheckable = true, menuList = {
			{ text = L.A_LOGIN_ALL, notCheckable = true, func = function()
				SquidBotsLite_AltsList.AccountLogin(name)
				BotCommand("addaccount " .. name)
				refreshAt = GetTime() + K.AFTER_TOGGLE + 2
			end },
			SquidBotsLite_AltsList.AccountItem(name, RefreshAlts),
			{ text = L.A_UNLINK, notCheckable = true, func = function()
				AccountCommand("unlink " .. name)
				SquidBotsLiteDB.linked[name] = nil
			end },
		} })
	end
	table.insert(items, { text = L.A_SHOW, notCheckable = true, func = function() AccountCommand("linkedAccounts") end })
	table.insert(items, { text = L.A_LINK, notCheckable = true, func = function() AskAccount("name", L.A_NAME) end })
	table.insert(items, { text = L.A_KEY, notCheckable = true, func = function() AskAccount("key", L.A_MYKEY) end })
	table.insert(items, { text = L.A_HOWTO, notCheckable = true, disabled = true })
	ShowMenu(items)
end

local function TickLogins()
	if #loginQueue == 0 or GetTime() < loginNext then return end
	loginNext = GetTime() + 1
	BotCommand(table.remove(loginQueue, 1))
	if #loginQueue == 0 and altsFrame and altsFrame:IsShown() then refreshAt = GetTime() + K.AFTER_TOGGLE end
end

local function BuildAlts()
	altsFrame = CreateFrame("Frame", "SquidBotsLiteAlts", UIParent)
	altsFrame:SetWidth(548)
	altsFrame:SetHeight(K.ALT_TOP + K.ALT_ROWS * K.ALT_ROW_H + 44)
	altsFrame:SetPoint("CENTER")
	altsFrame:SetBackdrop(PANEL_BACKDROP)
	altsFrame:SetBackdropColor(0.04, 0.04, 0.05, 0.96)
	altsFrame:SetFrameStrata("DIALOG")
	altsFrame:SetMovable(true)
	altsFrame:SetToplevel(true)
	altsFrame:SetScript("OnMouseDown", function() CloseDropDownMenus() end)
	altsFrame:EnableMouse(true)
	altsFrame:SetClampedToScreen(true)
	altsFrame:RegisterForDrag("LeftButton")
	altsFrame:SetScript("OnDragStart", altsFrame.StartMoving)
	altsFrame:SetScript("OnDragStop", altsFrame.StopMovingOrSizing)
	-- Escape closes it, as any game window.
	table.insert(UISpecialFrames, "SquidBotsLiteAlts")
	altsFrame.title = altsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	altsFrame.title:SetPoint("TOP", 0, -14)
	local close = CreateFrame("Button", nil, altsFrame, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	-- The menus on the left, the count of alts logged in and Refresh on the right.
	local x = 16
	-- The Alts Dashboard first, then the missions and the teams; the accounts are an icon after the others (Alts.lua).
	SquidBotsLite_AccountsMenu = AccountsMenu
	for _, def in ipairs({ { "dashboard", function() if SquidBotsLite_ShowDashboard then SquidBotsLite_ShowDashboard() end end },
		-- Missions.lua: send a logged-in alt gathering on its own.
		{ "missions", function() if SquidBotsLite_ShowMissions then SquidBotsLite_ShowMissions() end end },
		-- GroupQuests.lua: the group's quests, one column per alt (3.1.2). Four buttons now: narrower.
		{ "gquests", function() if SquidBotsLite_ShowGroupQuests then SquidBotsLite_ShowGroupQuests() end end },
		{ "teams", TeamsMenu } }) do
		local button = CreateFrame("Button", nil, altsFrame, "UIPanelButtonTemplate")
		button:SetWidth(72)
		button:SetHeight(22)
		button:SetPoint("TOPLEFT", x, -36)
		button:SetScript("OnClick", def[2])
		altsFrame[def[1]] = button
		x = x + 75
	end
	-- Alts.lua: the alts' quests and trainers panel and their log, two icons after the menus.
	if SquidBotsLite_AltsButtons then SquidBotsLite_AltsButtons(altsFrame, x) end
	altsFrame.refresh = ui.IconButton(altsFrame, 22, "Interface\\Buttons\\UI-RefreshButton",
		function() return L.ALTS_REFRESH, L.TIP_ALTS_REFRESH end, function() AskRoster() end)
	altsFrame.refresh.icon:SetTexCoord(0, 1, 0, 1)
	altsFrame.refresh:SetPoint("TOPRIGHT", -18, -36)
	altsFrame.count = altsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	-- On the title's line, left of the close button: the icons of the menu row fill it up to Refresh.
	altsFrame.count:SetPoint("TOPRIGHT", -36, -17)
	ui.Rule(altsFrame, -66)
	altsFrame.status = altsFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	altsFrame.status:SetPoint("TOPLEFT", 20, -K.ALT_TOP - 8)
	altsFrame.status:SetWidth(450)
	altsFrame.status:SetJustifyH("LEFT")
	for i = 1, K.ALT_ROWS do
		local row = CreateFrame("Frame", nil, altsFrame)
		row:SetWidth(492)
		row:SetHeight(K.ALT_ROW_H - 4)
		row:SetPoint("TOPLEFT", 16, -K.ALT_TOP - (i - 1) * K.ALT_ROW_H)
		-- Its portrait or class icon, with the friends list's dot: green logged in, grey offline.
		row.icon = row:CreateTexture(nil, "ARTWORK")
		row.icon:SetWidth(34)
		row.icon:SetHeight(34)
		row.icon:SetPoint("LEFT", 6, 0)
		row.dot = row:CreateTexture(nil, "OVERLAY")
		row.dot:SetWidth(14)
		row.dot:SetHeight(14)
		row.dot:SetPoint("BOTTOMRIGHT", row.icon, "BOTTOMRIGHT", 4, -3)
		row.name = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		row.name:SetPoint("TOPLEFT", 50, -6)
		row.name:SetWidth(250)
		row.name:SetJustifyH("LEFT")
		row.info = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.info:SetPoint("TOPLEFT", 50, -22)
		row.info:SetWidth(260)
		row.info:SetHeight(12)
		row.info:SetJustifyH("LEFT")
		row.xp = CreateFrame("StatusBar", nil, row)
		row.xp:SetWidth(180)
		row.xp:SetHeight(3)
		row.xp:SetPoint("TOPLEFT", 50, -37)
		row.xp:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
		row.xp:SetStatusBarColor(0.58, 0.0, 0.55)
		row.xp:SetMinMaxValues(0, 100)
		row.xp.bg = row.xp:CreateTexture(nil, "BACKGROUND")
		row.xp.bg:SetAllPoints()
		row.xp.bg:SetTexture(0, 0, 0, 0.6)
		-- Rested xp, in blue right after the xp gained, as on the game's own bar.
		row.xp.rest = row.xp:CreateTexture(nil, "ARTWORK")
		row.xp.rest:SetTexture("Interface\\TargetingFrame\\UI-StatusBar")
		row.xp.rest:SetVertexColor(0.0, 0.39, 0.88, 0.6)
		row.xp.rest:SetHeight(3)
		row.xp.rest:SetPoint("LEFT", row.xp:GetStatusBarTexture(), "RIGHT", 0, 0)
		row.xp:Hide()
		-- On the right, from the edge: log in / out, then Summon and the bot sheet while it is logged in.
		row.toggle = ui.IconButton(row, 26, "Interface\\Icons\\Spell_ChargePositive", function(self)
			local alt = self:GetParent().alt
			if alt and alt.online then return L.ALTS_REMOVE, L.TIP_ALT_REMOVE end
			return L.ALTS_ADD, L.TIP_ALT_ADD
		end, function(self)
			local alt = self:GetParent().alt
			if not alt then return end
			BotCommand((alt.online and "remove " or "add ") .. alt.name)
			alt.pending, alt.pendingAt = alt.online and "out" or "in", GetTime()
			-- Only a safety net: the "- ok" line or the group's change asks the list again at once.
			refreshAt = GetTime() + K.AFTER_TOGGLE + 5
			RefreshAlts()
		end)
		row.toggle:SetPoint("RIGHT", -10, 0)
		-- An alt logs in where it logged out: Summon brings it over.
		row.summon = ui.IconButton(row, 26, "Interface\\Icons\\Spell_Shadow_Twilight",
			function() return L.ALTS_SUMMON, L.TIP_ALT_SUMMON end, function(self)
			local alt = self:GetParent().alt
			if alt then Whisper(alt.name, "summon") end
		end)
		row.summon:SetPoint("RIGHT", row.toggle, "LEFT", -6, 0)
		row.sheet = ui.IconButton(row, 26, K.SHEET_ICON, function() return L.ALTS_SHEET, L.TIP_SHEET end, function(self)
			local alt = self:GetParent().alt
			if alt and SquidBotsLite_OpenSheet then
				SquidBotsLiteDB.sheetOpened = true
				SquidBotsLite_OpenSheet(alt.name)
			end
		end)
		row.sheet:SetPoint("RIGHT", row.summon, "LEFT", -6, 0)
		-- A gold glow that breathes until the player has opened a sheet once: the feature is new.
		row.sheet.glow = row.sheet:CreateTexture(nil, "OVERLAY")
		row.sheet.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
		row.sheet.glow:SetBlendMode("ADD")
		row.sheet.glow:SetWidth(50)
		row.sheet.glow:SetHeight(50)
		row.sheet.glow:SetPoint("CENTER")
		row.sheet:SetScript("OnUpdate", function(self)
			if SquidBotsLiteDB.sheetOpened then self.glow:Hide() return end
			self.glow:SetAlpha(0.35 + 0.35 * math.sin(GetTime() * 4))
		end)
		-- A logged-in alt's card opens its bot sheet (Manager.lua, beta).
		row:EnableMouse(true)
		row:SetScript("OnEnter", function(self)
			local alt = self.alt
			if not alt then return end
			local info = SquidBotsLiteDB.altInfo and SquidBotsLiteDB.altInfo[alt.name] or {}
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(alt.name)
			GameTooltip:AddLine(AltLine(alt.name), 1, 1, 1)
			if info.xp then GameTooltip:AddLine(string.format(L.ALTS_XP, info.xp, info.rest or 0), 0.8, 0.5, 1) end
			if info.gold then GameTooltip:AddLine(string.format(L.ALTS_GOLD, info.gold), 1, 0.82, 0) end
			if alt.linked then GameTooltip:AddLine(L.ALTS_FROM_LINKED, 0.55, 0.55, 0.85, true) end
			SquidBotsLite_AltsList.Tooltip(alt.name)
			GameTooltip:AddLine(L.ALTS_LOOK, 0.6, 0.6, 0.6, true)
			if alt.online and SquidBotsLite_OpenSheet then GameTooltip:AddLine(L.ALTS_TIP_CLICK, 0.4, 0.8, 1) end
			GameTooltip:Show()
		end)
		row:SetScript("OnLeave", function() GameTooltip:Hide() end)
		row:SetScript("OnMouseUp", function(self, button)
			if button == "RightButton" then
				if self.alt then ShowMenu(SquidBotsLite_AltsList.RowItems(self.alt, RefreshAlts)) end
				return
			end
			if self.alt and self.alt.online and SquidBotsLite_OpenSheet then
				SquidBotsLiteDB.sheetOpened = true
				SquidBotsLite_OpenSheet(self.alt.name)
			end
		end)
		-- After its own scripts: the card's border lights up under the mouse.
		ui.Card(row)
		row:Hide()
		altRows[i] = row
	end
	altsFrame.scroll = CreateFrame("ScrollFrame", "SquidBotsLiteAltsScroll", altsFrame, "FauxScrollFrameTemplate")
	altsFrame.scroll:SetPoint("TOPLEFT", 16, -K.ALT_TOP)
	altsFrame.scroll:SetPoint("BOTTOMRIGHT", -36, 44)
	altsFrame.scroll:SetScript("OnVerticalScroll", function(self, offset)
		FauxScrollFrame_OnVerticalScroll(self, offset, K.ALT_ROW_H, RefreshAlts)
	end)
	-- Under the rows, so that their buttons still take the clicks; the rows pass the wheel on to it.
	altsFrame.scroll:SetFrameLevel(altsFrame:GetFrameLevel())
	for _, row in ipairs(altRows) do
		row:EnableMouseWheel(true)
		row:SetScript("OnMouseWheel", function(_, delta)
			local bar = _G.SquidBotsLiteAltsScrollScrollBar
			bar:SetValue(bar:GetValue() - delta * K.ALT_ROW_H)
		end)
	end
	altsFrame.footer = altsFrame:CreateTexture(nil, "ARTWORK")
	altsFrame.footer:SetTexture("Interface\\Buttons\\WHITE8X8")
	altsFrame.footer:SetVertexColor(1, 0.82, 0, 0.18)
	altsFrame.footer:SetHeight(1)
	altsFrame.footer:SetPoint("BOTTOMLEFT", 16, 34)
	altsFrame.footer:SetPoint("BOTTOMRIGHT", -16, 34)
	altsFrame.help = altsFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	altsFrame.help:SetPoint("BOTTOMLEFT", 18, 16)
	altsFrame.help:SetWidth(360)
	altsFrame.sort = CreateFrame("Button", nil, altsFrame, "UIPanelButtonTemplate")
	altsFrame.sort:SetWidth(136)
	altsFrame.sort:SetHeight(20)
	altsFrame.sort:SetPoint("BOTTOMRIGHT", -16, 9)
	altsFrame.sort:SetScript("OnClick", function() ShowMenu(SquidBotsLite_AltsList.SortItems(roster, RefreshAlts)) end)
	altsFrame.help:SetJustifyH("LEFT")
	altsFrame.help:SetWidth(250)
	-- 3.1.6: Mute bots, left of Sort.
	altsFrame.mute = CreateFrame("Button", nil, altsFrame, "UIPanelButtonTemplate")
	altsFrame.mute:SetWidth(112)
	altsFrame.mute:SetHeight(20)
	altsFrame.mute:SetPoint("RIGHT", altsFrame.sort, "LEFT", -6, 0)
	altsFrame.mute:SetScript("OnClick", function()
		local A = SquidBotsLite_Alts
		if A and A.SetMute then A.SetMute(not SquidBotsLiteDB.mute) end
	end)
	altsFrame.mute:SetScript("OnEnter", function(self)
		local A = SquidBotsLite_Alts
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(L.TIP_MUTE, 1, 1, 1, true)
		if not (A and A.CanMute and A.CanMute()) then GameTooltip:AddLine(L.TIP_MUTE_OLD, 1, 0.3, 0.3, true) end
		GameTooltip:Show()
	end)
	altsFrame.mute:SetScript("OnLeave", function() GameTooltip:Hide() end)
	ui.FlattenAll(altsFrame)
	altsFrame:Hide()
	AltsTexts()
end

-- 3.1.6: the Mute button's label: lit while the player's bots are muted, grey on a realm without it.
function SquidBotsLite_MuteChanged()
	if not altsFrame or not altsFrame.mute then return end
	local A = SquidBotsLite_Alts
	altsFrame.mute:SetText(SquidBotsLiteDB.mute and ("|cff66ff66" .. L.MUTE_BTN_ON .. "|r") or L.MUTE_BTN)
	if A and A.CanMute and A.CanMute() then altsFrame.mute:Enable() else altsFrame.mute:Disable() end
end

ShowAlts = function()
	if SquidBotsLiteDashboard and SquidBotsLiteDashboard:IsShown() then SquidBotsLiteDashboard:Hide() end
	altsFrame:Show()
	AskRoster()
end

-- Called with the other refreshes: a new list after a log in / out, a word if the server stays silent.
local readingLinks

-- The roster's row of an alt; a log in / out confirmed or refused by the server (also ONLINE / OFFLINE, Alts.lua).
local function SetAltOnline(name, online)
	for _, alt in ipairs(roster) do
		if alt.name == name then
			if online ~= nil then alt.online = online end
			alt.pending = nil
		end
	end
	-- Several alts logging in one after the other: one list at the end of the queue (TickLogins), not one each.
	refreshAt = GetTime() + (#loginQueue > 0 and K.AFTER_TOGGLE or 0.5)
	RefreshAlts()
end
SquidBotsLite_AltOnline = function(name, online) if altsFrame then SetAltOnline(name, online) end end

local function TickAlts()
	TickLogins()
	local now = GetTime()
	-- Runs with the panel closed too: Missions and the dashboard ask the list without it.
	if refreshAt and now >= refreshAt then
		AskRoster()
	elseif rosterAskedAt and now - rosterAskedAt > K.ROSTER_WAIT then
		rosterAskedAt = nil
		altsFrame.status:SetText(L.ALTS_NO_REPLY)
	end
end

-- Only the roster the panel asked for is read, and kept out of the chat; a "bot list" typed by hand shows.
local function OnSystem(message)
	-- "add: Name - ok" / "addaccount: Name - ok": a character logged in by the player is one of their alts, also
	-- those of a linked account, which "bot list" alone never shows offline.
	local added = message:match("^add: (.-) %- ok$") or message:match("^addaccount: (.-) %- ok$")
	local removed = message:match("^remove: (.-) %- ok$")
	if added or removed then SetAltOnline(added or removed, added and true or false) end
	-- "add: Name - <reason>" or a "Failure: ..." line: the row goes back to what it was.
	local refused = message:match("^add: (.-) %- ") or message:match("^addaccount: (.-) %- ")
		or message:match("^remove: (.-) %- ")
	if refused and not added and not removed then SetAltOnline(refused, nil) end
	if message:find("^Failure") then
		for _, alt in ipairs(roster) do alt.pending = nil end
		RefreshAlts()
	end
	-- "add" of a name that is not this account's (last roster) and not "addaccount": a random bot, whatever its name
	-- (3.0: the surname may be gone). Before any roster, the server's answer or the " Bot" surname tells.
	if added and not message:find("^addaccount: ") then
		local own = false
		for _, alt in ipairs(roster) do if alt.name == added and not alt.linked then own = true end end
		if not own and (#roster > 0 or who.Kind(added) == "random") then added = nil end
	end
	if added then
		SquidBotsLiteDB.alts = SquidBotsLiteDB.alts or {}
		SquidBotsLiteDB.alts[added] = true
		if SquidBotsLiteDB.altsUnsure then SquidBotsLiteDB.altsUnsure[added] = nil end
		-- Not in the last roster as one of this account's: a character of a linked account.
		local own = false
		for _, alt in ipairs(roster) do if alt.name == added and not alt.linked then own = true end end
		if not own and message:find("^addaccount: ") then
			SquidBotsLiteDB.linkedAlts = SquidBotsLiteDB.linkedAlts or {}
			SquidBotsLiteDB.linkedAlts[added] = true
		end
		if message:find("^addaccount: ") then SquidBotsLite_AltsList.NoteAccount(added) end
	end
	-- "Linked accounts:" then "- name" lines, or "No linked accounts."
	if message == "No linked accounts." then SquidBotsLiteDB.linked = {} end
	if message == "Linked accounts:" then SquidBotsLiteDB.linked, readingLinks = {}, GetTime() + 2 end
	local linked = readingLinks and GetTime() < readingLinks and message:match("^%- (%S+)$")
	if linked and linked ~= "Unknown" then SquidBotsLiteDB.linked[linked] = true end
	local text = message:match("^Bot roster: ?(.*)$")
	if text and rosterAskedAt then
		-- The chat frames may see this message after this handler: they still hide it for a second.
		rosterAskedAt, hideRosterUntil = nil, GetTime() + 1
		roster = ParseRoster(text)
		RefreshAlts()
		-- The alts bar follows the list (an alt confirmed, a random bot dropped by the cleanup).
		if SquidBotsLite_Alts and SquidBotsLite_Alts.RefreshTeam then SquidBotsLite_Alts.RefreshTeam() end
		AskAltStats()
		if SquidBotsLite_MissionsRoster then SquidBotsLite_MissionsRoster() end
		return true
	end
end
ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function(_, _, message)
	if (rosterAskedAt or (hideRosterUntil and GetTime() < hideRosterUntil)) and message:find("^Bot roster:") then
		return true
	end
end)

-- ---------------------------------------------------------------------------
-- Chat
-- ---------------------------------------------------------------------------
-- A party member of unknown role (invited by hand, not through lfg bot) is whispered "co ?" once: a bot
-- answers with its combat strategies, "coa tank" or "coa heal" giving its role. Question and answer are
-- kept out of the chat. Only members known as bots are asked (a bot answer, the "Bot" surname, an alt of
-- this account): a real player of the group would see the whisper (PTR report). /sbl roles off stops it.
local function LooksLikeBot(name)
	return IsCoaBot(name)
end

-- 3.5: in a battleground or an arena nothing is whispered, so a member's role (bot or player) is read without a word: a class with damage
-- trees only says it, a WotLK class shows its talents to an inspection (the tree with most points gives the role, as
-- in the specialization menu), one bot at a time. A CoA class waits for the realm's answer to "WHO?" (who.OnAddon).
local pvpRole = { DPS_ONLY = { ROGUE = true, HUNTER = true, MAGE = true, WARLOCK = true },
	GAP = 1.5, WAIT = 3, RETRY = 30, at = 0, tried = {} }

function pvpRole.FromTalents(token, points)
	local specs = WCR_SPECS[token]
	if not specs then return end
	local best, most = nil, 0
	for i = 1, 3 do
		if (points[i] or 0) > most then best, most = i, points[i] end
	end
	return best and specs[best][3]
end

function pvpRole.Tick(now)
	local pending = pvpRole.pending
	if pending and now - pending.at > pvpRole.WAIT then pvpRole.pending, pending = nil, nil end
	local raid = GetNumRaidMembers()
	for i = 1, raid > 0 and raid or 4 do
		local unit = (raid > 0 and "raid" or "party") .. i
		local name = UnitName(unit)
		if name and name ~= UNKNOWNOBJECT and name ~= UnitName("player") and not roleByName[name] then
			local _, token = UnitClass(unit)
			if pvpRole.DPS_ONLY[token] then
				roleByName[name] = "dps"
			elseif WCR_SPECS[token] and not pvpRole.pending and now - pvpRole.at >= pvpRole.GAP
				and not (pvpRole.tried[name] and now - pvpRole.tried[name] < pvpRole.RETRY)
				and CanInspect(unit) and CheckInteractDistance(unit, 1) and not (InspectFrame and InspectFrame:IsShown()) then
				pvpRole.at, pvpRole.tried[name] = now, now
				pvpRole.pending = { name = name, unit = unit, token = token, at = now }
				NotifyInspect(unit)
			end
		end
	end
end

function pvpRole.OnTalents()
	local pending = pvpRole.pending
	if not pending then return end
	pvpRole.pending = nil
	if UnitName(pending.unit) ~= pending.name or roleByName[pending.name] then return end
	local points = {}
	for i = 1, 3 do
		local _, _, spent = GetTalentTabInfo(i, true)
		points[i] = tonumber(spent) or 0
	end
	roleByName[pending.name] = pvpRole.FromTalents(pending.token, points)
end
pvpRole.frame = CreateFrame("Frame")
pvpRole.frame:RegisterEvent("INSPECT_TALENT_READY")
pvpRole.frame:SetScript("OnEvent", function() pvpRole.OnTalents() end)

local function ProbeRoles()
	if SquidBotsLiteDB.autoRoles == false then return end
	local _, instanceType = IsInInstance()
	if instanceType == "pvp" or instanceType == "arena" then
		pvpRole.Tick(GetTime())
		return
	end
	local now = GetTime()
	-- Every subgroup of a raid (the raid frames show a "?" for a role not known).
	local raid = GetNumRaidMembers()
	for i = 1, raid > 0 and raid or 4 do
		local unit = (raid > 0 and "raid" or "party") .. i
		local name = UnitName(unit)
		if name and name ~= UNKNOWNOBJECT and name ~= UnitName("player") and not roleByName[name] and UnitIsConnected(unit)
			-- 3.7: a second and last question 2 minutes later (an answer can get lost).
			and (not probedAt[name] or (not state.probedTwice[name] and now - probedAt[name] > K.PROBE_AGAIN))
			and LooksLikeBot(name) then
			firstSeen[name] = firstSeen[name] or now
			if now - firstSeen[name] >= K.PROBE_DELAY then
				if probedAt[name] then state.probedTwice[name] = true end
				probedAt[name] = now
				Whisper(name, "co ?")
			end
		end
	end
end

local function InProbeWindow(name)
	return probedAt[name] and GetTime() - probedAt[name] < K.PROBE_WINDOW
end

-- A bot still on its way (dungeon finder, loading screen) can answer "co ?" long after the window: its strategies are
-- still read, and hidden, as long as its role is unknown.
local function AwaitsStrategies(name, message)
	return (InProbeWindow(name) or (probedAt[name] and not roleByName[name])) and message:find("^Strategies: ")
end

local function OnStrategies(message, sender)
	local list = {}
	for strategy in message:sub(13):gmatch("[^,]+") do
		list[strtrim(strategy)] = true
	end
	local was = roleByName[sender]
	roleByName[sender] = (list["coa tank"] or list["tank"] or list["bear"]) and "tank"
		or (list["coa heal"] or list["heal"] or list["holy heal"]) and "heal" or "dps"
	knownBot[sender] = true
	if roleByName[sender] == "tank" and was ~= "tank" and (state.passive or not state.autoPull) then
		Whisper(sender, "nc -coa auto pull")
	end
end

-- 3.4.1: the "To [X Bot]: co ?" echo to a bot of the group is hidden whoever sent it (this addon, or the stand-alone
-- DungeonClear addon asking roles too): forming a raid of bots showed one line per bot. The bot's answer still
-- shows when this addon did not ask.
local function HideProbe(_, event, message, name)
	if (InProbeWindow(name) and message == "co ?") or AwaitsStrategies(name, message) then
		return true
	end
	if event == "CHAT_MSG_WHISPER_INFORM" and message == "co ?" and name and IsCoaBot(name) and UnitOf(name) then
		return true
	end
end
-- A bot answers on the channel of the last order it got within a second, so party too.
for _, e in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER",
	"CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER" }) do
	ChatFrame_AddMessageEventFilter(e, HideProbe)
end

-- 3.4.1: an order said to a raid or a battleground ("follow me", "stay here") made each bot whisper its fixed
-- acknowledgement, 24 lines for a raid of 25. With more than 5 members those exact lines from a bot of the group
-- are hidden and counted, and one line says it after a second. A free whisper or an AI MIND+ answer is never one of
-- them; a group of 5 or less is unchanged. /sbl acks off shows each line again.
-- 3.7: in every language the realm's bots speak (ai_playerbot_texts, its older texts too), without the final "." or "!".
local acks = { GATHER = 1, pending = {}, WORDS = {}, TEXTS = {
	following = { "Following", "Je suis", "Folge", "Folge dir", "跟随中", "正在跟随", "Te sigo", "Следую" },
	staying = { "Staying", "Je reste ici", "Bleibe hier", "Bleibe stehen", "待命中", "留在原地", "Me quedo aqui", "Остаюсь", "Стою" },
	fleeing = { "Fleeing", "Je m'enfui", "Fliehe", "逃跑中", "Huyendo", "Убегаю" },
	["running away"] = { "Running away", "Je m'enfuis", "Ich laufe weg", "도망치는 중입니다", "正在逃跑", "Estoy huyendo" },
	grinding = { "Grinding", "Grinde", "Farme", "刷怪中", "正在刷怪", "Farmeando", "Фармлю", "Гриндю" },
	attacking = { "Attacking", "Attaque en cours", "Greife an", "攻击中", "正在攻击", "Atacando", "Атакую" },
	["moving away from the group"] = { "Moving away from group", "Je m'éloigne du groupe", "Ich entferne mich von der Gruppe",
		"파티에서 멀어지는 중입니다", "正在远离队伍", "正在遠離隊伍", "Me estoy alejando del grupo", "Отхожу от группы" },
} }
for word, texts in pairs(acks.TEXTS) do
	for _, text in ipairs(texts) do acks.WORDS[text] = word end
end

-- The acknowledgement a line is ("following"...), or nil.
function acks.Word(message)
	return message and acks.WORDS[(message:gsub("’", "'"):gsub("[%s%.!]+$", ""))]
end

function acks.Applies(message, name)
	return SquidBotsLiteDB.ackSummary ~= false and acks.Word(message) ~= nil and GetNumRaidMembers() > 5
		and name ~= nil and IsCoaBot(name) and UnitOf(name) ~= nil
end

-- Counted from the event (once), hidden by the filter (it runs once per chat frame).
function acks.OnWhisper(message, name)
	if not acks.Applies(message, name) then return end
	local word = acks.Word(message)
	local entry = acks.pending[word]
	if not entry then
		entry = { count = 0, at = GetTime(), seen = {}, text = message }
		acks.pending[word] = entry
	end
	if not entry.seen[name] then
		entry.seen[name] = true
		entry.count = entry.count + 1
	end
end

function acks.Tick(now)
	for word, entry in pairs(acks.pending) do
		if now - entry.at >= acks.GATHER then
			acks.pending[word] = nil
			Print(string.format(L.ACKS, entry.count, SquidBotsLiteDB.lang == "fr" and entry.text or word))
		end
	end
end

ChatFrame_AddMessageEventFilter("CHAT_MSG_WHISPER", function(_, _, message, name)
	if acks.Applies(message, name) then return true end
end)
acks.frame = CreateFrame("Frame")
acks.frame:RegisterEvent("CHAT_MSG_WHISPER")
acks.frame:SetScript("OnEvent", function(_, _, message, name) acks.OnWhisper(message, name) end)
acks.frame:SetScript("OnUpdate", function() if next(acks.pending) then acks.Tick(GetTime()) end end)

local function OnWhisper(message, sender)
	if OnSpecReply(message, sender) then return end
	if IsStatsAnswer(message, sender) then
		SquidBotsLite_NoteStats(sender, message)
		RefreshAlts()
		return
	end
	if AwaitsStrategies(sender, message) then
		OnStrategies(message, sender)
		return
	end
	local level = message:match("[Ll]evel (%d+)")
	if not level then return end
	local class, token
	for _, name in ipairs(CLASSES) do
		if message:find(name, 1, true) then class = name break end
	end
	-- A Warcraft Reborn bot offers a WotLK class (after the CoA names: "Witch Hunter" is not a Hunter).
	if not class then
		for _, wotlk in ipairs(WCR_CLASSES) do
			if message:find(wotlk[1], 1, true) then
				class, token = SquidBotsLiteDB.lang == "fr" and wotlk[3] or wotlk[1], wotlk[2]
				break
			end
		end
	end
	-- A Wildcard Hero offers itself as "Hero" (class 10), in no class list above.
	if not class and message:find("%f[%a]Hero%f[%A]") then
		class = SquidBotsLiteDB.lang == "fr" and "Héros" or "Hero"
	end
	local lower = string.lower(message)
	if not class or not (lower:find("invite") or lower:find("service") or lower:find("ready") or lower:find("available") or lower:find("looking")) then
		return
	end
	-- An offer answers the player's ask (within 10 minutes), or comes from a bot already known: any other
	-- whisper with a level and a class is a player talking.
	if not ((K.askedAt and GetTime() - K.askedAt < 600) or who.Kind(sender) ~= nil or knownBot[sender]) then return end
	-- "I'll keep your tank alive" is a healer talking: the healer words win.
	local role = (lower:find("heal") or lower:find("keep your tank alive")) and "heal"
		or (lower:find("tank") and "tank")
	-- No role word: the tree it names says it ("Restoration", "Protection").
	if not role and token then
		for _, tree in ipairs(WCR_SPECS[token]) do
			if message:find(tree[1], 1, true) then role = tree[3] break end
		end
	end
	role = role or "dps"
	roleByName[sender] = role
	knownBot[sender] = true
	for i = #toasts, 1, -1 do
		if toasts[i].name == sender then table.remove(toasts, i) end
	end
	table.insert(toasts, { name = sender, level = level, class = class, role = role, expires = GetTime() + K.OFFER_SECONDS,
		guild = guildTabard.Marked(message) })
	if IsInGuild() then GuildRoster() end
	lfgc.OnOffer(class)
	-- Too many offers: drop the oldest of the role with the most offers (damage first), so a tank and a healer stay.
	while #toasts > K.MAX_TOASTS do
		local count = { tank = 0, heal = 0, dps = 0 }
		for _, offer in ipairs(toasts) do count[offer.role] = (count[offer.role] or 0) + 1 end
		local drop = "dps"
		if count.heal > count[drop] then drop = "heal" end
		if count.tank > count[drop] then drop = "tank" end
		for i, offer in ipairs(toasts) do
			if offer.role == drop then table.remove(toasts, i) break end
		end
	end
	-- Shown for the offer, without changing the player's /sbl hide choice.
	if not bar:IsShown() then
		bar:Show()
		state.barForOffer = true
	end
	RefreshToasts()
end

local function OnGroupChat(message, sender)
	if OnSpecReply(message, sender) then return end
	if IsStatsAnswer(message, sender) then
		SquidBotsLite_NoteStats(sender, message)
		RefreshAlts()
		return
	end
	if AwaitsStrategies(sender, message) then
		OnStrategies(message, sender)
		return
	end
	if message:find("Low on mana", 1, true) then
		badges[sender] = { text = L.LOW_MANA, r = 1, g = 0.75, b = 0.2, untilTime = GetTime() + 30 }
		return
	end
	local mob = message:match("^Pulling (.+)%.$")
	if mob then
		roleByName[sender] = "tank"
		badges[sender] = { text = L.PULLING .. " " .. mob, r = 0.4, g = 0.8, b = 1, untilTime = GetTime() + 6 }
		return
	end
	local dead = message:match("^Resurrecting (.+)%.$")
	if dead then
		badges[sender] = { text = L.REZ .. " " .. dead, r = 0.5, g = 1, b = 0.5, untilTime = GetTime() + 8 }
	end
end

-- ---------------------------------------------------------------------------
-- Events and slash command
-- ---------------------------------------------------------------------------
-- At login the server says "CoA Bots v1.9.1 (mod-playerbots) ..." (Playerbots.cpp). The addon carries the
-- same number since 1.8: a server ahead of it means a newer addon is out. Said once; an addon-only update
-- (a server still on the older number) cannot be seen this way.
local function VersionParts(text)
	local parts = {}
	for n in (text or ""):gmatch("%d+") do table.insert(parts, tonumber(n)) end
	return parts
end

-- 3.4: the addon follows the server's major.minor (3.4); a server patch (3.4.1) needs no new addon, so only the
-- first two numbers are compared.
local function IsOlder(mine, theirs)
	local a, b = VersionParts(mine), VersionParts(theirs)
	for i = 1, 2 do
		local x, y = a[i] or 0, b[i] or 0
		if x ~= y then return x < y end
	end
	return false
end

local versionWatch = CreateFrame("Frame")
versionWatch:RegisterEvent("CHAT_MSG_SYSTEM")
versionWatch:SetScript("OnEvent", function(self, _, message)
	local plain = (message or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	local server = plain:match("^CoA Bots v(%d[%d%.]*)")
	if not server then return end
	self:UnregisterEvent("CHAT_MSG_SYSTEM")
	server = server:gsub("%.$", "")
	local mine = GetAddOnMetadata("SquidBotsLite", "Version") or "0"
	if L and IsOlder(mine:match("^[%d%.]+") or mine, server) then
		Print(string.format(L.OUTDATED, mine, server))
	end
end)

-- The tank sends every player of its group "DC" addon messages (STATUS, CHAT); nothing is sent to read them. STATUS fields:
-- 1 "STATUS", 2 enabled, 3 boss entry, 4 next boss, 5 stall reason, 6 skipped, 7 state, 8 detail (English),
-- 9 pull setting (0 Leeroy, 1 Advanced, 2 Dynamic), 10 Dynamic's choice for the current pack,
-- 11 Fast mode (1 on, 0 off; field 9 says 0 meanwhile). No field 11: a clear before 3.7, without Fast.
function dc.OnAddon(message)
	local parts, start = {}, 1
	while true do
		local tab = message:find("\t", start, true)
		table.insert(parts, message:sub(start, (tab or 0) - 1))
		if not tab then break end
		start = tab + 1
	end
	-- The answers to dc.Cmd (one's own "CMD" may come back too: nothing to read in it).
	if parts[1] == "HELLO" or parts[1] == "DISABLED" then
		dc.module, dc.waitUntil, dc.helloUntil, dc.noHello = parts[1] == "HELLO" and "on" or "off", nil, nil, nil
		dc.answeredAt = GetTime()
		-- After a /reload in the middle of a clear, HELLO does not say how it stands: asked for (the answer is a STATUS).
		if dc.module == "on" and dc.InDungeon() and GetNumPartyMembers() + GetNumRaidMembers() > 0 then dc.Cmd("status\tsilent") end
		dc.RefreshPanel()
		return
	elseif parts[1] == "ERROR" then
		-- Only the answer to a click: the probe's is for nobody, and the DungeonClear addon prints its own.
		if dc.orderAt and GetTime() - dc.orderAt < 5 and parts[2] and not IsAddOnLoaded("DungeonClear") then
			dc.orderAt, dc.resumeUntil = nil, nil
			DEFAULT_CHAT_FRAME:AddMessage("|cff66ccff[" .. L.DC_LINE .. "]|r " .. parts[2])
		end
		return
	end
	-- "CHAT": the tank's lines for the player (why the clear stopped or paused, a door, a stall, "pulling X"),
	-- sent only on the addon channel, so without this they would never show.
	if parts[1] == "CHAT" then
		-- A line on the addon channel while the state is unknown asks for it. ("Paused while you were offline" is a system
		-- line, not one of these: the state then comes with HELLO's or the panel's question.)
		if not dc.state and not dc.stateAt then
			dc.stateAt = GetTime()
			dc.Cmd("status\tsilent")
		end
		local text = message:match("^CHAT\t(.*)$")
		-- 3.4: the stand-alone DungeonClear addon prints the same line as "[DC] ...": with it loaded, it speaks alone.
		if IsAddOnLoaded("DungeonClear") then return end
		-- "Not enabled for Heroic dungeons on this realm.": the bot's master also gets it from the bot, before or after;
		-- the others only here. Same words within 3 s: said once (whatever their language).
		if text and text ~= "" and not (dc.heard == text and GetTime() - dc.heardAt < 3) then
			dc.said, dc.saidAt = text, GetTime()
			DEFAULT_CHAT_FRAME:AddMessage("|cff66ccff[" .. L.DC_LINE .. "]|r " .. text)
		end
		return
	end
	-- 2.9.5: "MTEV <id> ready|running|done|left <name>": a boss event for the player who leads as main tank.
	if parts[1] == "MTEV" then
		if SquidBotsLite_MainTankEvent then SquidBotsLite_MainTankEvent(parts[2], parts[3], parts[4]) end
		return
	end
	-- The boss list: BOSS_START, one "BOSS" per boss or scripted event, BOSS_END (sent on ".dc bosses", and again
	-- by the tank whenever a boss changes). BOSS fields: 2 entry, 3 order, 4 name, 5 alive|dead|skipped|missing.
	if parts[1] == "BOSS_START" then
		dc.pending = {}
		return
	elseif parts[1] == "BOSS" then
		dc.pending = dc.pending or {}
		table.insert(dc.pending, { entry = parts[2], order = tonumber(parts[3] or "") or 99, name = parts[4] or "?",
			status = parts[5] or "", event = (parts[4] or ""):find("^Event: ") ~= nil })
		return
	elseif parts[1] == "BOSS_END" then
		dc.bosses = dc.pending or {}
		dc.pending = nil
		table.sort(dc.bosses, function(a, b) return a.order < b.order end)
		dc.RefreshPanel()
		if SquidBotsLite_MainTankRefresh then SquidBotsLite_MainTankRefresh() end
		return
	end
	if parts[1] ~= "STATUS" then return end
	if dc.module ~= "on" then dc.module, dc.waitUntil, dc.helloUntil = "on", nil, nil end
	dc.pull = tonumber(parts[9] or "")
	dc.fast = nil
	if parts[11] == "1" or parts[11] == "0" then dc.fast = parts[11] == "1" end
	local wasRunning, wasPaused = dc.enabled, dc.state == "paused"
	dc.enabled, dc.state, dc.detail, dc.stall = parts[2] == "1", parts[7] or "", parts[8] or "", parts[5] or ""
	if (dc.state == "paused") ~= wasPaused then dc.flipAt = GetTime() end
	if dc.state ~= "paused" then dc.resumeUntil = nil end
	-- A clear that starts (whoever started it) turns Main tank off: the two never run together.
	if dc.enabled and not wasRunning and SquidBotsLite_MainTankOffForDc then SquidBotsLite_MainTankOffForDc() end
	dc.nextBoss = parts[4] ~= "None" and parts[4] or nil
	Highlight()
	if not dc.line then
		dc.line = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		dc.line:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 2, -2)
		dc.line:SetJustifyH("LEFT")
	end
	local runState, detail, stall = parts[7] or "", parts[8] or "", parts[5] or ""
	local text
	if parts[2] ~= "1" then
		text = L.DC_STOPPED
		dc.hideAt = GetTime() + dc.LINE_KEEP
	else
		text = detail ~= "" and detail or runState
		if runState == "paused" then text = L.DC_PAUSED .. (detail ~= "" and (" - " .. detail) or "") end
		if stall ~= "" then text = text .. " |cffff5555(" .. stall .. ")|r" end
		dc.hideAt = nil
	end
	dc.line:SetText("|cff66ccff" .. L.DC_LINE .. ":|r " .. text)
	dc.line:Show()
	dc.RefreshPanel()
	if SquidBotsLite_MainTankRefresh then SquidBotsLite_MainTankRefresh() end
	-- The click on Pause that waited for this answer (dc.Pause).
	local waited = dc.pauseAt
	dc.pauseAt = nil
	if waited and GetTime() - waited < 2 and dc.enabled and dc.state ~= "paused" then dc.Pause() end
end

-- ---------------------------------------------------------------------------
-- Dungeon clear panel: the run's state, its buttons, the bosses with Go
-- ---------------------------------------------------------------------------
dc.ROWS, dc.ROW_H, dc.ROWS_TOP = 16, 20, 208
dc.STATUS_COLORS = { alive = { 1, 0.82, 0 }, dead = { 0.45, 0.45, 0.45 }, skipped = { 0.6, 0.6, 1 }, missing = { 1, 0.5, 0.3 } }
dc.STATUS_KEYS = { alive = "DC_ALIVE", dead = "DC_DEAD", skipped = "DC_SKIPPED", missing = "DC_MISSING" }

function dc.Button(parent, width, label, onClick, tip)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetWidth(width)
	button:SetHeight(20)
	button.label = label
	button:SetScript("OnClick", onClick)
	if tip then
		button:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(L[label] or "", 1, 0.82, 0)
			GameTooltip:AddLine(L[tip], 1, 1, 1, true)
			GameTooltip:Show()
		end)
		button:SetScript("OnLeave", function() GameTooltip:Hide() end)
	end
	return button
end

-- A thin line between the parts of the panel, and a small gold heading.
function dc.Rule(f, y)
	local rule = f:CreateTexture(nil, "ARTWORK")
	rule:SetTexture("Interface\\Buttons\\WHITE8X8")
	rule:SetVertexColor(1, 0.82, 0, 0.18)
	rule:SetHeight(1)
	rule:SetPoint("TOPLEFT", 16, y)
	rule:SetPoint("TOPRIGHT", -16, y)
end

function dc.Heading(f, y)
	local heading = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	heading:SetPoint("TOPLEFT", 18, y)
	return heading
end

function dc.BuildPanel()
	local f = CreateFrame("Frame", "SquidBotsLiteDungeonClear", UIParent)
	-- 3.1.8: 20 px more for the boss list's scroll bar.
	f:SetWidth(360)
	f:SetPoint("CENTER", 260, 40)
	f:SetBackdrop(PANEL_BACKDROP)
	f:SetBackdropColor(0.04, 0.04, 0.05, 0.96)
	f:SetFrameStrata("DIALOG")
	f:SetMovable(true)
	f:EnableMouse(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	table.insert(UISpecialFrames, "SquidBotsLiteDungeonClear")
	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOP", 0, -14)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)
	-- The run: a coloured dot and its state, the pull mode on the right, what the tank does, the next boss.
	f.dot = f:CreateTexture(nil, "OVERLAY")
	f.dot:SetTexture("Interface\\Buttons\\WHITE8X8")
	f.dot:SetWidth(8)
	f.dot:SetHeight(8)
	f.dot:SetPoint("TOPLEFT", 20, -42)
	f.state = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	f.state:SetPoint("TOPLEFT", 34, -39)
	f.detail = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.detail:SetPoint("TOPLEFT", 20, -58)
	f.detail:SetWidth(300)
	f.detail:SetHeight(26)
	f.detail:SetJustifyH("LEFT")
	f.detail:SetJustifyV("TOP")
	f.next = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.next:SetPoint("TOPLEFT", 20, -86)
	f.next:SetWidth(300)
	f.next:SetJustifyH("LEFT")
	dc.Rule(f, -102)
	f.buttons = {}
	local function Row(y, defs)
		local x = 16
		for _, def in ipairs(defs) do
			local button = dc.Button(f, def[1], def[2], def[3], def[4])
			button:SetPoint("TOPLEFT", x, y)
			x = x + def[1] + 4
			table.insert(f.buttons, button)
			if def[5] then f[def[5]] = button end
		end
	end
	Row(-110, { { 74, "DC_ON", function() dc.Start() end, "TIP_DC_ON", "on" }, { 74, "DC_OFF", function() dc.Send("off") end, "TIP_DC_OFF", "off" },
		{ 74, "DC_PAUSE_B", function() dc.Pause() end, "TIP_DC_PAUSE", "pause" },
		{ 74, "DC_SKIP_B", function() dc.Send("skip") end, "TIP_DC_SKIP" } })
	f.pullTitle = dc.Heading(f, -138)
	-- ".dc pull off|on|dynamic|fast": off = Leeroy, on = Advanced; Fast only where the clear has it. The lit one follows the tank's STATUS.
	Row(-152, { { 100, "DC_P_DYN", function() dc.Send("pull dynamic") end, "TIP_DC_P_DYN", "pullDyn" },
		{ 98, "DC_P_LEEROY", function() dc.Send("pull off") end, "TIP_DC_P_LEEROY", "pullLeeroy" },
		{ 98, "DC_P_ADV", function() dc.Send("pull on") end, "TIP_DC_P_ADV", "pullAdv" },
		{ 74, "DC_P_FAST", function() dc.Send("pull fast") end, "TIP_DC_P_FAST", "pullFast" } })
	dc.Rule(f, -180)
	f.bossTitle = dc.Heading(f, -188)
	local refresh = dc.Button(f, 80, "DC_REFRESH", function() dc.AskBosses() end, "TIP_DC_REFRESH")
	refresh:SetHeight(18)
	refresh:SetPoint("TOPRIGHT", -16, -185)
	table.insert(f.buttons, refresh)
	f.empty = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	f.empty:SetPoint("TOPLEFT", 20, -dc.ROWS_TOP - 6)
	f.empty:SetWidth(300)
	f.empty:SetJustifyH("LEFT")
	f.rows = {}
	for i = 1, dc.ROWS do
		local row = CreateFrame("Frame", nil, f)
		row:SetWidth(308)
		row:SetHeight(dc.ROW_H)
		row:SetPoint("TOPLEFT", 16, -dc.ROWS_TOP - (i - 1) * dc.ROW_H)
		-- Every other row a little lighter; the next boss in gold.
		row.bg = row:CreateTexture(nil, "BACKGROUND")
		row.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
		row.bg:SetAllPoints()
		row.mark = row:CreateTexture(nil, "OVERLAY")
		row.mark:SetWidth(12)
		row.mark:SetHeight(12)
		row.mark:SetPoint("LEFT", 4, 0)
		row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.name:SetPoint("LEFT", 20, 0)
		row.name:SetWidth(166)
		row.name:SetJustifyH("LEFT")
		row.status = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.status:SetPoint("LEFT", 190, 0)
		row.status:SetWidth(66)
		row.status:SetJustifyH("LEFT")
		-- ".dc go <entry>": the tank heads for that boss (and starts the clear if it was off).
		row.go = dc.Button(row, 44, "DC_GO", function(self)
			local entry = self:GetParent().entry
			if entry then dc.Send("go " .. entry) end
		end, "TIP_DC_GO")
		row.go:SetHeight(16)
		row.go:SetPoint("RIGHT", -2, 0)
		f.rows[i] = row
	end
	-- 3.1.8: a long list (Blackrock Depths, Dire Maul: bosses and scripted events, past dc.ROWS) scrolls; its last
	-- bosses were cut off. Under the rows so that their Go buttons still take the clicks; the rows pass the wheel on.
	f.scroll = CreateFrame("ScrollFrame", "SquidBotsLiteDCScroll", f, "FauxScrollFrameTemplate")
	f.scroll:SetPoint("TOPLEFT", 16, -dc.ROWS_TOP)
	f.scroll:SetWidth(308)
	f.scroll:SetHeight(dc.ROWS * dc.ROW_H)
	f.scroll:SetScript("OnVerticalScroll", function(self, offset)
		FauxScrollFrame_OnVerticalScroll(self, offset, dc.ROW_H, dc.RefreshPanel)
	end)
	f.scroll:SetFrameLevel(f:GetFrameLevel())
	for _, row in ipairs(f.rows) do
		row:EnableMouseWheel(true)
		row:SetScript("OnMouseWheel", function(_, delta)
			local bar = _G.SquidBotsLiteDCScrollScrollBar
			if bar and bar:IsShown() then bar:SetValue(bar:GetValue() - delta * dc.ROW_H) end
		end)
	end
	f.manual = dc.Button(f, 200, "DC_MANUAL", function() dc.DungeonMode() end, "TIP_DC_MANUAL")
	f.manual:SetHeight(18)
	f.manual:SetPoint("BOTTOMLEFT", 16, 14)
	-- 2.9.4: the raid tank bar (MainTank.lua).
	-- The panel gives way to the bar (MainTank.lua); its Leave Tank brings the panel back.
	f.mt = dc.Button(f, 100, "DC_MT", function() dc.MainTank() end, "TIP_DC_MT")
	f.mt:SetHeight(18)
	f.mt:SetPoint("BOTTOMRIGHT", -16, 14)
	-- 2.9.4: the panel opens by itself once per dungeon or raid (dc.AutoCheck); this box turns that off.
	f.auto = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	f.auto:SetWidth(20)
	f.auto:SetHeight(20)
	f.auto:SetPoint("BOTTOMLEFT", 14, 36)
	f.auto.text = f.auto:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.auto.text:SetPoint("LEFT", f.auto, "RIGHT", 2, 0)
	f.auto:SetScript("OnClick", function(self) SquidBotsLiteDB.dcAutoOpen = self:GetChecked() and true or false end)
	f.auto:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(L.DC_AUTO, 1, 0.82, 0)
		GameTooltip:AddLine(L.TIP_DC_AUTO, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	f.auto:SetScript("OnLeave", function() GameTooltip:Hide() end)
	ui.FlattenAll(f)
	f:Hide()
	SquidBotsLite_KeepOnControlLoss(f)
	dc.panel = f
end

function dc.DungeonMode()
	if SendOrder("co -wait for attack,+avoid aoe", "follow") then SetOrder("dungeon") end
end

-- 2.9.4: Main tank on while a clear runs: the clear stops (the Off button's command), the bots go to the
-- Dungeon mode (you lead). Called by MainTank.lua on the click and on the server's "main on".
function SquidBotsLite_DcStopForTank()
	if not dc.enabled or (dc.stopAt and GetTime() - dc.stopAt < 3) then return end
	dc.stopAt = GetTime()
	dc.Send("off")
	dc.DungeonMode()
	Print(L.DC_OFF_FOR_MT)
end

-- 2.9.4: fear, stun or charm (PLAYER_CONTROL_LOST) make UIParent close every window of UISpecialFrames. The
-- windows of a fight (Dungeon clear panel, Main Tank bar) keep Escape but come back at once. UIParent closes
-- them in the same frame as the event (GetTime() does not change within a frame), before or after us.
dc.keep = CreateFrame("Frame")
dc.keep.frames, dc.keep.back = {}, {}
function SquidBotsLite_KeepOnControlLoss(frame)
	table.insert(dc.keep.frames, frame)
	frame:HookScript("OnHide", function(self)
		self.hiddenAt = GetTime()
		if dc.keep.lostAt == self.hiddenAt then dc.keep.back[self] = true end
	end)
end
dc.keep:RegisterEvent("PLAYER_CONTROL_LOST")
dc.keep:SetScript("OnEvent", function(self)
	local now = GetTime()
	self.lostAt = now
	for _, frame in ipairs(self.frames) do
		if frame.hiddenAt == now and not frame:IsShown() then self.back[frame] = true end
	end
end)
dc.keep:SetScript("OnUpdate", function(self)
	for frame in pairs(self.back) do
		self.back[frame] = nil
		frame:Show()
	end
end)

-- Leave Tank on the Main Tank bar: back to the panel (on a realm with the module).
function SquidBotsLite_ShowDcPanel()
	if dc.module == "on" or dc.module == "off" then dc.ShowPanel() end
end

-- 2.9.4: the Main Tank buttons (the bar's and the panel's): the panel gives way to the Main Tank bar, Main tank
-- on (a running clear stops: MainTank.lua); again while the bar is open, Leave Tank.
function dc.MainTank()
	if not SquidBotsLite_OpenMainTank then return end
	if SquidBotsLite_MainTankShown() then
		SquidBotsLite_LeaveMainTank()
		return
	end
	if GetNumRaidMembers() == 0 and GetNumPartyMembers() == 0 then
		Print(L.TIP_MAINTANK_SOLO)
		return
	end
	if dc.panel then dc.panel:Hide() end
	SquidBotsLite_OpenMainTank()
end

function dc.TogglePanel()
	if dc.panel and dc.panel:IsShown() then dc.panel:Hide() else dc.ShowPanel() end
end

function dc.AskBosses()
	-- "silent": the list comes as addon messages only, without one chat line per boss.
	dc.Send("bosses silent")
end

function dc.ShowPanel()
	if not dc.panel then dc.BuildPanel() end
	dc.panel:Show()
	if dc.module ~= "off" then
		dc.Send("status silent")
		dc.AskBosses()
		dc.askedAt = GetTime()
	end
	dc.RefreshPanel()
end

-- 2.9.4: what the Main Tank bar shows of the clear: the next boss and the bosses killed, from the panel's own data
-- (the tank's STATUS and boss list). nil outside a dungeon or a raid, or when the realm has no answer.
function SquidBotsLite_DcInfo()
	local inside, kind = IsInInstance()
	if not inside or (kind ~= "party" and kind ~= "raid") or dc.module == "off" or dc.module == "absent" then return nil end
	local dead, total = 0, 0
	for _, boss in ipairs(dc.bosses or {}) do
		if not boss.event then
			total = total + 1
			if boss.status == "dead" then dead = dead + 1 end
		end
	end
	if not dc.nextBoss and total == 0 then return nil end
	return dc.nextBoss, dead, total
end

-- The bar opening by itself (its key): the same questions as the panel, unless it just asked them.
function SquidBotsLite_DcAsk()
	local inside, kind = IsInInstance()
	if not inside or (kind ~= "party" and kind ~= "raid") or dc.module == "off" or dc.module == "absent" then return end
	if dc.askedAt and GetTime() - dc.askedAt < 10 then return end
	dc.askedAt = GetTime()
	dc.Send("status silent")
	dc.AskBosses()
end

-- 2.9.4: the panel opens by itself once per dungeon or raid, to remind that it is there. Not in a fight (it
-- waits for the end), a battleground or an arena; not again after a reload, nor after a run back from the
-- graveyard (left dead or as a ghost, back within 10 minutes). Left alive, the instance is forgotten: going in
-- again opens it. Kept at most 2 hours. Not while the Main Tank bar is open (the bar shows the next boss).
-- Without the module on the realm, never.
dc.auto = CreateFrame("Frame")
function dc.AutoCheck()
	dc.autoAt = nil
	if not SquidBotsLiteDB or not SquidBotsLiteCharDB then return end
	local inside, kind = IsInInstance()
	local seen = SquidBotsLiteCharDB.dcAuto
	if not inside or (kind ~= "party" and kind ~= "raid") then
		if seen and not seen.left then
			-- Left alive (the door, a hearthstone, a port): next time is a new visit.
			if UnitIsDeadOrGhost("player") then seen.left = time() else SquidBotsLiteCharDB.dcAuto = nil end
		end
		dc.autoWait = nil
		return
	end
	local name, _, difficulty = GetInstanceInfo()
	local key = (name or "?") .. ":" .. (difficulty or 0)
	if seen and seen.key == key and time() - (seen.at or 0) < 7200 and (not seen.left or time() - seen.left < 600) then
		seen.left = nil
		return
	end
	if SquidBotsLiteDB.dcAutoOpen == false or dc.module == "absent" then return end
	if SquidBotsLite_MainTankShown and SquidBotsLite_MainTankShown() then return end
	if UnitAffectingCombat("player") then
		dc.autoWait = true
		return
	end
	dc.autoWait = nil
	SquidBotsLiteCharDB.dcAuto = { key = key, at = time() }
	if not (dc.panel and dc.panel:IsShown()) then dc.ShowPanel() end
end
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "PLAYER_REGEN_ENABLED" }) do
	dc.auto:RegisterEvent(event)
end
dc.auto:SetScript("OnEvent", function(_, event)
	if event ~= "PLAYER_REGEN_ENABLED" then
		dc.autoAt = GetTime() + 3
		if dc.InDungeon() then dc.Reprobe() end
	elseif dc.autoWait then
		dc.autoAt = GetTime() + 1
	end
end)
dc.auto:SetScript("OnUpdate", function()
	if dc.autoAt and GetTime() >= dc.autoAt then dc.AutoCheck() end
end)

function dc.RefreshPanel()
	local f = dc.panel
	if not f or not f:IsShown() then return end
	f.title:SetText(L.DC_LINE)
	f.manual:SetText(L.DC_MANUAL)
	f.mt:SetText(L.DC_MT)
	f.auto.text:SetText(L.DC_AUTO)
	f.auto:SetChecked(SquidBotsLiteDB.dcAutoOpen ~= false)
	f.pullTitle:SetText(L.DC_PULL_T)
	f.bossTitle:SetText(L.DC_BOSSES_T)
	local off = dc.module == "off"
	for _, button in ipairs(f.buttons) do
		if button.label then button:SetText(L[button.label]) end
		if off then button:Disable() else button:Enable() end
	end
	-- Three pull modes over the width, or four with Fast.
	local x = 16
	for i, key in ipairs({ "pullDyn", "pullLeeroy", "pullAdv", "pullFast" }) do
		local width = dc.fast ~= nil and 74 or i == 1 and 100 or 98
		f[key]:SetWidth(width)
		f[key]:ClearAllPoints()
		f[key]:SetPoint("TOPLEFT", x, -152)
		x = x + width + 4
	end
	if dc.fast ~= nil then f.pullFast:Show() else f.pullFast:Hide() end
	local bosses = off and {} or (dc.bosses or {})
	local shown = math.min(#bosses, dc.ROWS)
	-- The panel fits the list: no empty space under a short dungeon.
	f:SetHeight(dc.ROWS_TOP + math.max(shown, 1) * dc.ROW_H + 66)
	if off then
		f.dot:SetVertexColor(1, 0.3, 0.3)
		f.state:SetText("|cffff5555" .. L.DC_DISABLED .. "|r")
		f.detail:SetText("")
		f.next:SetText("")
		f.empty:SetText("")
		for _, row in ipairs(f.rows) do row:Hide() end
		FauxScrollFrame_Update(f.scroll, 0, dc.ROWS, dc.ROW_H)
		return
	end
	local r, g, b, state
	if not dc.enabled then
		r, g, b, state = 0.6, 0.6, 0.6, L.DC_STOPPED
	elseif dc.state == "paused" then
		r, g, b, state = 1, 0.82, 0, L.DC_PAUSED
	elseif dc.stall and dc.stall ~= "" then
		r, g, b, state = 1, 0.35, 0.35, L.DC_STALLED
	else
		r, g, b, state = 0.35, 1, 0.35, L.DC_RUNNING
	end
	f.dot:SetVertexColor(r, g, b)
	f.state:SetText(state)
	f.state:SetTextColor(r, g, b)
	local detail = dc.detail or ""
	if dc.stall and dc.stall ~= "" then detail = detail .. " |cffff5555" .. dc.stall .. "|r" end
	f.detail:SetText(detail)
	f.next:SetText(string.format(L.DC_NEXT, dc.nextBoss or L.DC_NONE))
	f.pause.label = dc.state == "paused" and "DC_RESUME" or "DC_PAUSE_B"
	f.pause:SetText(L[f.pause.label])
	if dc.enabled then f.on:Disable() else f.off:Disable() end
	if not dc.enabled then f.pause:Disable() end
	for key, value in pairs({ pullLeeroy = 0, pullAdv = 1, pullDyn = 2 }) do
		if dc.pull == value and not dc.fast then f[key]:LockHighlight() else f[key]:UnlockHighlight() end
	end
	if dc.fast then f.pullFast:LockHighlight() else f.pullFast:UnlockHighlight() end
	f.empty:SetText(#bosses == 0 and L.DC_NO_LIST or "")
	local dead, total = 0, 0
	for _, boss in ipairs(bosses) do
		if not boss.event then
			total = total + 1
			if boss.status == "dead" then dead = dead + 1 end
		end
	end
	f.bossTitle:SetText(total > 0 and string.format("%s  |cffaaaaaa%d / %d|r", L.DC_BOSSES_T, dead, total) or L.DC_BOSSES_T)
	-- 3.1.8: a new next boss out of sight is scrolled into view (once: the user's own scrolling is left alone).
	if dc.nextBoss ~= f.scrolledTo then
		f.scrolledTo = dc.nextBoss
		for k, boss in ipairs(bosses) do
			if not boss.event and boss.name == dc.nextBoss then
				local top = FauxScrollFrame_GetOffset(f.scroll)
				if k <= top or k > top + dc.ROWS then
					local want = math.max(0, math.min(k - 2, #bosses - dc.ROWS))
					FauxScrollFrame_SetOffset(f.scroll, want)
					local bar = _G.SquidBotsLiteDCScrollScrollBar
					if bar then bar:SetValue(want * dc.ROW_H) end
				end
				break
			end
		end
	end
	FauxScrollFrame_Update(f.scroll, #bosses, dc.ROWS, dc.ROW_H)
	local offset = FauxScrollFrame_GetOffset(f.scroll)
	for i, row in ipairs(f.rows) do
		local boss = bosses[i + offset]
		if boss then
			local isNext = dc.enabled and boss.name == dc.nextBoss
			row.entry = not boss.event and boss.entry or nil
			row.name:SetText(boss.name)
			local color = dc.STATUS_COLORS[boss.status] or { 1, 1, 1 }
			row.name:SetTextColor(color[1], color[2], color[3])
			row.status:SetText(dc.STATUS_KEYS[boss.status] and L[dc.STATUS_KEYS[boss.status]] or boss.status)
			row.status:SetTextColor(color[1], color[2], color[3])
			if isNext then
				row.bg:SetVertexColor(1, 0.82, 0, 0.16)
			else
				row.bg:SetVertexColor(1, 1, 1, (i + offset) % 2 == 0 and 0.04 or 0)
			end
			-- A skull on a dead boss, an arrow on the one the tank heads for.
			if boss.status == "dead" then
				row.mark:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_8")
				row.mark:Show()
			elseif isNext then
				row.mark:SetTexture("Interface\\ChatFrame\\ChatFrameExpandArrow")
				row.mark:Show()
			else
				row.mark:Hide()
			end
			row.go:SetText(L.DC_GO)
			if row.entry and boss.status ~= "dead" then row.go:Show() else row.go:Hide() end
			row:Show()
		else
			row:Hide()
		end
	end
end

function dc.TickLine()
	if dc.line and dc.hideAt and GetTime() > dc.hideAt then
		dc.line:Hide()
		dc.hideAt = nil
	end
end

ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function(_, _, message)
	if dc.IsAnswer(message) and dc.JustAnswered() and not dc.JustOrdered() then return true end
	if dc.said and GetTime() - dc.saidAt < 3 and dc.BotLine(message) == dc.said then return true end
end)
for _, e in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM" }) do
	ChatFrame_AddMessageEventFilter(e, function(_, _, message, name)
		if message == ".dc status" and name == UnitName("player") and dc.JustAnswered() then return true end
	end)
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", function(self, event, arg1, arg2)
	if event == "ADDON_LOADED" and arg1 == "SquidBotsLite" then
		SquidBotsLiteDB = SquidBotsLiteDB or {}
		-- A new install only (the language is saved from the first load on): a player who had the addon before knows it.
		-- 0: still to be shown, kept until the first bubble, however short the first sessions are.
		if SquidBotsLiteDB.lang == nil and SquidBotsLiteDB.tips == nil then SquidBotsLiteDB.tips = 0 end
		tips.fresh = SquidBotsLiteDB.tips == 0
		if not SquidBotsLiteCharDB then
			-- First load on this character since 2.0: start from the account-wide place and state of 1.9.
			SquidBotsLiteCharDB = { point = SquidBotsLiteDB.point, hidden = SquidBotsLiteDB.hidden, scale = 1 }
		end
		SetLanguage(SquidBotsLiteDB.lang)
		state.Restore()
	elseif event == "PLAYER_LOGIN" then
		BuildBar()
		BuildOverlays()
		BuildToasts()
		BuildAlts()
		if SquidBotsLiteDB.altsChecked ~= 1 then refreshAt = GetTime() + 8 end
		BuildSpecs()
		RefreshTexts()
		for _, e in ipairs({ "CHAT_MSG_WHISPER", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID",
			"CHAT_MSG_RAID_LEADER", "CHAT_MSG_SYSTEM", "CHAT_MSG_ADDON", "PARTY_MEMBERS_CHANGED", "RAID_ROSTER_UPDATE" }) do
			self:RegisterEvent(e)
		end
		dc.probeAt = GetTime() + dc.PROBE_DELAY
		local elapsed = 0
		self:SetScript("OnUpdate", function(_, delta)
			elapsed = elapsed + delta
			if elapsed < 0.3 then return end
			elapsed = 0
			RefreshOverlays()
			compact.Refresh()
			RefreshToasts()
			RefreshRelease()
			ProbeRoles()
			who.Tick()
			state.Tick(GetTime())
			tips.Tick(GetTime())
			TickAlts()
			TickSpecs()
			dc.Tick()
			dc.TickLine()
		end)
	elseif event == "CHAT_MSG_ADDON" then
		-- The tank's lines: from the group (or the realm to the player) only, never from anyone else.
		if arg1 == "DC" and arg2 and SquidBotsLite_InGroup(arg4) then dc.OnAddon(arg2) end
	elseif event == "CHAT_MSG_WHISPER" then
		dc.OnWhisperBack(arg1, arg2)
		OnWhisper(arg1, arg2)
	elseif event == "PARTY_MEMBERS_CHANGED" or event == "RAID_ROSTER_UPDATE" then
		dc.Reprobe()
		-- A raid of more than 5 or not: the Main Tank button shows or hides.
		if bar then RefreshMainTankButton() end
		-- An alt logging in joins the group: its row is confirmed sooner than by the list.
		for _, alt in ipairs(roster) do
			if alt.pending then refreshAt = math.min(refreshAt or math.huge, GetTime() + 0.5) end
		end
	elseif event == "CHAT_MSG_SYSTEM" then
		dc.OnSystem(arg1)
		lfgc.OnSystem(arg1)
		if OnSystem(arg1) then return end
		-- "Example Bot joins as tank": a bot name can hold a space since CoA Bots 1.5 (CoaBotSurname).
		local name, role = arg1:match("^(.-) joins as (%a+)")
		if name and ROLE_COORDS[role] then
			roleByName[name] = role
			knownBot[name] = true
		end
	elseif arg1 and arg2 then
		OnGroupChat(arg1, arg2)
	end
end)

-- The bot sheet (Manager.lua) asks a bot its specialization the same way.
function SquidBotsLite_AskSpecs(name)
	return AskSpecs(name)
end

-- Called by Bindings.xml: a key does what a left click on that bar button does, bar shown or not.
function SquidBotsLite_Specs()
	ShowSpecs()
end

function SquidBotsLite_Order(key)
	local button = buttons[key]
	if button then button.onClick(button, "LeftButton") end
end

SLASH_SQUIDBOTSLITE1 = "/sbl"
SLASH_SQUIDBOTSLITE2 = "/squidlite"
SlashCmdList["SQUIDBOTSLITE"] = function(message)
	local command, rest = string.match(message or "", "^(%S*)%s*(.-)$")
	command = string.lower(command or "")
	if command == "lang" then
		SetLanguage(string.lower(rest))
		RefreshTexts()
		AltsTexts()
		RefreshAlts()
		SpecsTexts()
		if tips.step then tips.Show(tips.step) end
		-- The key binding names of the other bars, in the new language without a reload.
		if SquidBotsLite_MainTankBindingNames then SquidBotsLite_MainTankBindingNames() end
		if SquidBotsLite_KeySpells and SquidBotsLite_KeySpells.BindingNames then SquidBotsLite_KeySpells.BindingNames() end
		Print(L.LANG_SET)
	elseif command == "channel" then
		rest = strtrim(rest or "")
		SquidBotsLiteDB.channel = rest
		Print(string.format(L.CHANNEL_SET, rest ~= "" and rest or table.concat(CHANNELS, ", ")))
	elseif command == "missions" then
		if SquidBotsLite_ShowMissions then SquidBotsLite_ShowMissions() end
	elseif command == "alts" then
		ShowAlts()
	elseif command == "dashboard" or command == "dash" then
		if SquidBotsLite_ShowDashboard then SquidBotsLite_ShowDashboard() end
	elseif command == "quests" then
		if SquidBotsLite_ShowGroupQuests then SquidBotsLite_ShowGroupQuests() end
	elseif command == "dc" then
		dc.ShowPanel()
	elseif command == "raidframes" then
		SquidBotsLiteDB.raidFrames = string.lower(rest) ~= "off"
		Print(SquidBotsLiteDB.raidFrames and L.RAIDFRAMES_ON or L.RAIDFRAMES_OFF)
	elseif command == "icons" then
		SquidBotsLiteDB.frameIcons = string.lower(rest) ~= "off"
		Print(SquidBotsLiteDB.frameIcons and L.ICONS_ON or L.ICONS_OFF)
	elseif command == "world" then
		if SquidBotsLite_World then SquidBotsLite_World.Toggle() end
	elseif command == "sheettrade" and SquidBotsLite_SheetOnTrade then
		SquidBotsLite_SheetOnTrade(string.lower(rest) ~= "off")
	elseif command == "sheetdebug" and SquidBotsLite_SheetDebug then
		SquidBotsLite_SheetDebug()
	elseif command == "weights" and SquidBotsLite_Weights then
		SquidBotsLite_Weights.Open(rest)
	elseif command == "bot" and SquidBotsLite_OpenSheet then
		SquidBotsLite_OpenSheet(rest)
	elseif command == "spec" or command == "specs" then
		ShowSpecs()
	elseif command == "questask" and SquidBotsLite_QuestAsk then
		SquidBotsLite_QuestAsk(rest)
	elseif command == "mute" and SquidBotsLite_Alts and SquidBotsLite_Alts.SetMute then
		SquidBotsLite_Alts.SetMute(not SquidBotsLiteDB.mute)
	elseif command == "keys" and SquidBotsLite_ToggleKeySpells then
		SquidBotsLite_ToggleKeySpells()
	elseif command == "mt" and SquidBotsLite_MainTankDebug then
		SquidBotsLite_MainTankDebug()
	elseif command == "roles" then
		SquidBotsLiteDB.autoRoles = string.lower(rest) ~= "off"
		Print(SquidBotsLiteDB.autoRoles and L.ROLES_ON or L.ROLES_OFF)
	elseif command == "acks" then
		SquidBotsLiteDB.ackSummary = string.lower(rest) ~= "off"
		Print(SquidBotsLiteDB.ackSummary and L.ACKS_ON or L.ACKS_OFF)
	elseif command == "gm" then
		-- No entry in the menu: a player without the right would only see an error.
		SquidBotsLiteDB.gm = not SquidBotsLiteDB.gm
		Print(SquidBotsLiteDB.gm and L.GM_ON or L.GM_OFF)
	elseif command == "reset" then
		SquidBotsLiteCharDB.point = nil
		PlaceBar()
		SetBarShown(true)
	elseif command == "minimap" and SquidBotsLite_MinimapToggle then
		SquidBotsLite_MinimapToggle()
	elseif command == "tips" then
		SetBarShown(true)
		tips.Show(1)
	elseif command == "show" then
		SetBarShown(true)
	elseif command == "hide" then
		SetBarShown(false)
	elseif command == "scale" or command == "size" then
		local scale = tonumber((string.gsub(rest or "", ",", "."))) -- "1,2" as French players write it
		if rest == "" then
			Print(string.format(L.SCALE_SET, SquidBotsLiteCharDB.scale or 1))
		elseif scale and scale >= K.SCALE_MIN and scale <= K.SCALE_MAX then
			SetBarScale(scale)
		else
			Print(L.SCALE_BAD)
		end
	elseif command == "help" or command == "?" then
		Print(L.HELP)
	elseif command == "" then
		SetBarShown(not bar:IsShown())
	else
		-- A command mistyped: the help, not a bar shown or hidden without a word.
		Print(L.HELP)
	end
end
