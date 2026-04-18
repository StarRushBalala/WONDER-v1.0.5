local jokerInfo = {
	key = "statement_dog",
	pos = { x = 3, y = 8 },
	config = {
    	extra = {
			title1 = 'HE MADE A',
			title2 = 'SPECTRAL',
			title3 = 'SO',
			title4 = 'BROKEN',
			title5 = 'EVEN HIS',
			title6 = 'JOKERS',
			title7 = 'WANT HIM',
			title8 = 'DEAD',
			invis_rounds = 0, 
			total_rounds = 9,
    	}
  	},
	pools = { ["dydb_additions"] = true, ["dydb_packs"] = true, ["shitposts"] = true },
	rarity = 3,
	cost = 9,
	blueprint_compat = false,
	atlas = "PLH",
	immutable = true,

  	loc_vars = function(self, info_queue, card)
    	return {
      		vars = {
				card.ability.extra.title1,
				card.ability.extra.title2,
				card.ability.extra.title3,
				card.ability.extra.title4,
				card.ability.extra.title5,
				card.ability.extra.title6,
				card.ability.extra.title7,
				card.ability.extra.title8,
				card.ability.extra.invis_rounds,
				card.ability.extra.total_rounds,
      		}
    	}
  	end,

	calculate = function(self, card, context)
        if (card.ability.extra.invis_rounds >= card.ability.extra.total_rounds) and not context.blueprint then
            G.GAME.round_resets.statement_dog_activated = (G.GAME.round_resets.statement_dog or 0) + 1
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            card.ability.extra.invis_rounds = card.ability.extra.invis_rounds + 1
            if card.ability.extra.invis_rounds == card.ability.extra.total_rounds then

				G.E_MANAGER:add_event(Event({
					func = function()
						local spectral_card
						spectral_card = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_soul')
						spectral_card:add_to_deck()
						G.consumeables:emplace(spectral_card) 
						return true
					end
				}))

				card:set_eternal(true)

				card.children.center:set_sprite_pos({x=4,y=8})
				card.ability.extra.title1 = 'HE FUCKING'
				card.ability.extra.title2 = 'DIED'
				card.ability.extra.title3 = ""
				card.ability.extra.title4 = ""
				card.ability.extra.title5 = ""
				card.ability.extra.title6 = ""
				card.ability.extra.title7 = ""
				card.ability.extra.title8 = ""
            end
            return {
                message = (card.ability.extra.invis_rounds < card.ability.extra.total_rounds)
                    and (card.ability.extra.invis_rounds .. '/' .. card.ability.extra.total_rounds)
					or 'FUCKING DEAD',
                colour = G.C.FILTER
            }
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        card.children.center:set_sprite_pos({x=3,y=8})
		card.ability.extra.title1 = 'HE MADE A'
		card.ability.extra.title2 = 'SPECTRAL'
		card.ability.extra.title3 = 'SO'
		card.ability.extra.title4 = 'BROKEN'
		card.ability.extra.title5 = 'EVEN HIS'
		card.ability.extra.title6 = 'JOKERS'
		card.ability.extra.title7 = 'WANT HIM'
		card.ability.extra.title8 = 'DEAD'
    end
}

return jokerInfo