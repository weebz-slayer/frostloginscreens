-- Author: weebz-slayer
-- Data structures for the game's races and classes

--EN
local Races_Informations = {
[1] = {
      Name = "Human",
	  Description = "Humans are a young race and therefore highly versatile. They excel in the arts of combat, craftsmanship and magic with surprising effectiveness. Their courage and optimism have led them to raise some of the most splendid kingdoms in the world. In this turbulent age, after generations of conflict, humans seek to reclaim the glory that once distinguished them and to forge a new and brilliant future.",
	  Spell_1 = {name = "Every Man for Himself", icon = "spell_shadow_charm", description = "Removes all movement impairing effects and all effects which cause loss of control of your character."},
	  Spell_2 = {name = "Sword Specialization", icon = "ability_meleedamage", description = "Increases expertise with Swords and Two-Handed Swords by 3."},
	  Spell_3 = {name = "Mace Specialization", icon = "inv_hammer_05", description = "Increases expertise with Maces and Two-Handed Maces by 3."},
	  Spell_4 = {name = "The Human Spirit", icon = "inv_enchant_shardbrilliantsmall", description = "Spirit increased by 3%."},
	  Spell_5 = {name = "Perception", icon = "spell_nature_sleep", description = "Increases your stealth detection."},
	  Spell_6 = {name = "Diplomacy", icon = "inv_misc_note_02", description = "Reputation gains increased by 10%."},
	 },	 
[2] = {
      Name = "Dwarf",
	  Description = "In the past, dwarves cared only about the riches drawn from the bowels of the earth. That is how they found traces of a divine race that, it seems, gave them life... and an enchanted birthright. Driven to learn more by this discovery, the dwarves devoted themselves to the search for lost artifacts and arcane knowledge. Today, dwarven archaeologists can be found all over the world.",
	  Spell_1 = {name = "Mace Specialization", icon = "inv_hammer_05", description = "Increases expertise with Maces and Two-Handed Maces by 5."},
	  Spell_2 = {name = "Stoneform", icon = "spell_shadow_unholystrength", description = "Removes all poison, disease and bleed effects and increases your armor by 10% for 0.1 sec."},
	  Spell_3 = {name = "Gun Specialization", icon = "inv_musket_03", description = "Critical strike chance with Guns increased by 1%."},
	  Spell_4 = {name = "Frost Resistance", icon = "spell_frost_wizardmark", description = "Reduces the chance to be hit by Frost spells by 2%."},
	  Spell_5 = {name = "Find Treasure", icon = "racial_dwarf_findtreasure", description = "Allows the dwarf to sense nearby treasure, showing it on the minimap. Lasts until cancelled."},
	 },	 
[3] = {
      Name = "Night Elf",
	  Description = "Ten thousand years ago, the night elves founded a vast empire, but the reckless use of primal magic led to their ruin. Dismayed, they withdrew to the forests, where they isolated themselves until the return of their ancient enemy: the Burning Legion. They then had no choice but to abandon their seclusion and fight for their place in the new world.",
	  Spell_1 = {name = "Shadowmeld", icon = "ability_ambush", description = "Activate to slip into the shadows, reducing the chance for enemies to detect you. Lasts until cancelled or until you move. When cancelled, all threat is restored against enemies still in combat."},
	  Spell_2 = {name = "Elusiveness", icon = "ability_racial_ultravision", description = "Reduces the chance you will be detected while Stealthed or in Shadowmeld."},
	  Spell_3 = {name = "Nature Resistance", icon = "spell_nature_spiritarmor", description = "Reduces the chance to be hit by Nature spells by 2%."},
	  Spell_4 = {name = "Quickness", icon = "ability_racial_shadowmeld", description = "Reduces the chance to be hit by melee and ranged attacks by 2%."},
	  Spell_5 = {name = "Wisp Spirit", icon = "spell_nature_wispsplode", description = "Transforms you into a wisp upon death, increasing your movement speed by 75%."},  
	 },
[4] = {
      Name = "Gnome",
	  Description = "Despite their small stature, the gnomes of Khaz Modan used their prodigious intellect to secure a place in history. Without a doubt, their underground kingdom, Gnomeregan, was a marvel of steam-powered technology. But even so, they lost the city during a massive troggs invasion. Now, the creators of this wonder wander the lands of the dwarves, helping them as best they can.",
	  Spell_1 = {name = "Escape Artist", icon = "ability_rogue_trip", description = "Escape any immobilizing or movement slowing effect."},
	  Spell_2 = {name = "Arcane Resistance", icon = "spell_nature_wispsplode", description = "Reduces the chance to be hit by Arcane spells by 2%."},
	  Spell_3 = {name = "Expansive Mind", icon = "inv_enchant_essenceeternallarge", description = "Intellect increased by 5%."},
	  Spell_4 = {name = "Engineering Specialization", icon = "inv_misc_gear_01", description = "Engineering skill increased by 15."},  
	 },
[5] = {
      Name = "Draenei",
	  Description = "Far from their home, Argus, the honorable draenei fled the Burning Legion for eons before finding a remote planet to settle. They shared that world with the shamanistic orcs and named it Draenor. In time, the Legion corrupted the orcs, who went to war and nearly exterminated the peaceful draenei. A fortunate few escaped and reached Azeroth, where they now seek allies in their battle against the Burning Legion.",
	  Spell_1 = {name = "Gift of the Naaru", icon = "spell_holy_holyprotection", description = "Heals the target for 15 sec. The amount healed increases with your attack power."},
	  Spell_2 = {name = "Gemcutting", icon = "spell_misc_conjuremanajewel", description = "Jewelcrafting skill increased by 5."},
	  Spell_3 = {name = "Heroic Presence", icon = "inv_helmet_21", description = "Increases hit chance of all attacks and spells by 1% for you and all party members within 30 yards."},
	  Spell_4 = {name = "Shadow Resistance", icon = "spell_shadow_detectinvisibility", description = "Reduces the chance to be hit by Shadow spells by 2%."},
	 },
[6] = {
      Name = "Orc",
	  Description = "The orcish race originates from the planet Draenor. This peaceful, shamanistic people was enslaved by the Burning Legion and forced to take part in the war against the humans of Azeroth. Though many years had to pass, they finally escaped the corruption of the demons and regained their freedom. Today, they fight for their honor in a world that hates and despises them.",
	  Spell_1 = {name = "Blood Fury", icon = "racial_orc_berserkerstrength", description = "Increases attack power by 6%. Lasts 15 sec."},
	  Spell_2 = {name = "Command", icon = "ability_warrior_warcry", description = "Damage dealt by pets increased by 5%."},
	  Spell_3 = {name = "Hardiness", icon = "inv_helmet_23", description = "Stun duration reduced by an additional 15%."},
	  Spell_4 = {name = "Axe Specialization", icon = "inv_axe_02", description = "Increases expertise with Fist Weapons, Axes and Two-Handed Axes by 5."},
	 },
[7] = {
      Name = "Undead",
      Description = "Beyond the reach of the Lich King, the Forsaken seek a way to overthrow him. The banshee Sylvanas leads their thirst for vengeance against the Scourge. Humans are now an enemy as well, relentless in their attempt to purge the world of the undead. The Forsaken care little even for their allies; to them, the Horde is nothing more than a tool to advance their dark plans.",
	  Spell_1 = {name = "Cannibalize", icon = "ability_racial_cannibalize", description = "When activated, regenerates 7% of total health every 2 sec for 10 sec. Only works on Humanoid or Undead corpses within 5 yards."},
	  Spell_2 = {name = "Will of the Forsaken", icon = "spell_shadow_raisedead", description = "Removes any Charm, Fear and Sleep effect. This effect shares a 45 sec cooldown with other similar effects."},
	  Spell_3 = {name = "Shadow Resistance", icon = "spell_shadow_detectinvisibility", description = "Reduces the chance to be hit by Shadow spells by 2%."},
	  Spell_4 = {name = "Underwater Breathing", icon = "spell_shadow_demonbreath", description = "Underwater breathing duration increased by 233%."}, 
	 },
[8] = {
      Name = "Tauren",
	  Description = "The tauren strive continually to preserve the balance of Nature and to respect the wishes of the goddess they venerate, the Earth Mother. Not long ago they were attacked by deadly centaurs and would have been wiped out had it not been for a fortuitous encounter with the orcs, who helped them defeat the intruders. To honor this blood debt, the tauren joined the Horde, strengthening the friendship between the two races.",
	  Spell_1 = {name = "War Stomp", icon = "ability_warstomp", description = "Stuns up to 5 enemies within 8 yards for 2 sec."},
	  Spell_2 = {name = "Endurance", icon = "spell_nature_unyeildingstamina", description = "Base health increased by 5%."},
	  Spell_3 = {name = "Nature Resistance", icon = "spell_nature_spiritarmor", description = "Reduces the chance to be hit by Nature spells by 2%."},
	  Spell_4 = {name = "Cultivation", icon = "inv_misc_flower_01", description = "Herbalism skill increased by 15."},
	 },
[9] = {
      Name = "Troll",
	  Description = "The fierce trolls of the Darkspear tribe lived in the jungles of Stranglethorn Vale until warring factions drove them out. In time, the trolls befriended the orcs of the Horde, and Thrall, the young orc Warchief, convinced them to travel with him to Kalimdor. Despite their inherent dark heritage, the Darkspear trolls hold a privileged place in the Horde.",
	  Spell_1 = {name = "Berserking", icon = "racial_troll_berserk", description = "Increases your attack and casting speed by 20% for 10 sec."},
	  Spell_2 = {name = "Regeneration", icon = "spell_nature_regenerate", description = "Health regeneration rate increased by 10%. 10% of total regeneration continues during combat."},
	  Spell_3 = {name = "Beast Slaying", icon = "inv_misc_pelt_bear_ruin_02", description = "Damage dealt against Beasts increased by 5%."},
	  Spell_4 = {name = "Throwing Specialization", icon = "inv_throwingaxe_03", description = "Critical strike chance with thrown weapons increased by 1%."}, 
	  Spell_5 = {name = "Bow Specialization", icon = "inv_weapon_bow_12", description = "Critical strike chance with Bows increased by 1%."},
	  Spell_6 = {name = "Da Voodoo Shuffle", icon = "inv_misc_idol_02", description = "Reduces the duration of all movement impairing effects by 15%. Trolls always escape, mon!"},
	 },
[10] = {
      Name = "Blood Elf",
	  Description = "Long ago, the exiled noble elves founded Quel'Thalas and created there a magical font, the Sunwell. Although its power strengthened them, they developed a strong addiction to it.\n\nYears later, the Scourge of the undead destroyed the Sunwell and nearly the entire population of noble elves. Now known as the blood elves, these scattered refugees try to rebuild Quel'Thalas while seeking a new magical source to soothe their painful addiction.",
	  Spell_1 = {name = "Arcane Torrent", icon = "spell_shadow_teleport", description = "Silences all enemies within 8 yards for 2 sec and restores 6% of your mana. Also interrupts spellcasting of non-player targets for 3 sec."},
	  Spell_2 = {name = "Arcane Affinity", icon = "inv_enchant_shardglimmeringlarge", description = "Enchanting skill increased by 10."},
	  Spell_3 = {name = "Magic Resistance", icon = "spell_shadow_antimagicshell", description = "Reduces the chance to be hit by spells by 2%."},
	 },
}

