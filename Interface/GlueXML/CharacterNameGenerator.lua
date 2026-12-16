-- GetRandomName() crashes the client so this replaces it
-- 3.3.5a name rules: letters only, 2-12 chars, no triple letters
-- edit the lists to change the style (A-Z only)
local MIN_LENGTH, MAX_LENGTH = 3, 12
local MIDDLE_CHANCE = 30 -- percent

-- keys are the upper-cased race file strings returned by GetNameForRace()
local NAME_PARTS = {
    HUMAN = {
        start  = {"Al", "Bren", "Ced", "Dar", "Ed", "Gar", "Hal", "Jor", "Leo", "Mar", "Rol", "Ser", "Tom", "Wil"},
        middle = {"a", "de", "ri", "an"},
        male   = {"ric", "den", "mund", "win", "ard", "ten", "ton", "ias"},
        female = {"wyn", "ria", "lyn", "anne", "ina", "ora", "ette", "elle"},
    },
    DWARF = {
        start  = {"Bal", "Brom", "Dag", "Dur", "Gim", "Grun", "Kaz", "Mur", "Thor", "Bram", "Hel", "Mag"},
        middle = {"a", "o", "ga", "ru"},
        male   = {"in", "ak", "ram", "dor", "grim", "li", "nar", "bek"},
        female = {"dis", "da", "ni", "hild", "runa", "wen", "ga", "lin"},
    },
    NIGHTELF = {
        start  = {"Ael", "Cen", "Fal", "Il", "Mal", "Shan", "Tyr", "Tha", "Vel", "Lyr", "Ner", "Syl"},
        middle = {"a", "an", "ar", "e"},
        male   = {"dir", "rion", "las", "thas", "dral", "furon", "wyn", "nor"},
        female = {"ande", "ria", "stra", "wyn", "lia", "this", "nara", "riel"},
    },
    GNOME = {
        start  = {"Biz", "Fizz", "Gim", "Nim", "Pip", "Tink", "Wiz", "Zap", "Cog", "Sprock", "Widg", "Mil"},
        middle = {"le", "i", "a", "o"},
        male   = {"bit", "wick", "nob", "bolt", "gear", "zix", "bin", "wiz"},
        female = {"bee", "zy", "pin", "la", "nix", "twix", "ia", "belle"},
    },
    DRAENEI = {
        start  = {"Aka", "Aza", "Ham", "Naa", "Vel", "Mur", "Ila", "Kha", "Ota", "Rom", "Yre", "Dor"},
        middle = {"a", "u", "ra", "me"},
        male   = {"muun", "daar", "rius", "ar", "dul", "naan", "gos", "eth"},
        female = {"anaar", "ara", "dia", "lee", "reth", "ula", "naa", "iri"},
    },
    ORC = {
        start  = {"Dra", "Gar", "Grom", "Kar", "Mok", "Nag", "Thra", "Urg", "Zug", "Rok", "Brox", "Gor"},
        middle = {"a", "o", "ga", "ru"},
        male   = {"gash", "rok", "mash", "nak", "thar", "grim", "zul", "dok"},
        female = {"ka", "sha", "gra", "ona", "zara", "mah", "ga", "ra"},
    },
    SCOURGE = {
        start  = {"Mor", "Vor", "Grav", "Nox", "Sev", "Mal", "Cor", "Ash", "Dread", "Wil", "Ede", "Luc"},
        middle = {"a", "e", "ri", "th"},
        male   = {"tis", "gan", "rick", "us", "mond", "vin", "ath", "ard"},
        female = {"tia", "wen", "ra", "lia", "vira", "ith", "ana", "elle"},
    },
    TAUREN = {
        start  = {"Ahan", "Bai", "Cair", "Ham", "Kor", "Maha", "Mul", "Tah", "Tur", "Una", "Hon", "Sun"},
        middle = {"a", "o", "ka", "wa"},
        male   = {"ne", "horn", "tok", "hoof", "mani", "run", "kan", "mu"},
        female = {"nee", "tala", "wi", "mist", "hee", "nala", "ya", "sha"},
    },
    TROLL = {
        start  = {"Zul", "Jin", "Ven", "Rak", "Sen", "Vol", "Zal", "Jam", "Taz", "Yen", "Mal", "Ras"},
        middle = {"a", "i", "ja", "ra"},
        male   = {"jin", "zan", "kali", "ji", "zul", "mar", "tik", "bo"},
        female = {"ja", "zi", "kala", "ra", "sha", "mba", "li", "ni"},
    },
    BLOODELF = {
        start  = {"Aeth", "Bel", "Dal", "Fael", "Kael", "Lor", "Sil", "Sal", "Tel", "Val", "Her", "Roth"},
        middle = {"a", "an", "o", "the"},
        male   = {"as", "dis", "mar", "thas", "ron", "lan", "ric", "dor"},
        female = {"dris", "ssa", "nae", "ria", "wyn", "lia", "na", "ielle"},
    },
}

local lastName

local function Pick(list)
    return list[math.random(#list)]
end

function CharacterCreate_GenerateName()
    local _, fileString = GetNameForRace()
    local parts = NAME_PARTS[string.upper(fileString or "")] or NAME_PARTS.HUMAN
    local endings = (GetSelectedSex() == SEX_FEMALE) and parts.female or parts.male

    for _ = 1, 20 do
        local name = Pick(parts.start)
        if math.random(100) <= MIDDLE_CHANCE then
            name = name .. Pick(parts.middle)
        end
        name = name .. Pick(endings)
        name = string.upper(string.sub(name, 1, 1)) .. string.lower(string.sub(name, 2))

        local length = string.len(name)
        local tripled = string.find(string.lower(name), "(%a)%1%1")
        if length >= MIN_LENGTH and length <= MAX_LENGTH and not tripled and name ~= lastName then
            lastName = name
            return name
        end
    end

    -- should never get here
    return Pick(parts.start) .. "a"
end
