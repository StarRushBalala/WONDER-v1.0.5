function Card:gc()
	return (self.config or {}).center or {}
end

local jokerInfo = {
    key = "megatreachery",
    pos = {x = 0, y = 5},
    soul_pos = { x = 4, y = 0 },
    rarity = 'dydb_transcendant',
    atlas = "IDK",
    cost = 10000,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true },
    config = { extra = {eemult = 1.2},  immutable = {blackhole_factor = 2, eemult_max = 8000} },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.eemult,
                card.ability.immutable.eemult_max,
                card.ability.immutable.blackhole_factor,
            }
        }
    end,

    calculate = function(self, card, context)
		if context.using_consumeable and context.consumeable then
			if context.consumeable:gc().set == 'Planet' then
                local upgrade_value = math.min(card.ability.extra.eemult, card.ability.immutable.eemult_max)
                hand_mod_multchips_all('multchips', 2, upgrade_value, false, card)		--thx mayhem
            end
        end
		if context.using_consumeable and context.consumeable then
			if context.consumeable:gc().key == 'c_black_hole' then
				card.ability.extra.eemult = card.ability.extra.eemult * card.ability.immutable.blackhole_factor
                return {message = 'Upgraded !', colour = G.C.DARK_EDITION}
            end
		end
    end,


}

return jokerInfo

