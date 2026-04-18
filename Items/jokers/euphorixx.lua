local euphorixx_quotes = {
	"bro didnt say SHIT",
}

local jokerInfo = {
    key = "euphorixx",
    pos = {x = 0, y = 5},
    soul_pos = { x = 3, y = 0 },
    config = {extra = {echips = 1.5}},
    pools = { ['dydb_additions'] =  true, ["buddies"] = true},
    tags = { buddies = true},
    rarity = 'dydb_epic',
    cost = 12,
    blueprint_compat = true,
    immutable = true,
    atlas = "IDK",

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.echips,
                euphorixx_quotes[math.random(#euphorixx_quotes)],
            }
        }
    end,

    calculate = function(self, card, context)

    end
}

return jokerInfo

