function ArctDamageEnumCreep
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endif
endfunction
