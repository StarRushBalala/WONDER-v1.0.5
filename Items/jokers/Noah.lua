local noah_quotes = {
	"'Lets put a P#nis in that'",
    "'P#nis it'",
}

local jokerInfo = {
    key = "noah",
    pos = {x = 4, y = 7},
    soul_pos = { x = 5, y = 7, extra = { x = 6, y = 7 } },
    config = { extra = { newcards = 1 }, immutable = {cardmax = 10} },
    rarity = "dydb_epic",
    cost = 12,
    blueprint_compat = true,
    atlas = "PLH",
    immutable = true,
    pools = {["dydb_additions"] = true, ["dydb_packs"] = true, ["buddies"] = true},
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(card.ability.extra.newcards, card.ability.immutable.cardmax),
                card.ability.immutable.cardmax,
                noah_quotes[math.random(#noah_quotes)]
            },
        }
    end,
    calculate = function(self, card, context)
        if (context.end_of_round and G.GAME.blind.boss and context.main_eval) then
            for i = 1, math.min(card.ability.extra.newcards, card.ability.immutable.cardmax) do
                local cards = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_chernobyl', 'dydb_noah')
                cards.no_forced_edition = true
                cards:set_edition({negative = true})
                cards.no_forced_edition = nil
                cards:add_to_deck()
                cards:juice_up(0.3, 0.5)
                G.jokers:emplace(cards)
            end
        end
    end

}

return jokerInfo