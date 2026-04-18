local stolas_quotes = {
	"'throw myself out of the widow'",
    "'gay'",
    "'am I really a menace for his mental health'",
    "'why do you talk like a neuronless cat'",
    "'a monkey maker know when its time to get what he needs'",
}

local jokerInfo = {
    key = "stolas",
    pos = {x = 0, y = 5},
    soul_pos = { x = 3, y = 0 },
    config = {
        extra = {
            newcards = 1, 
            xchips = 2, 
            xmult = 1.2,
            odds = 2,
        }, 
        immutable = {
            cardmax = 10
        }
    },
    pools = { ['dydb_additions'] =  true, ["buddies"] = true},
    tags = { buddies = true},
    rarity = 'dydb_epic',
    cost = 12,
    blueprint_compat = true,
    atlas = "IDK",

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(card.ability.extra.newcards, card.ability.immutable.cardmax),
                card.ability.immutable.cardmax,
                card.ability.extra.xchips,
                stolas_quotes[math.random(#stolas_quotes)],
                card.ability.extra.xmult,
                card.ability.extra.odds,
                (G.GAME.probabilities.normal or 1),
            }
        }
    end,

    calculate = function(self, card, context)
        --[[if (context.end_of_round and G.GAME.blind and context.main_eval) then
            if pseudorandom('dydb_stolas') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
                for i = 1, math.min(card.ability.extra.newcards, card.ability.immutable.cardmax) do
                    local cards = create_card("dydb_additions", G.jokers, nil, nil, nil, nil, nil, 'dydb_stolas')
                    cards.no_forced_edition = true
                    cards:set_edition({negative = true})
                    cards.no_forced_edition = nil
                    cards.ability.perishable = true
                    cards.ability.perish_tally = 4
                    cards.sell_cost = 0
                    cards:add_to_deck()
                    cards:juice_up(0.3, 0.5)
                    G.jokers:emplace(cards)
                end
            else
                return {message = 'Nope !'}
            end
        end]]

		if context.other_joker and Dumb_yet_Dumber.is_shit(context.other_joker) and context.other_joker ~= card then
			G.E_MANAGER:add_event(Event({ func = function()
				card:juice_up(0.5, 0.5)
			return true end}))
			return {emult = card.ability.extra.xmult}
		end

        if context.joker_main and #SMODS.find_card('j_dydb_crimson') > 0 then
            return {xchips = card.ability.extra.xchips, message = 'YOO DAB ME UP', colour = G.C.CHIPS}
        end

    end
}

return jokerInfo