local Class_Informations = {
[1] = {
      Name = "Warrior",
      Description = "Warriors are masters of melee combat, able to wield a wide variety of weapons and armor. Their strength and resilience make them formidable tanks, able to protect their allies while dealing devastating damage to their enemies.",
      Roles = "Melee Damage, Tank.",
	 },
[2] = {
      Name = "Paladin",
      Description = "Paladins are holy warriors who combine melee combat with divine magic. Dedicated to justice and the protection of the innocent, they can heal allies, shield them with blessings and smite the wicked with holy power.",
      Roles = "Melee Damage, Tank, Healer.",
	 },
[3] = {
      Name = "Hunter",
      Description = "Hunters are masters of ranged combat and wilderness survival. Accompanied by their faithful animal companions, they can track enemies, set traps and attack from a distance with bows and firearms.",
      Roles = "Ranged Damage.",
	 },
[4] = {
      Name = "Rogue",
      Description = "Rogues are masters of stealth and deception, able to move undetected and strike from the shadows. Their agility and dexterity let them deal lethal critical damage while evading enemy attacks with nimble movements.",
      Roles = "Melee Damage.",
	 },
[5] = {
      Name = "Priest",
      Description = "Priests are masters of divine magic, dedicated to healing and protecting their allies. Although they can also channel dark powers, their true strength lies in their ability to restore life and provide spiritual protection.",
      Roles = "Ranged Damage, Healer.",
	 },
[6] = {
      Name = "Death Knight",
      Description = "Death knights are undead warriors who have mastered the necromantic arts. Once servants of the Lich King, they now fight of their own free will, combining martial skill with dark magic and power over death.",
      Roles = "Melee Damage, Tank.",
	  },
[7] = {
      Name = "Shaman",
      Description = "Shamans are intermediaries between the spirit world and the physical world, able to channel the elements and commune with the spirits. They can heal their allies, call forth powerful totems and unleash the fury of the elements upon their enemies.",
      Roles = "Melee Damage, Ranged Damage, Healer.",
	  },
[8] = {
      Name = "Mage",
      Description = "Mages are masters of the arcane arts, able to channel powerful elemental spells. Though physically frail, their mastery of magic makes them a devastating force on the battlefield, able to control ice, fire and arcane forces.",
      Roles = "Ranged Damage.",
	  },
[9] = {
      Name = "Warlock",
      Description = "Warlocks have made pacts with demonic forces to gain power. Masters of dark and vile magic, they can summon demons, drain the life of their enemies and channel corrupting energies to devastate the battlefield.",
      Roles = "Ranged Damage.",
	  },
[10] = {
      Name = "Druid",
      Description = "Druids are guardians of nature, able to transform into different animal forms. Their versatility lets them fill multiple roles: they can heal like priests, tank like warriors or deal damage like mages, all while keeping their connection to the natural world.",
      Roles = "Melee Damage, Ranged Damage, Tank, Healer.",
      },
};

