local description = {
	"I do nothing",
    "Nothing at all",
    "Nothing to see here",
    "Im not even kiding theres literally nothing in the code",
    "GET AWAY FROM ME",
    "Random description goes wildddddddd",
    "Seriously, get out.",
    "HOW ABOUT YOU GIVE ME SOME IDEAS FOR THIS JOKER YOU LAZY SH#TS"
}

local jokerInfo = {
    key = "megafraud",
    pos = {x = 0, y = 5},
    soul_pos = { x = 4, y = 0 },
    atlas = "IDK",
    rarity = 'dydb_transcendant',
    cost = 1000,
    unlocked = true,
    blueprint_compat = true,
    immutable = true,
    pools = { ["dydb_additions"] = true},
	config = { extra = {}},

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
        return {
            vars = {
                card.ability.extra.num_copies,
                description[math.random(#description)],
            }
        }
    end,

    calculate = function(self, card, context)
		
	end
}

return jokerInfo