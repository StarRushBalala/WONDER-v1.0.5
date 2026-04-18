local jokerInfo = {
    key = "stylish_joker",
    pos = {x = 9, y = 1},
    rarity = 1,
    atlas = "PLH",
    cost = 5,
    unlock = true,
    blueprint_compat = false,
    config = { 
        extra = {
            money = 1
        }
    },
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true, ["shitposts"] = true },
    loc_vars = function(self, info_queue, card)
        return {  
            vars = {
                (G.jokers and G.jokers.cards and #G.jokers.cards or 0),
                card.ability.extra.money,
                (G.jokers and G.jokers.cards and #G.jokers.cards or 0) * card.ability.extra.money
            }
        }
    end,

    calculate = function(self, card, context)
    end,

    calc_dollar_bonus = function(self,card)
        return (G.jokers and G.jokers.cards and #G.jokers.cards or 0) * card.ability.extra.money
    end,
}

return jokerInfo