local RaceTooltipPositions = {
    Alliance = {
        [1] = { -- Human
            high = {point = "TOPLEFT", relPoint = "TOPRIGHT", x = 20, y = 20},
            low = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -80},
            veryLow = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -180},
            default = {point = "LEFT", relPoint = "RIGHT", x = 20, y = 0}
        },
        [2] = { -- Dwarf
            high = {point = "TOPLEFT", relPoint = "TOPRIGHT", x = 20, y = 40},
            low = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -60},
            veryLow = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -140},
            default = {point = "LEFT", relPoint = "RIGHT", x = 20, y = 20}
        },
        [3] = { -- Night elf
            high = {point = "TOPLEFT", relPoint = "TOPRIGHT", x = 20, y = 20},
            low = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -80},
            veryLow = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -180},
            default = {point = "LEFT", relPoint = "RIGHT", x = 20, y = 0}
        },
        [4] = { -- Gnome
            high = {point = "TOPLEFT", relPoint = "TOPRIGHT", x = 20, y = 40},
            low = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -60},
            veryLow = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -140},
            default = {point = "LEFT", relPoint = "RIGHT", x = 20, y = 20}
        },
        [5] = { -- Draenei
            high = {point = "TOPLEFT", relPoint = "TOPRIGHT", x = 20, y = 20},
            low = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -80},
            veryLow = {point = "BOTTOMLEFT", relPoint = "TOPRIGHT", x = 20, y = -180},
            default = {point = "LEFT", relPoint = "RIGHT", x = 20, y = 0}
        }
    },
    Horde = {
        [6] = { -- Orc
            high = {point = "TOPRIGHT", relPoint = "TOPLEFT", x = -20, y = 20},
            veryLow = {point = "BOTTOMRIGHT", relPoint = "TOPLEFT", x = -20, y = -120},
            default = {point = "RIGHT", relPoint = "LEFT", x = -20, y = 0}
        },
        [7] = { -- Undead
            high = {point = "TOPRIGHT", relPoint = "TOPLEFT", x = -20, y = 40},
            veryLow = {point = "BOTTOMRIGHT", relPoint = "TOPLEFT", x = -20, y = -80},
            default = {point = "RIGHT", relPoint = "LEFT", x = -20, y = 20}
        },
        [8] = { -- Tauren
            high = {point = "TOPRIGHT", relPoint = "TOPLEFT", x = -20, y = 20},
            veryLow = {point = "BOTTOMRIGHT", relPoint = "TOPLEFT", x = -20, y = -120},
            default = {point = "RIGHT", relPoint = "LEFT", x = -20, y = 0}
        },
        [9] = { -- Troll
            high = {point = "TOPRIGHT", relPoint = "TOPLEFT", x = -20, y = 40},
            veryLow = {point = "BOTTOMRIGHT", relPoint = "TOPLEFT", x = -20, y = -80},
            default = {point = "RIGHT", relPoint = "LEFT", x = -20, y = 20}
        },
        [10] = { -- Blood elf
            high = {point = "TOPRIGHT", relPoint = "TOPLEFT", x = -20, y = 20},
            veryLow = {point = "BOTTOMRIGHT", relPoint = "TOPLEFT", x = -20, y = -120},
            default = {point = "RIGHT", relPoint = "LEFT", x = -20, y = 0}
        }
    }
}

