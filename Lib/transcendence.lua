-- Transcendence effects

-- Huge numbers required for Transcendence
-- They're constant for performance reasons
Dumb_yet_Dumber.tr_constants = {
	goog = to_big(1e100),
	googchime = to_big(1e100):arrow(1, 10), --to_big(to_big(1e100):arrow(1, 10)),
	tr13 = to_big(1e100):arrow(10, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(500, to_big(to_big(1e100):arrow(1, 10))),
	tr14 = to_big(1e100):arrow(500, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(1000, to_big(to_big(1e100):arrow(1, 10))),
	tr15 = to_big(1e100):arrow(100, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(5000, to_big(to_big(1e100):arrow(1, 10))),
	tr16 = to_big(1e100):arrow(5000, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(10000, to_big(to_big(1e100):arrow(1, 10))),
	tr17 = to_big(1e100):arrow(1000, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(50000, to_big(to_big(1e100):arrow(1, 10))),
	tr18 = to_big(1e100):arrow(50000, 10), --to_big(to_big(1e100):arrow(1, 10)):arrow(100000, to_big(to_big(1e100):arrow(1, 10))),
}

function Dumb_yet_Dumber.get_transcendence(immediate, multchips)
	if immediate then 
		local score 
		local reqs = to_big(G.ARGS.score_intensity.required_score+1)
		if multchips and (type(multchips[1]) == 'number' or type(multchips[1]) == 'table') and (type(multchips[2]) == 'number' or type(multchips[2]) == 'table') then 
			score = to_big(G.GAME.current_scoring_calculation:func(multchips[1], multchips[2]))
		elseif (type(SMODS.get_scoring_parameter('chips', true)) == 'number' or type(SMODS.get_scoring_parameter('chips', true)) == 'table') and (type(SMODS.get_scoring_parameter('mult', true)) == 'number' or type(SMODS.get_scoring_parameter('mult', true)) == 'table') then
			score = G.ARGS.score_intensity.true_score
		else
			score = to_big(0)
		end 
		if score == to_big(0) or reqs == to_big(0) then 
			return 0
		end
		if to_big(score):gte(reqs*1e100) then 
			return 1
		elseif to_big(score):gte(reqs^1e100) then 
			return 2
		elseif to_big(score):gte(reqs:arrow(2, Dumb_yet_Dumber.tr_constants.goog)) then 
			return 3
		elseif to_big(score):gte(reqs:arrow(3, Dumb_yet_Dumber.tr_constants.goog)) then 
			return 4
		elseif to_big(score):gte(reqs:arrow(4, Dumb_yet_Dumber.tr_constants.goog)) then 
			return 5
		elseif to_big(score):gte(reqs:arrow(5, Dumb_yet_Dumber.tr_constants.goog)) then 
			return 6
		elseif to_big(score):gte(reqs:arrow(6, Dumb_yet_Dumber.tr_constants.goog)) then 
			return 7
		elseif to_big(score):gte(reqs:arrow(7, Dumb_yet_Dumber.tr_constants.googchime)) then 
			return 8
		elseif to_big(score):gte(reqs:arrow(10, Dumb_yet_Dumber.tr_constants.googchime)) then 
			return 9
		elseif to_big(score):gte(reqs:arrow(75, Dumb_yet_Dumber.tr_constants.googchime)) then 
			return 10
		elseif to_big(score):gte(reqs:arrow(200, Dumb_yet_Dumber.tr_constants.googchime)) then 
			return 11
		elseif to_big(score):gte(reqs:arrow(1000, Dumb_yet_Dumber.tr_constants.googchime)) then 
			return 12
		elseif to_big(score):gte(Dumb_yet_Dumber.tr_constants.tr13) then 
			return 13
		elseif to_big(score):gte(Dumb_yet_Dumber.tr_constants.tr14) then 
			return 14
		elseif to_big(score):gte(Dumb_yet_Dumber.tr_constants.tr15) then 
			return 15
		elseif to_big(score):gte(Dumb_yet_Dumber.tr_constants.tr16) then 
			return 16
		elseif to_big(score):gte(Dumb_yet_Dumber.tr_constants.tr17) then 
			return 17
		end
		return 0
	else
		return Dumb_yet_Dumber.transcendence 
	end
end
 
function Dumb_yet_Dumber.calc_transcendence()
	if (type(SMODS.get_scoring_parameter('chips', true)) == 'number' or type(SMODS.get_scoring_parameter('chips', true)) == 'table') and (type(SMODS.get_scoring_parameter('mult', true)) == 'number' or type(SMODS.get_scoring_parameter('mult', true)) == 'table') then 
		if Dumb_yet_Dumber.transcendence > 0 and G.hand then
			if ((type(SMODS.get_scoring_parameter('chips', true)) == 'number' or type(SMODS.get_scoring_parameter('chips', true)) == 'table') and (type(SMODS.get_scoring_parameter('mult', true)) == 'number' or type(SMODS.get_scoring_parameter('mult', true)) == 'table')) and to_big(G.GAME.current_scoring_calculation:func(SMODS.get_scoring_parameter('chips', true), SMODS.get_scoring_parameter('mult', true), true)) > to_big(0) then 
				if Dumb_yet_Dumber.transcendence > 0 then
					if not G.GAME.Dumb_yet_Dumber_override_monitor_colors then
						ease_colour(G.C.UI_CHIPS, HEX('ffc8dd'), 1)
						ease_colour(G.C.UI_MULT, HEX('ffc8dd'), 1)
						G.transcendence_particles.fade_alpha = 0.7 / Dumb_yet_Dumber.transcendence
						G.transcendence_particles.speed = Dumb_yet_Dumber.transcendence * 5
						ease_colour(G.C.RED, HEX('ffc8dd'), 1)
						ease_colour(G.C.BLUE, HEX('ffc8dd'), 1)
						ease_colour(G.C.MONEY, HEX('ffc8dd'), 1)
						ease_colour(G.C.IMPORTANT, HEX('ffc8dd'), 1)
						ease_colour(G.C.GOLD, HEX('ffc8dd'), 1)
						ease_colour(G.C.ORANGE, HEX('ffc8dd'), 1)
						ease_colour(G.C.UI.BACKGROUND_DARK, HEX('ffc8dd'), 1)
						if #SMODS.find_mod('GRM') ~= 0 then
							ease_colour(G.C.PURPLE, HEX('ffc8dd'), .6)
						end
						G.ARGS.spin.real = -math.log10(Dumb_yet_Dumber.transcendence) 
					end
					if Dumb_yet_Dumber.transcendence < 10 then
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = Dumb_yet_Dumber.transcendence
						else
							glitched_intensity = Dumb_yet_Dumber.transcendence
						end
						transcendence_noise = (Dumb_yet_Dumber.transcendence/30) or 0
						transcendence_crt = Dumb_yet_Dumber.transcendence/60
					elseif Dumb_yet_Dumber.transcendence == 10 then
						G.ARGS.spin.real = -2
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 15
						else
							glitched_intensity = 15
						end
						transcendence_noise = 0.4
						transcendence_crt = 0.2
					elseif Dumb_yet_Dumber.transcendence == 11 then
						G.ARGS.spin.real = -5
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 70
						else
							glitched_intensity = 70
						end
						transcendence_noise = 0.5
						transcendence_crt = 0.3
					elseif Dumb_yet_Dumber.transcendence == 12 then 
						G.ARGS.spin.real = 0
						G.ARGS.spin.amount = 0
						G.ARGS.spin.eased = 0
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 100
						else
							glitched_intensity = 100
						end
						transcendence_noise = 0.6
						transcendence_crt = 100
					elseif Dumb_yet_Dumber.transcendence == 13 then
						G.ARGS.spin.real = 0
						G.ARGS.spin.amount = 0
						G.ARGS.spin.eased = 0
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 50
						else
							glitched_intensity = 50
						end
						transcendence_noise = 0.1
						transcendence_crt = 0.2
					elseif Dumb_yet_Dumber.transcendence == 14 then
						G.ARGS.spin.real = 2
						G.ARGS.spin.amount = 2
						G.ARGS.spin.eased = 2
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 90
						else
							glitched_intensity = 90
						end
						transcendence_noise = 0.5
						transcendence_crt = 0.5
					elseif Dumb_yet_Dumber.transcendence == 15 then
						G.ARGS.spin.real = 1
						G.ARGS.spin.amount = 1
						G.ARGS.spin.eased = 1
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 1
						else
							glitched_intensity = 1
						end
						transcendence_noise = 0.65
						transcendence_crt = 0.6
					elseif Dumb_yet_Dumber.transcendence == 16 then
						G.ARGS.spin.real = 3
						G.ARGS.spin.amount = 3
						G.ARGS.spin.eased = 3
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 200
						else
							glitched_intensity = 200
						end
						transcendence_noise = 0.5
						transcendence_crt = 0.7
					elseif Dumb_yet_Dumber.transcendence == 17 then
						G.ARGS.spin.real = 2
						G.ARGS.spin.amount = 2
						G.ARGS.spin.eased = 2
						if #SMODS.find_mod('Cryptid') == 0 then
							transcendence_glitch = 500
						else
							glitched_intensity = 500
						end
						transcendence_noise = 0.5
						transcendence_crt = 0.9
					end
				else
					ease_colour(G.C.RED, HEX('FE5F55'), 1)
					ease_colour(G.C.BLUE, HEX("009dff"), 1)
					ease_colour(G.C.MONEY, HEX('f3b958'), 1)
					ease_colour(G.C.IMPORTANT, HEX('ff9a00'), 1)
					ease_colour(G.C.GOLD, HEX('eac058'), 1)
					ease_colour(G.C.ORANGE, HEX('fda200'), 1)
					ease_colour(G.C.UI.BACKGROUND_DARK, HEX("7A9E9F"), 1)
					--[[HEX('ffc8dd') = 0.6+0.2*math.sin(G.TIMERS.REAL*1.3)
					HEX('ffc8dd') = 0.6+0.2*(1- math.sin(G.TIMERS.REAL*1.3))
					HEX('ffc8dd') = math.min(HEX('ffc8dd'), HEX('ffc8dd'))]]
					--G.ARGS.LOC_COLOURS.dark_edition = HEX('ffc8dd')
					if #SMODS.find_mod('GRM') ~= 0 then
						ease_colour(G.C.PURPLE, HEX('8867a5'), .6)
					end
					if #SMODS.find_mod('Cryptid') == 0 then
						transcendence_glitch = 0
					else
						glitched_intensity = 0
					end
					transcendence_noise = 0.001*(G.SETTINGS.GRAPHICS.crt*0.3)/100
					transcendence_crt = 0.16*(G.SETTINGS.GRAPHICS.crt*0.3)/100
					transcendence_bloom = G.SETTINGS.GRAPHICS.bloom - 1
					G.transcendence_particles.fade_alpha = 0
                    G.transcendence_particles:fade(0, 0)
				end
			end
		end
		if Dumb_yet_Dumber.transcendence == 0 or not G.hand then 
			ease_colour(G.C.RED, HEX('FE5F55'), 1)
			ease_colour(G.C.BLUE, HEX("009dff"), 1)
			ease_colour(G.C.MONEY, HEX('f3b958'), 1)
			ease_colour(G.C.IMPORTANT, HEX('ff9a00'), 1)
			ease_colour(G.C.GOLD, HEX('eac058'), 1)
			ease_colour(G.C.ORANGE, HEX('fda200'), 1)
			ease_colour(G.C.UI.BACKGROUND_DARK, HEX("7A9E9F"), 1)
			--[[HEX('ffc8dd') = 0.6+0.2*math.sin(G.TIMERS.REAL*1.3)
			HEX('ffc8dd') = 0.6+0.2*(1- math.sin(G.TIMERS.REAL*1.3))
			HEX('ffc8dd') = math.min(HEX('ffc8dd'), HEX('ffc8dd'))]]
			--G.ARGS.LOC_COLOURS.dark_edition = HEX('ffc8dd')
			if #SMODS.find_mod('GRM') ~= 0 then
				ease_colour(G.C.PURPLE, HEX('8867a5'), .6)
			end
			if #SMODS.find_mod('Cryptid') == 0 then
				transcendence_glitch = 0
			else
				glitched_intensity = 0
			end
			transcendence_noise = 0.001*(G.SETTINGS.GRAPHICS.crt*0.3)/100
			transcendence_crt = 0.16*(G.SETTINGS.GRAPHICS.crt*0.3)/100
			transcendence_bloom = G.SETTINGS.GRAPHICS.bloom - 1
			ease_background_colour_blind(G.STATES.DRAW_TO_HAND)
			if G.transcendence_particles then
			    G.transcendence_particles.fade_alpha = 1
			end
		end 
	end
end

-- Score shakiness is slightly modified code from POLTERWORX 
G.FUNCS.hand_type_UI_set = function(e)
	local new_mult_text = number_format(G.GAME.current_round.current_hand[e.config.type] or SMODS.Scoring_Parameters[e.config.type].default_value)
	if new_mult_text ~= G.GAME.current_round.current_hand[e.config.text] then
		G.GAME.current_round.current_hand[e.config.text] = new_mult_text
		e.config.object.scale = scale_number(G.GAME.current_round.current_hand[e.config.type], 0.9, 1000)
		e.config.object:update_text()
		local comparison = to_big(G.GAME.current_round.current_hand[e.config.type])
		if not G.TAROT_INTERRUPT_PULSE then
			if comparison > Big:create(1e308):arrow(4000, 2) then
				G.FUNCS.tsj_specific(e, 10, 640, false, true)
			elseif comparison > Big:create(1e308):arrow(3000, 2) then
				G.FUNCS.tsj_specific(e, 10, 320, false, true)
			elseif comparison > Big:create(1e308):arrow(2000, 2) then
				G.FUNCS.tsj_specific(e, 10, 160, false, true)
			elseif comparison > Big:create(1e308):arrow(1000, 2) then
				G.FUNCS.tsj_specific(e, 10, 80, false, true)
			elseif comparison > Big:create(1e308):arrow(100, 10) then
				G.FUNCS.tsj_specific(e, 7.5, 40, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(10, 3) then
				G.FUNCS.tsj_specific(e, 5.5, 26, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(9, 3) then
				G.FUNCS.tsj_specific(e, 5, 24, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(8, 3) then
				G.FUNCS.tsj_specific(e, 4.5, 22, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(7, 3) then
				G.FUNCS.tsj_specific(e, 4, 20, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(6, 3) then
				G.FUNCS.tsj_specific(e, 3.5, 18, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(5, 3) then
				G.FUNCS.tsj_specific(e, 3, 16, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(4, 3) then
				G.FUNCS.tsj_specific(e, 2.5, 14, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(3, 3) then
				G.FUNCS.tsj_specific(e, 2, 12, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(2, 2) then
				G.FUNCS.tsj_specific(e, 1.35, 9, false, true)
			elseif comparison > Big:create(1e308) ^ 2 then
				G.FUNCS.tsj_specific(e, 1, 5, false, true)
			elseif comparison > Big:create(1e308) then
				G.FUNCS.tsj_specific(e, 0.75, 3, false, true)
			elseif comparison > Big:create(1e100) then
				G.FUNCS.tsj_specific(e, 0.5, 1.5, false, true)
			else
				G.FUNCS.text_super_juice(e, math.max(0,math.floor(math.log10((type(G.GAME.current_round.current_hand[e.config.type]) == 'number' or type(G.GAME.current_round.current_hand[e.config.type]) == 'table') and G.GAME.current_round.current_hand[e.config.type] or 1))))
			end
		end
	end
end

G.FUNCS.hand_chip_total_UI_set = function(e)
	if to_big(G.GAME.current_round.current_hand.chip_total) < to_big(1) then
		G.GAME.current_round.current_hand.chip_total_text = ''
	else
		local new_chip_total_text = number_format(G.GAME.current_round.current_hand.chip_total)
		if new_chip_total_text ~= G.GAME.current_round.current_hand.chip_total_text then 
			e.config.object.scale = scale_number(G.GAME.current_round.current_hand.chip_total, 0.95, 100000000)
			
			G.GAME.current_round.current_hand.chip_total_text = new_chip_total_text
			local comparison = G.GAME.current_round.current_hand.chip_total
			if type(comparison) == 'number' then
				comparison = Big:create(comparison)
			elseif type(comparison) == 'string' then
				comparison = Big:create(1)
			end
			if comparison > Big:create(1e100):arrow(30, 100) then 
			elseif comparison > Big:create(1e100):arrow(7, 100) then
			elseif comparison > Big:create(1e100):arrow(2, 100) then
			end
			if comparison > Big:create(1e308):arrow(2000, 2) then
				G.FUNCS.tsj_specific(e, 10, 200, false, true)
			elseif comparison > Big:create(1e308):arrow(1000, 2) then
				G.FUNCS.tsj_specific(e, 10, 100, false, true)
			elseif comparison > Big:create(1e308):arrow(100, 10) then
				G.FUNCS.tsj_specific(e, 7.5, 60, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(10, 3) then
				G.FUNCS.tsj_specific(e, 5.5, 33, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(9, 3) then
				G.FUNCS.tsj_specific(e, 5, 30, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(8, 3) then
				G.FUNCS.tsj_specific(e, 4.5, 27, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(7, 3) then
				G.FUNCS.tsj_specific(e, 4, 24, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(6, 3) then
				G.FUNCS.tsj_specific(e, 3.5, 21, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(5, 3) then
				G.FUNCS.tsj_specific(e, 3, 18, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(4, 3) then
				G.FUNCS.tsj_specific(e, 2.5, 15, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(3, 3) then
				G.FUNCS.tsj_specific(e, 2, 12, false, true)
				--play_sound('Dumb_yet_Dumber_big_number_set')
			elseif comparison > Big:create(1e308):arrow(2, 2) then
				G.FUNCS.tsj_specific(e, 1.35, 9, false, true)
			elseif comparison > Big:create(1e308) ^ 2 then
				G.FUNCS.tsj_specific(e, 1, 5, false, true)
			elseif comparison > Big:create(1e308) then
				G.FUNCS.tsj_specific(e, 0.75, 3, false, true)
			elseif comparison > Big:create(1e100) then
				G.FUNCS.tsj_specific(e, 0.5, 1.5, false, true)
				G.FUNCS.text_super_juice(e, math.max(0,math.floor(math.log((type(G.GAME.current_round.current_hand.chip_total) == 'number' or type(G.GAME.current_round.current_hand.chip_total) == 'table') and G.GAME.current_round.current_hand.chip_total or 1))))
			end
			G.ARGS.hand_chip_total_UI_set = G.GAME.current_round.current_hand.chip_total
		end
	end
end


SMODS.DrawStep {
	key = 'transcendence_shake',
	order = -3000,
	func = function(self)
		if G.hand then
			if (Dumb_yet_Dumber.transcendence or 0) < 9 and (Dumb_yet_Dumber.transcendence or 0) > 0 then
				if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
					self:juice_up(0.01, math.random(0, (Dumb_yet_Dumber.transcendence or 0))/9)
				end
			else 
				if (Dumb_yet_Dumber.transcendence or 0) == 9 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(math.random(-.5, .5), math.random(1, 3))
					end
				end
				if (Dumb_yet_Dumber.transcendence or 0) == 10 or (Dumb_yet_Dumber.transcendence or 0) == 16 or (Dumb_yet_Dumber.transcendence or 0) == 17 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(math.random(-2, 0), 100)
					end
				end
				if (Dumb_yet_Dumber.transcendence or 0) == 11 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(0, math.random(100, 800))
					end
				end
				if (Dumb_yet_Dumber.transcendence or 0) == 12 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(0, 0.001)
					end
				end
				if (Dumb_yet_Dumber.transcendence or 0) == 14 or (Dumb_yet_Dumber.transcendence or 0) == 15 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(math.random(-.5, .5), math.random(1, 3))
					end
				end
				if (Dumb_yet_Dumber.transcendence or 0) == 18 then
					if (self.area or {}) == G.hand or (self.area or {}) == G.jokers or (self.area or {}) == G.consumeables or (self.area or {}) == G.play or (self.area or {}) == G.deck then
						self:juice_up(math.random(-5, 5), 500)
					end
				end
			end
		end
	end
}

local upd = Game.update
function Game:update(dt)
	upd(self, dt)
	if not G.GAME then
		if #SMODS.find_mod('Cryptid') == 0 then
			transcendence_glitch = 0
		else
			glitched_intensity = 0
		end
		transcendence_noise = 0.001*(G.SETTINGS.GRAPHICS.crt*0.3)/100
		transcendence_crt = 0.16*(G.SETTINGS.GRAPHICS.crt*0.3)/100
		transcendence_bloom = G.SETTINGS.GRAPHICS.bloom - 1
	end
	if G.hand and Dumb_yet_Dumber.transcendence then 
		G.ROOM.Dumb_yet_Dumber_tr_flashing = math.ceil(G.TIMERS.REAL) % (3 + math.random(-2, 2)) == 0
		if Dumb_yet_Dumber.transcendence > 0 then 
			ease_background_colour({ new_colour = copy_table(HEX('ffc8dd')), special_colour = HEX('bde0fe') , contrast = 2 })
		end
		if Dumb_yet_Dumber.transcendence < 10 then
			    G.hand_text_area.blind_chips:juice_up(0.01, math.random(-(Dumb_yet_Dumber.transcendence or 0)/9, (Dumb_yet_Dumber.transcendence or 0))/9)
			    G.hand_text_area.mult:juice_up(0.01, math.random(-(Dumb_yet_Dumber.transcendence or 0)/9, (Dumb_yet_Dumber.transcendence or 0))/9)
			    G.hand_text_area.chips:juice_up(0.01, math.random(-(Dumb_yet_Dumber.transcendence or 0)/9, (Dumb_yet_Dumber.transcendence or 0))/9)
			    G.hand_text_area.handname:juice_up(0.01, math.random(-(Dumb_yet_Dumber.transcendence or 0)/9, (Dumb_yet_Dumber.transcendence or 0))/9)
			    G.hand_text_area.hand_level:juice_up(0.01, math.random(-(Dumb_yet_Dumber.transcendence or 0)/9, (Dumb_yet_Dumber.transcendence or 0))/9) 
		elseif Dumb_yet_Dumber.transcendence == 10 then 
			    G.hand_text_area.blind_chips:juice_up(0.01, 100)
			    G.hand_text_area.mult:juice_up(0.01, 100)
			    G.hand_text_area.chips:juice_up(0.01, 100)
			    G.hand_text_area.handname:juice_up(0.01, 100)
			    G.hand_text_area.hand_level:juice_up(0.01, 100)
		elseif Dumb_yet_Dumber.transcendence == 11 then 
			    G.hand_text_area.blind_chips:juice_up(0.01, 400)
			    G.hand_text_area.mult:juice_up(0.01, 400)
			    G.hand_text_area.chips:juice_up(0.01, 400)
			    G.hand_text_area.handname:juice_up(0.01, 400)
			    G.hand_text_area.hand_level:juice_up(0.01, 400)
			ease_colour(HEX('ffc8dd'), HEX('bde0fe') , 1)
		elseif Dumb_yet_Dumber.transcendence == 13 then 
			ease_colour(HEX('ffc8dd'), HEX('ffd9fb'), 1)
		elseif Dumb_yet_Dumber.transcendence > 13 and Dumb_yet_Dumber.transcendence < 16 then 
			ease_colour(HEX('ffc8dd'), HEX('111111'), 1)
		elseif Dumb_yet_Dumber.transcendence > 15 then
			ease_colour(HEX('ffc8dd'), HEX('550000'), 1)
		end
	end
end

-- Initialize particles
local vanf_sb = G.FUNCS.select_blind
function G.FUNCS.select_blind(e)
	vanf_sb(e)
	    G.transcendence_particles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.3,
            initialize = true,
            lifespan = 3,
            speed = 5,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { HEX('bde0fe') , G.C.WHITE },
            fill = true
        })
        G.transcendence_particles.fade_alpha = 1
end

local vanf_er = end_round
function end_round()
	G.transcendence_particles = nil
	vanf_er()
end