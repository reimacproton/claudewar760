-- ============================================================================
-- YurOTS Configuration File - World War Edition
-- ============================================================================
-- This is the main configuration file for the YurOTS server.
-- Supports multiple worlds: 1/1 Antica, 2/2 Nova, 3/3 Secura, 4/4 Amera,
-- 5/5 Calmera, 6/6 Hiberna, 7/7 Harmonia
-- ============================================================================

-- ----------------------------------------------------------------------------
-- General Settings
-- ----------------------------------------------------------------------------

-- Data directory - where game data files are located
datadir = "data/"

-- Map file to load
map = "data/world/thais.otx"

-- Map format: OTBM (binary), SQL (database), XML (OTX format)
mapkind = "XML"

-- Player/account data source: SQL (database), XML (files)
sourcedata = "XML"

-- Server port to listen on
port = 7171

-- Server name shown to players
servername = "World War"

-- Server owner information
ownername = "Danger"
owneremail = ""

-- Server website and location
url = ""
location = "Germany"

-- Server IP address (0.0.0.0 for all interfaces)
ip = "0.0.0.0"

-- Login message shown when players enter their account
loginmsg = [[Welcome to World War Server!
Use 1/1 through 7/7 to select your world:
1/1 Antica | 2/2 Nova | 3/3 Secura
4/4 Amera | 5/5 Calmera | 6/6 Hiberna | 7/7 Harmonia
Check !frags for your kill count
Use !report to report issues]]

-- Message of the Day shown when joining worlds
motd = [[Welcome to the World War Server!
Worlds:
1/1 Antica | 2/2 Nova | 3/3 Secura
4/4 Amera | 5/5 Calmera | 6/6 Hiberna | 7/7 Harmonia]]
motdnum = 0

-- ----------------------------------------------------------------------------
-- Multi-World Configuration
-- ----------------------------------------------------------------------------
-- Each world can have different settings. Worlds are selected by
-- typing the world number in character selection (e.g., "1/1" for Antica)

worlds = {
    -- World 1/1: Antica - Classic PvP-Enforced
    [1] = {
        name = "Antica",
        worldtype = "pvp-enforced",
        maxplayers = 100,
        expmul = 1.0,
        expmulpvp = 1.5,
        capsystem = true,
        learnspells = false,
        freepremmy = false,
        queuepremmy = true,
    },

    -- World 2/2: Nova - Balanced PvP
    [2] = {
        name = "Nova",
        worldtype = "pvp",
        maxplayers = 100,
        expmul = 1.2,
        expmulpvp = 1.2,
        capsystem = true,
        learnspells = false,
        freepremmy = false,
        queuepremmy = true,
    },

    -- World 3/3: Secura - No-PvP Safe World
    [3] = {
        name = "Secura",
        worldtype = "no-pvp",
        maxplayers = 150,
        expmul = 1.5,
        expmulpvp = 1.0,
        capsystem = true,
        learnspells = true,
        freepremmy = true,
        queuepremmy = false,
    },

    -- World 4/4: Amera - High Rate PvP-Enforced
    [4] = {
        name = "Amera",
        worldtype = "pvp-enforced",
        maxplayers = 100,
        expmul = 2.0,
        expmulpvp = 2.0,
        capsystem = true,
        learnspells = false,
        freepremmy = false,
        queuepremmy = true,
    },

    -- World 5/5: Calmera - Medium Rate PvP
    [5] = {
        name = "Calmera",
        worldtype = "pvp",
        maxplayers = 100,
        expmul = 3.0,
        expmulpvp = 1.5,
        capsystem = true,
        learnspells = false,
        freepremmy = false,
        queuepremmy = true,
    },

    -- World 6/6: Hiberna - High Rate No-PvP
    [6] = {
        name = "Hiberna",
        worldtype = "no-pvp",
        maxplayers = 150,
        expmul = 5.0,
        expmulpvp = 1.0,
        capsystem = true,
        learnspells = true,
        freepremmy = true,
        queuepremmy = false,
    },

    -- World 7/7: Harmonia - Hardcore PvP-Enforced
    [7] = {
        name = "Harmonia",
        worldtype = "pvp-enforced",
        maxplayers = 50,
        expmul = 1.0,
        expmulpvp = 2.5,
        capsystem = true,
        learnspells = false,
        freepremmy = false,
        queuepremmy = true,
    },
}

