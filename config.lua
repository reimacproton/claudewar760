-- ============================================================================
-- YurOTS Configuration File
-- ============================================================================
-- This is the main configuration file for the YurOTS server.
-- Update these settings to match your server's requirements.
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

-- Login message shown when players enter their account
loginmsg = [[Welcome to World War Server.
Use 1/1 through 7/7 to select your world:
1/1 Antica, 2/2 Nova, 3/3 Secura, 4/4 Amera, 5/5 Calmera, 6/6 Hiberna, 7/7 Harmonia
Check !frags for your kill count
Use !report to report issues]]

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

-- Message of the Day shown when joining worlds
motd = [[Welcome to the World War Server!
Worlds:
1/1 Antica | 2/2 Nova | 3/3 Secura
4/4 Amera | 5/5 Calmera | 6/6 Hiberna | 7/7 Harmonia]]
motdnum = 0

-- ----------------------------------------------------------------------------
-- Security Settings
-- ----------------------------------------------------------------------------

-- Use MD5 hashes for passwords (yes/no, recommended: no for new servers)
md5passwords = false

-- World type: "pvp", "no-pvp", "pvp-enforced"
worldtype = "pvp-enforced"

-- Maximum concurrent players
maxplayers = 100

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
autosave = 0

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
maxsummons = 0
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
-- Experience & Skill Multipliers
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
redunjust = 1

-- Unjustified kills required for ban (0 = disabled)
banunjust = 999999999

-- White skull durations (in minutes)
hittime = 2    -- After attacking a player
whitetime = 5  -- After killing a player

-- Red skull duration (in minutes, 0 = permanent)
redtime = 0

-- Frag (unjustified kill) expiration (in minutes, 0 = permanent)
fragtime = 0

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
speed = {2.5, 1.2, 1.2, 1.2, 0.8}