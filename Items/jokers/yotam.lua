local yotam_quotes = {
	"'they should make couches out of small squares so you can make a couch tileset'",
    "'Im putting whatever I want in people'",
}

local jokerInfo = {
    key = "yotam",
    pos = { x = 3, y = 9 },
    soul_pos = { x = 5, y = 9, extra = { x = 4, y = 9 } },
    config = {extra = {newcards = 1, xchips = 1.5}, immutable = {cardmax = 10}},
    pools = { ['dydb_additions'] =  true, ["buddies"] = true},
    tags = { buddies = true},
    rarity = 'dydb_epic',
    cost = 12,
    blueprint_compat = true,
    atlas = "PLH",

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(card.ability.extra.newcards, card.ability.immutable.cardmax),
                card.ability.immutable.cardmax,
                yotam_quotes[math.random(#yotam_quotes)],
                card.ability.extra.xchips,
            }
        }
    end,

    calculate = function(self, card, context)
        if (context.end_of_round and G.GAME.blind.boss and context.main_eval) then
            for i = 1, math.min(card.ability.extra.newcards, card.ability.immutable.cardmax) do
                local cards = create_card("Joker", G.jokers, true, nil, nil, nil, nil, 'dydb_yotam')
                cards.no_forced_edition = true
                cards:set_edition({negative = true})
                cards.no_forced_edition = nil
                cards.ability.eternal = false
                cards.ability.perishable = true
                cards.ability.perish_tally = 6
                cards.sell_cost = 0
                cards:add_to_deck()
                cards:juice_up(0.3, 0.5)
                G.jokers:emplace(cards)
            end
        end

        --[[if context.other_joker then
            if context.other_joker.config.center.rarity == 4 and self ~= context.other_joker then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    echips = card.ability.extra.xchips
                }
            end
        end]]

    end
}

return jokerInfo