function GetRaceTooltipPosition(raceID, button)
    local screenHeight = GetScreenHeight()
    local buttonTop = button:GetTop()
    local buttonBottom = button:GetBottom()

    local faction = raceID <= 5 and "Alliance" or "Horde"
    local positions = RaceTooltipPositions[faction][raceID]
    
    if not positions then
        return {point = "CENTER", relPoint = "CENTER", x = 0, y = 0}
    end

    if buttonTop > screenHeight * 0.66 then
        return positions.high
    elseif buttonBottom < screenHeight * 0.44 and positions.low then
        return positions.low
    elseif buttonBottom < screenHeight * 0.33 and positions.veryLow then
        return positions.veryLow
    else
        return positions.default
    end
end

local RACE_DATA = {
    [1]  = { glueString = "HUMAN",     faction = "Alliance" },
    [2]  = { glueString = "DWARF",     faction = "Alliance" },
    [3]  = { glueString = "NIGHT_ELF", faction = "Alliance" },
    [4]  = { glueString = "GNOME",     faction = "Alliance" },
    [5]  = { glueString = "DRAENEI",   faction = "Alliance" },
    [6]  = { glueString = "ORC",       faction = "Horde" },
    [7]  = { glueString = "UNDEAD",    faction = "Horde" },
    [8]  = { glueString = "TAUREN",    faction = "Horde" },
    [9]  = { glueString = "TROLL",     faction = "Horde" },
    [10] = { glueString = "BLOOD_ELF", faction = "Horde" },
}

