local jokerInfo = {								-- yeah ofc i stole this code why do you ask // like i have some kind of knowledge lmao
    key = "primula",
    pos = {x = 4, y = 5},
    soul_pos = { x = 8, y = 8, extra = { x = 7, y = 8 } },
    atlas = "PLH",
    rarity = 'dydb_ascendant',
    cost = 200,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true},
	config = { extra = { copies = 5, immutable = {max_copies = 50 } } },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.copies,
                card.ability.extra.immutable.max_copies,
            }, 
        }
    end,
    calculate = function(self, card, context)
        if context.first_hand_drawn then
            local eval = function()
                return G.GAME.current_round.hands_played == 0
            end
            juice_card_until(card, eval, true)
        end
        if context.joker_main and #context.full_hand == 1 then --and G.GAME.current_round.hands_played == 0 then
            local _card = copy_card(context.full_hand[1], nil, nil, G.playing_card)	

            for _ = 1, to_number(math.min(card.ability.extra.immutable.max_copies, card.ability.extra.copies - 1)) do
                G.E_MANAGER:add_event(Event({
                    trigger = "before",
                    delay = 0.4,
                    func = function()
                        card:juice_up(0.3, 0.4)
                        G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                        local _card = copy_card(context.full_hand[1], nil, nil, G.playing_card)
                        _card:start_materialize()
                        _card:add_to_deck()
                        G.deck.config.card_limit = G.deck.config.card_limit + 1
                        table.insert(G.playing_cards, _card)
                        G.hand:emplace(_card)
                        playing_card_joker_effects({ _card })
                        return true
                    end,
                }))
            end
            G.hand:emplace(_card)
            return {
                message = localize("k_copied_ex"),
                colour = G.C.GREEN,
                card = self,
                playing_cards_created = { true },
            }
        end
    end,
}

return jokerInfo