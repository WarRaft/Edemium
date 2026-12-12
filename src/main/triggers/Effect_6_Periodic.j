trigger gg_trg_Effect_6_Periodic = null

function Trig_Effect_6_Periodic_Func004A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl")
        DestroyEffect(bj_lastCreatedEffect)
    endif
endfunction

function Trig_Effect_6_Periodic_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    udg_UnitGroup = GetUnitsInRangeOfLocMatching(300.00, udg_Point, null)
    RemoveLocation(udg_Point)
    ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Effect_6_Periodic_Func004A)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Effect_6_Periodic
    gg_trg_Effect_6_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Effect_6_Periodic)
    TriggerRegisterTimerEvent(gg_trg_Effect_6_Periodic, 5.00, true)
    TriggerAddAction(gg_trg_Effect_6_Periodic, function Trig_Effect_6_Periodic_Actions)
endfunction