-- Default world settings (used when world-specific not defined)
worldtype = "pvp-enforced"
maxplayers = 100

-- ----------------------------------------------------------------------------
-- Security Settings
-- ----------------------------------------------------------------------------

-- Use MD5 hashes for passwords (yes/no, recommended: no for new servers)
md5passwords = false

-- ----------------------------------------------------------------------------
-- Game Mechanics
-- ----------------------------------------------------------------------------

-- Exhaustion times (in milliseconds)
exhausted = 1900        -- Regular action exhaustion
exhaustedheal = 1000    -- Healing spell exhaustion
exhaustedadd = 0        -- Extra exhaustion when already exhausted

-- Combat settings
pzlocked = 10000        -- Time in combat (10 seconds)
allowclones = 0         -- Allow multiple logins of same character

-- Vocation definitions
vocations = {
    "Sorcerer",
    "Druid",
    "Paladin",
    "Knight"
}
promoted_vocations = {
    "Master Sorcerer",
    "Elder Druid",
    "Royal Paladin",
    "Elite Knight"
}

-- ----------------------------------------------------------------------------
-- Database Configuration (for SQL mode)
-- ----------------------------------------------------------------------------

-- Account/player database
sql_host = "localhost"
sql_user = "root"
sql_pass = ""
sql_db   = "otserv"

-- Map database (when using SQL maps)
sqlmap = "test_map"
map_host = "localhost"
map_user = "root"
map_pass = ""
map_db   = ""

-- ----------------------------------------------------------------------------
-- YurOTS Extended Settings
-- ----------------------------------------------------------------------------

-- World name (shown on character selection screen)
worldname = "World War"

-- Auto-save interval (0 = disabled, 5 = 5 minutes, 60 = 1 hour)
autosave = 5

-- Built-in account creator: "rook", "main", or "none"
accmaker = "none"

-- ----------------------------------------------------------------------------
-- Advanced Game Settings
-- ----------------------------------------------------------------------------

-- Enable capacity system
capsystem = true

-- Require spell learning before casting
learnspells = false

-- Grant premium to all players (for testing)
freepremmy = false

-- Premium players skip the login queue
queuepremmy = true

-- Death penalty: {vocation_exp, exp, mana_loss, skill_loss, eq_loss}
diepercent = {7, 7, 7, 7, 100}

-- Summon configuration
maxsummons = 2
summonsallvoc = false

-- Item wear/tier system
spearlosechance = 50  -- Chance to lose equipped weapon on shot (0-100)

-- Player management
kicktime = 15               -- AFK kick time (minutes)
maxdepotitems = 1000        -- Maximum depot items
maxhousetileitems = 10      -- Max items per house tile
maxdeathentries = 10        -- Death list entries to save

-- ----------------------------------------------------------------------------
-- Spell/Rod/Wand Configuration
-- ----------------------------------------------------------------------------

-- Rod mana consumption: {snakebite, moonlight, volcanic, quagmire, tempest}
rodmana = {2, 3, 5, 8, 13}

-- Wand mana consumption: {vortex, dragonbreath, plague, cosmic, inferno}
wandmana = {2, 3, 5, 8, 13}

-- Rod shooting range: {snakebite, moonlight, volcanic, quagmire, tempest}
rodrange = {4, 3, 2, 1, 3}

-- Wand shooting range: {vortex, dragonbreath, plague, cosmic, inferno}
wandrange = {4, 3, 2, 1, 3}

-- Burst arrow damage formula: {min_mult, max_mult, min_base, max_base}
-- Damage = (1*lvl + 5*mlvl) * (min_base to max_base) * mult
burstarrowdmg = {1.0, 5.0, 0.34, 0.55}

