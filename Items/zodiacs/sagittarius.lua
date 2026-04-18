local zodiacInfo = {
	key = "sagittarius",
	set = 'zodiac',
	config = {
		extra = {
			odds = 4,
			echips = 1.5
        }
	},
	pos = { x = 3, y = 1 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {
			vars = {
            	(G.GAME.probabilities.normal or 1), 
            	card.ability.extra.odds, 
			}
		}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Flush"]) then		--check if hand is foak
			foak = true
		end

        if context.before and foak then
			local hand = context.full_hand or context.scoring_hand
			local c1 = hand[1]

			if pseudorandom('dydb_sagittarius') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
				if c1.base.suit == 'Hearts' then
					G.E_MANAGER:add_event(Event({
						func = function()
							local spectral_card
							spectral_card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_sun')
							spectral_card:add_to_deck()
							G.consumeables:emplace(spectral_card) 
							card:juice_up(.5, .5)
							play_sound('tarot1')
							return true
						end
					}))
				elseif c1.base.suit == 'Spades' then
					G.E_MANAGER:add_event(Event({
						func = function()
							local spectral_card
							spectral_card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_world')
							spectral_card:add_to_deck()
							G.consumeables:emplace(spectral_card) 
							card:juice_up(.5, .5)
							play_sound('tarot1')
							return true
						end
					}))
				elseif c1.base.suit == 'Clubs' then
					G.E_MANAGER:add_event(Event({
						func = function()
							local spectral_card
							spectral_card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_moon')
							spectral_card:add_to_deck()
							G.consumeables:emplace(spectral_card) 
							card:juice_up(.5, .5)
							play_sound('tarot1')
							return true
						end
					}))
				elseif c1.base.suit == 'Diamonds' then
					G.E_MANAGER:add_event(Event({
						func = function()
							local spectral_card
							spectral_card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_star')
							spectral_card:add_to_deck()
							G.consumeables:emplace(spectral_card) 
							card:juice_up(.5, .5)
							play_sound('tarot1')
							return true
						end
					}))
				elseif c1.base.suit == 'dydb_Stars' then
					G.E_MANAGER:add_event(Event({
						func = function()
							local spectral_card
							spectral_card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_dydb_andromeda')
							spectral_card:add_to_deck()
							G.consumeables:emplace(spectral_card) 
							card:juice_up(.5, .5)
							play_sound('tarot1')
							return true
						end
					}))
				end
				return {message = 'Created !', colour = G.C.ZODIAC}
			else
				return {message = 'Nope !', colour = G.C.ZODIAC}
			end
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo