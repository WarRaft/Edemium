trigger gg_trg_Boss_III_Explode_Damage = null

function Trig_Boss_III_Explode_Damage_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303635
endfunction

function Trig_Boss_III_Explode_Damage_Func002A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) or GetOwningPlayer(GetEnumUnit()) == Player(11) then
        udg_AbilityPower = 100.00 * I2R(udg_Difficulty)
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
    endif
endfunction

function Trig_Boss_III_Explode_Damage_Actions
    udg_UnitGroup = GetUnitsInRangeOfLocMatching(150.00, GetUnitLoc(GetTriggerUnit()), null)
    ForGroupBJ(udg_UnitGroup, function Trig_Boss_III_Explode_Damage_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Boss_III_Explode_Damage
    gg_trg_Boss_III_Explode_Damage = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Explode_Damage, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_III_Explode_Damage, Condition(function Trig_Boss_III_Explode_Damage_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Explode_Damage, function Trig_Boss_III_Explode_Damage_Actions)
endfunction