-- ----------------------------------------------------------------------------
-- Experience & Skill Multipliers (Base - overridden by world config)
-- ----------------------------------------------------------------------------

-- Base experience multiplier
expmul = 1

-- PvP experience multiplier (pvp-enforced worlds)
expmulpvp = 1

-- Skill advancement multipliers (1 = normal Tibia rates)
-- {none, sorcerer, druid, paladin, knight}
weaponmul = {1, 1, 1, 1, 1}   -- Sword/axe/club skills
distmul = {1, 1, 1, 1, 1}     -- Distance fighting
shieldmul = {1, 1, 1, 1, 1}   -- Shielding skill
manamul = {1, 1, 1, 1, 1}     -- Magic level

-- ----------------------------------------------------------------------------
-- Level Advancement Gains per level
-- ----------------------------------------------------------------------------
-- {none, sorcerer, druid, paladin, knight}
capgain = {10, 10, 10, 20, 25}  -- Capacity gain
managain = {5, 30, 30, 15, 5}   -- Mana gain
hpgain = {5, 5, 5, 10, 15}      -- Hit points gain

-- Food regeneration rates (1 = normal Tibia)
healthtickmul = 50  -- HP ticks per minute from food
manatickmul = 90    -- Mana ticks per minute from food

-- ----------------------------------------------------------------------------
-- Skull System
-- ----------------------------------------------------------------------------

-- Unjustified kills required for red skull
redunjust = 3

-- Unjustified kills required for ban (0 = disabled)
banunjust = 6

-- White skull durations (in minutes)
hittime = 2    -- After attacking a player
whitetime = 15  -- After killing a player

-- Red skull duration (in minutes, 0 = permanent)
redtime = 1440  -- 24 hours

-- Frag (unjustified kill) expiration (in minutes, 0 = permanent)
fragtime = 10080  -- 7 days

-- ----------------------------------------------------------------------------
-- GM Access Levels
-- ----------------------------------------------------------------------------
-- Higher numbers = more permissions

accesshouse = 0    -- Open house doors
accessenter = 1    -- Login during closed server
accessprotect = 3  -- Ignore penalties
accesstalk = 3     -- Colored chat colors
accessremote = 3   -- Move items remotely
accesslook = 3     -- Debug look feature

-- Attack speed modifiers for vocations (seconds between attacks)
-- {none, sorcerer, druid, paladin, knight}
speed = {2.5, 1.2, 1.2, 1.2, 0.8}

-- ----------------------------------------------------------------------------
-- Anti-Cheat & Security
-- ----------------------------------------------------------------------------

-- Anti-bot protection
antibot = true
antibot_interval = 300  -- Check interval in seconds

-- Connection limits
max_connections_per_ip = 5

-- ----------------------------------------------------------------------------
-- Logging & Debug
-- ----------------------------------------------------------------------------

-- Log level: 0=none, 1=error, 2=warn, 3=info, 4=debug
loglevel = 3

-- Log SQL queries (when SQL enabled)
logsql = false

-- ----------------------------------------------------------------------------
-- House System
-- ----------------------------------------------------------------------------

-- House rent period (in days, 0 = disabled)
house_rent_period = 30

-- House price per sqm
house_price_per_sqm = 1000

-- ----------------------------------------------------------------------------
-- Guild System
-- ----------------------------------------------------------------------------

-- Minimum level to create guild
guild_create_level = 50

-- Guild creation cost
guild_create_cost = 100000

-- ----------------------------------------------------------------------------
-- Market/Shop System (if enabled)
-- ----------------------------------------------------------------------------

-- Market enabled
market_enabled = true

-- Market transaction fee (%)
market_fee = 5

-- ----------------------------------------------------------------------------
-- Event System
-- ----------------------------------------------------------------------------

-- Events enabled
events_enabled = true

-- Event check interval (minutes)
event_interval = 60