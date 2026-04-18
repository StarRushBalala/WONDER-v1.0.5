local jokerInfo = {
    key = "bogdonoff",
    pos = {x = 1, y = 13},
    soul_pos = {x = 1, y = 14},
    rarity = 4,
    atlas = "jokers",
    cost = 20,
    unlock = true,
    blueprint_compat = false,
    config = { 
        extra = {
            payout = 0,
            payout_mod = 2,
        }
    },
    pools = { ["dydb_additions"] = true},
    loc_vars = function(self, info_queue, card)
        return {  
            vars = {
                card.ability.extra.payout,
                card.ability.extra.payout_mod,
            }
        }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card and SMODS.has_enhancement(context.other_card, 'm_gold') then
            card.ability.extra.payout = card.ability.extra.payout + card.ability.extra.payout_mod
            return {
                message = 'Upgrade !', colour = G.C.MONEY
            }
        end
    end,

    calc_dollar_bonus = function(self,card)
        if card.ability.extra.payout > 0 then return card.ability.extra.payout end
    end,
}

return jokerInfo