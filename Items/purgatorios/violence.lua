local tarotInfo = {		--ENVY // détruit un j_ aléatoire, créé un joker épique
	key = 'violence',
	set = 'purgatorio',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 4 },
	atlas = 'PLH2',
	cost = 10,
	unlocked = true,
	loc_vars = function(self, info_queue, card)
		return {
			vars = {
			},
		}
	end,
	discovered = true,
    config = { extra = {
        destroy_count = 100,
        cards_amount = 100
    } },

	can_use = function(self, card)
		return true
	end,

	use = function(self, card, area, copier)

		local function createfulldeck(enhancement, edition, amount, emplacement)
			local cards = {}
			for k, v in pairs(G.P_CARDS) do
				local front = v
				for i = 1, (amount or 1) do
					G.E_MANAGER:add_event(Event({
						delay = 0.1,
						func = function()
							cards[i] = true
							G.playing_card = (G.playing_card and G.playing_card + 1) or 1
							local card = Card(G.play.T.x + G.play.T.w/2, G.play.T.y, G.CARD_W, G.CARD_H, v, enhancement or G.P_CENTERS.c_base, {playing_card = G.playing_card})
							if edition then
								card:set_edition(type(edition) == 'table' and edition or {[edition] = true}, true, true)
							end
							play_sound('card1')
							table.insert(G.playing_cards, card)
							card:add_to_deck()
							if emplacement then emplacement:emplace(card) else G.deck:emplace(card) end
							return true
						end
					}))
				end
			end
			Q(function()
				if next(cards) then
					playing_card_joker_effects(cards)
				end
			return true end)
			Q(function() cards = nil return true end)
		end

		createfulldeck(nil, not (card.edition or {}).negative and card.edition or nil)

		delay(0.4)
		G.E_MANAGER:add_event(Event({
			trigger = "after",
			delay = 0.4,
			func = function()
				play_sound("timpani")
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_knife_of_determination', "dydb_violence")
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
				return true
			end,
		}))
		delay(0.6)
	end,
}

return tarotInfo