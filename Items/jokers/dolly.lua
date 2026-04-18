local dolly_quotes = {
	"'Yeah I'll do it later'",
    "'Of course ! Let me get the sprites...",
    "*sleeping agressively as a horse*",
}

local jokerInfo = {
    key = "dolly",
    pos = {x = 3, y = 10},
    soul_pos = { x = 5, y = 10, extra = {x = 4, y = 10} },
    config = {

    },
    pools = { ['dydb_additions'] =  true, ["buddies"] = true},
    tags = { buddies = true},
    rarity = 'dydb_epic',
    cost = 12,
    blueprint_compat = true,
    atlas = "PLH",

    loc_vars = function(self, info_queue, card)
        return {
            vars ={
                dolly_quotes[math.random(#dolly_quotes)],
            }
        }
    end,

    calculate = function(self, card, context)

    end
}

return jokerInfo