local ALLIANCE_RACES = {1, 2, 3, 4, 5}
local HORDE_RACES = {6, 7, 8, 9, 10}

local function GetRaceName(raceID)
    local raceData = RACE_DATA[raceID]
    if not raceData then
        return "Human"
    end

    return _G[raceData.glueString] or raceData.glueString
end

local function GetFactionForRaceID(raceID)
    local raceData = RACE_DATA[raceID]
    return raceData and raceData.faction or "Alliance"
end

local function GetRaceNamesByFaction(faction)
    local names = {}
    local raceList = (faction == "Alliance") and ALLIANCE_RACES or HORDE_RACES
    
    for _, raceID in ipairs(raceList) do
        table.insert(names, GetRaceName(raceID))
    end
    
    return names
end

local AllianceRaces = GetRaceNamesByFaction("Alliance")
local HordeRaces = GetRaceNamesByFaction("Horde")

local function GetCurrentRaceName()
    local raceID = GetSelectedRace()
    return GetRaceName(raceID)
end

local function GetRacesByFaction(allowedRaces)
    local allianceList = {}
    local hordeList = {}
    
    for _, race in ipairs(allowedRaces) do
        local isAlliance = false
        for _, allianceRace in ipairs(AllianceRaces) do
            if race == allianceRace then
                table.insert(allianceList, race)
                isAlliance = true
                break
            end
        end
        
        if not isAlliance then
            for _, hordeRace in ipairs(HordeRaces) do
                if race == hordeRace then
                    table.insert(hordeList, race)
                    break
                end
            end
        end
    end
    
    return allianceList, hordeList
end

local RACE_NAME_CACHE = {}

local function GetFactionForRaceName(raceName)
    if not raceName then return "Horde" end

    if RACE_NAME_CACHE[raceName] then
        return RACE_NAME_CACHE[raceName]
    end
    
    local currentLocale = GetLocale()
    local faction = nil

    for _, raceData in pairs(RACE_DATA) do
        local baseKey = raceData.glueString

        for _, genderKey in ipairs({"_MALE", "_FEMALE"}) do
            local fullKey = baseKey .. genderKey
            local localizedName = _G[fullKey]
            
            if localizedName and localizedName == raceName then
                faction = raceData.faction
                break
            end
        end
        
        if faction then
            break
        end
    end

    if not faction then
        faction = "Horde"
    end

    RACE_NAME_CACHE[raceName] = faction
    return faction
end

_G.RACE_1 = "Human"
_G.RACE_2 = "Dwarf"
_G.RACE_3 = "Night Elf"
_G.RACE_4 = "Gnome"
_G.RACE_5 = "Draenei"
_G.RACE_6 = "Orc"
_G.RACE_7 = "Undead"
_G.RACE_8 = "Tauren"
_G.RACE_9 = "Troll"
_G.RACE_10 = "Blood Elf"

_G.Races_Informations = Races_Informations
_G.Class_Informations = Class_Informations
_G.ClassRaces = ClassRaces or {}
_G.GetRaceTooltipPosition = GetRaceTooltipPosition

_G.GetRaceName = GetRaceName
_G.GetFactionForRaceID = GetFactionForRaceID
_G.GetRaceNamesByFaction = GetRaceNamesByFaction
_G.GetCurrentRaceName = GetCurrentRaceName
_G.GetRacesByFaction = GetRacesByFaction

_G.ALLIANCE_RACES = ALLIANCE_RACES
_G.HORDE_RACES = HORDE_RACES
_G.RACE_DATA = RACE_DATA
_G.AllianceRaces = AllianceRaces
_G.HordeRaces = HordeRaces

_G.GetFactionForRaceName = GetFactionForRaceName