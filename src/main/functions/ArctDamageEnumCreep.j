function ArctDamageEnumCreep
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
    endif
endfunction
