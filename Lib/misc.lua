
-- completely stolen from Cryptid
function get_highlighted_cards(areas, ignore, min, max, blacklist, seed)
	ignore.checked = true
	blacklist = blacklist or function()
		return true
	end
	local cards = {}
	for i, area in pairs(areas) do
		if area.cards then
			for i2, card in pairs(area.cards) do
				if
					card ~= ignore
					and blacklist(card)
					and (card.highlighted)
					and not card.checked
				then
					cards[#cards + 1] = card
					card.checked = true
				end
			end
		end
	end
	for i, v in ipairs(cards) do
		v.checked = nil
	end
	if (#cards >= min and #cards <= max) then
		ignore.checked = nil
		return cards
	else
		for i, v in pairs(cards) do
			v.f_use_order = i
		end
		pseudoshuffle(cards, pseudoseed("forcehighlight" or seed))
		local actual = {}
		for i = 1, max do
			if cards[i] and not cards[i].checked and actual ~= ignore then
				actual[#actual + 1] = cards[i]
			end
		end
		table.sort(actual, function(a, b)
			return a.f_use_order < b.f_use_order
		end)
		for i, v in pairs(cards) do
			v.f_use_order = nil
		end
		ignore.checked = nil
		return actual
	end
	return {}
end

function Dumb_yet_Dumber.is_big(v)
	if is_big then
		return is_big(v)
	end
	return type(v) == "table" and v.array and v.tetrate
end

-- also completely stolen from Cryptid 
	-- More advanced version of find joker for things that need to find very specific things
function advanced_find_joker(name, rarity, edition, ability, non_debuff, area)
	local jokers = {}
	if not G.jokers or not G.jokers.cards then
		return {}
	end
	local filter = 0
	if name then
		filter = filter + 1
	end
	if edition then
		filter = filter + 1
	end
	if type(rarity) ~= "table" then
		if type(rarity) == "string" then
			rarity = { rarity }
		else
			rarity = nil
		end
	end
	if rarity then
		filter = filter + 1
	end
	if type(ability) ~= "table" then
		if type(ability) == "string" then
			ability = { ability }
		else
			ability = nil
		end
	end
	if ability then
		filter = filter + 1
	end
	-- return nothing if function is called with no useful arguments
	if filter == 0 then
		return {}
	end
	if not area or area == "j" then
		for k, v in pairs(G.jokers.cards) do
			if v and type(v) == "table" and (non_debuff or not v.debuff) then
				local check = 0
				if name and v.ability.name == name then
					check = check + 1
				end
				if
					edition
					and (v.edition and v.edition.name == edition) --[[ make this use Cryptid.safe_get later? if it's possible anyways]]
				then
					check = check + 1
				end
				if rarity then
					--Passes as valid if rarity matches ANY of the values in the rarity table
					for _, a in ipairs(rarity) do
						if v.config.center.rarity == a then
							check = check + 1
							break
						end
					end
				end
				if ability then
					--Only passes if the joker has everything in the ability table
					local abilitycheck = true
					for _, b in ipairs(ability) do
						if not v.ability[b] then
							abilitycheck = false
							break
						end
					end
					if abilitycheck then
						check = check + 1
					end
				end
				if check == filter then
					table.insert(jokers, v)
				end
			end
		end
	end
	if not area or area == "c" then
		for k, v in pairs(G.consumeables.cards) do
			if v and type(v) == "table" and (non_debuff or not v.debuff) then
				local check = 0
				if name and v.ability.name == name then
					check = check + 1
				end
				if
					edition
					and (v.edition and v.edition.name == edition) --[[ make this use Cryptid.safe_get later? if it's possible anyways]]
				then
					check = check + 1
				end
				if ability then
					--Only passes if the joker has everything in the ability table
					local abilitycheck = true
					for _, b in ipairs(ability) do
						if not v.ability[b] then
							abilitycheck = false
							break
						end
					end
					if abilitycheck then
						check = check + 1
					end
				end
				--Consumables don't have a rarity, so this should ignore it in that case (untested lmfao)
				if check == filter then
					table.insert(jokers, v)
				end
			end
		end
	end
	return jokers
end


--not stolen from cryptid but from Mayhem
function h(name, chip, mul, lv, notif, snd, vol, pit, de)
	update_hand_text({sound = type(snd) == 'string' and snd or type(snd) == 'nil' and 'button', volume = vol or 0.7, pitch = pit or 0.8, delay = de or 0.3}, {handname=name or '????', chips = chip or '?', mult = mul or '?', level=lv or '?', StatusText = notif})
end

function ch()
	update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
end

local vanf_ba = Big.arrow
function Big:arrow(arrows, other)
	if to_number(arrows) > 1 then
		return vanf_ba(self, to_big(arrows), other)
	else
		if arrows == 1 then
			return self:pow(other)
		elseif arrows == 0 then
			return self:mul(other)
		elseif arrows == -1 then
			return self:add(other)
		elseif arrows == -2 then
			return self:sub(other)
		elseif arrows == -3 then
			return self:div(other)
		elseif arrows == -4 then
			return self:logBase(other)
		end
	end
end

function Q(fc, de, t, tr, bl, ba)
	G.E_MANAGER:add_event(Event({
		timer = t,
		trigger = tr,
		delay = de,
		blockable = bl,
		blocking = ba,
		func = fc
	}))
end


function hand_mod_multchips_all(multchips, arrow, mod, silent, card, ignore)
	for k, v in pairs(G.GAME.hands) do
        if k ~= (ignore or '') then
		    local previous_mult = v.mult
		    local previous_chips = v.chips
		    if arrow == 'eq' then
			    if multchips == 'mult' then
				    v.mult = to_big(mod)
			    elseif multchips == 'chips' then
				    v.chips = to_big(mod)
			    elseif multchips == 'multchips' then
				    v.mult = to_big(mod)
				    v.chips = to_big(mod)
			    end
		    elseif arrow >= 0 then
			    if multchips == 'mult' then
				    v.mult = to_big(v.mult):arrow(arrow, mod)
			    elseif multchips == 'chips' then
				    v.chips = to_big(v.chips):arrow(arrow, mod)
			    elseif multchips == 'multchips' then
				    v.mult = to_big(v.mult):arrow(arrow, mod)
				    v.chips = to_big(v.chips):arrow(arrow, mod)
			    end
		    elseif arrow == -1 then
			    if multchips == 'mult' then
				    v.mult = to_big(v.mult):add(mod)
			    elseif multchips == 'chips' then
				    v.chips = to_big(v.chips):add(mod)
			    elseif multchips == 'multchips' then
				    v.mult = to_big(v.mult):add(mod)
				    v.chips = to_big(v.chips):add(mod)
			    end
		    elseif arrow == -2 then
			    if multchips == 'mult' then
				    v.mult = to_big(v.mult):sub(mod)
			    elseif multchips == 'chips' then
				    v.chips = to_big(v.chips):sub(mod)
			    elseif multchips == 'multchips' then
				    v.mult = to_big(v.mult):sub(mod)
				    v.chips = to_big(v.chips):sub(mod)
			    end
		    elseif arrow == -3 then
			    if multchips == 'mult' then
				    v.mult = to_big(v.mult):div(mod)
			    elseif multchips == 'chips' then
				    v.chips = to_big(v.chips):div(mod)
			    elseif multchips == 'multchips' then
				    v.mult = to_big(v.mult):div(mod)
				    v.chips = to_big(v.chips):div(mod)
			    end
		    end
		    if to_big(v.mult):isNaN() or to_big(v.mult):lt(1) then
			    v.mult = previous_mult
		    end
		    if to_big(v.chips):isNaN() or to_big(v.chips):lt(1) then
			    v.chips = previous_chips
		    end
	    end
    end
	if not silent then
		local display_arrow = arrow
		if arrow == -1 and to_big(mod) < to_big(0) then display_arrow = -2 end
		if arrow == -2 and to_big(mod) < to_big(0) then display_arrow = -1 end
		delay(0.5)
		Q(function() card:juice_up(.2, .3) return true end)
		h('All Hands', '...', '...', '...')
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			play_sound('button')
		return true end}))
		if multchips == 'chips' or multchips == 'multchips' then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				play_sound('tarot1')
				card:juice_up(0.3, 0.5)
				if type(arrow) == 'number' and arrow > 2 then
					G.ROOM.jiggle = G.ROOM.jiggle + math.min(30, math.log10(arrow) + math.log(mod, 1000))
				end
			return true end}))
		end
		if multchips == 'mult' or multchips == 'multchips' then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				play_sound('tarot1')
				card:juice_up(0.3, 0.5)
				if type(arrow) == 'number' and arrow > 2 then
					G.ROOM.jiggle = G.ROOM.jiggle + math.min(30, math.log10(arrow) + math.log(mod, 1000))
				end
			return true end}))
		end
		ch()
		delay(0.5)
	end
end

function DynaText:set_quiver(amt)
    self.config.quiver = {
        speed = 0.5,
        amount = (amt or 0.7),
        silent = false
    }
end

function G.FUNCS.tsj_specific(e, quiver, pulse, juice, shake_screen)
	if e and e.config and e.config.object and next(e.config.object) then
		e.config.object:set_quiver(quiver)
		e.config.object:update_text()
		e.config.object:align_letters()
		e:update_object()
		if juice then
			e.config.object:juice_up()
		end
	end
end