local jokerInfo = {
    key = "mn_essence", --This is mostly just taken straight from oil lamp's code
    pos = { x = 7, y = 5 },
    soul_pos = { x = 4, y = 0 },
    config = { extra = { increase = 1.2, odds = 4, multiplicator = 0.2}, immutable = {sold_cards = 0} },
    rarity = "dydb_transcendant",
    cost = 5000,
    blueprint_compat = false,
    immutable = true,
    atlas = "IDK",
    pools = {["dydb_additions"] = true},
    loc_vars = function(self, info_queue, card)
        card.ability.blueprint_compat_ui = card.ability.blueprint_compat_ui or ""
        card.ability.blueprint_compat_check = nil
        return {
            vars = {
                card.ability.extra.increase,
                card.ability.extra.odds,
                (G.GAME.probabilities.normal or 1),
                card.ability.extra.multiplicator,
                card.ability.immutable.sold_cards,
            },
        }
    end,
    calculate = function(self, card, context)
        if context.discard and pseudorandom('dydb_mn_essence') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
            local check = false
            for i = 1, #G.jokers.cards do
                if not (G.jokers.cards[i] == card) then
                    if not Card.no(G.jokers.cards[i], "immutable", true) then
                        check = true
                        Cryptid.with_deck_effects(G.jokers.cards[i], function(cards)
                            Cryptid.manipulate(G.jokers.cards[i], { value = card.ability.extra.increase })
                        end)
                    end
                end
            end
            if check then
                card_eval_status_text(card, "extra", nil, nil, nil, { message = localize("k_upgrade_ex"), colour = G.C.EDITION })
            end
        end

        if context.selling_card and pseudorandom('dydb_mn_essence') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
            card.ability.immutable.sold_cards = card.ability.immutable.sold_cards + 1
            card.ability.extra.increase = card.ability.extra.increase + card.ability.immutable.sold_cards * card.ability.extra.multiplicator
            card_eval_status_text(card, "extra", nil, nil, nil, { message = localize("k_upgrade_ex"), colour = G.C.GREEN })
        end

    end,
}

return jokerInfo