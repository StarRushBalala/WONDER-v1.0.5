local starrush_quotes = {
	"'Little reminder : 95% of this server ARE FUCKING KIDS WHAT ARE YOU GUYS DOING'",
    "'I think you're crossing some ethical barrier by burning the gays'",
    "'I think we should bring back public execution just for this guy'",
}

local jokerInfo = {
    key = "starrush",
    pos = {x = 0, y = 8},
    soul_pos = { x = 1, y = 8, extra = { x = 2, y = 8 } },
    rarity = 'dydb_epic',
    atlas = "PLH",
    cost = 12,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["buddies"] = true },
    config = { extra = { eemult_mod = 0.1} },
    loc_vars = function(self, info_queue, card)
        return { 
            vars = { 
                card.ability.extra.eemult_mod, 
                card.ability.extra.eemult_mod * Dumb_yet_Dumber.member_count, 
                starrush_quotes[math.random(#starrush_quotes)]
            } 
        }
    end,
    calculate = function(self, card, context)
        if (context.joker_main and card.ability.extra.eemult_mod * Dumb_yet_Dumber.member_count > 1) then
			return {
				eemult = card.ability.extra.eemult_mod * Dumb_yet_Dumber.member_count,
				eemult_message = {
					message = "^^" .. number_format(card.ability.extra.eemult_mod * Dumb_yet_Dumber.member_count) .. " Mult",
					colour = G.C.EDITION,
					sound = "talisman_eemult"
				}
			}
        end

        if #SMODS.find_card('j_dydb_governor') > 0 then
            card:start_dissolve({ HEX("57ecab") }, nil, 0.1)
        end

    end,

}

return jokerInfo