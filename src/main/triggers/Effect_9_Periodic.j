trigger gg_trg_Effect_9_Periodic = null

function Trig_Effect_9_Periodic_Func001Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 0.70)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.40)
    endif
endfunction

function Trig_Effect_9_Periodic_Func001A
    udg_Point = GetUnitLoc(GetEnumUnit())
    udg_UnitGroup = GetUnitsInRangeOfLocMatching(250.00, udg_Point, null)
    RemoveLocation(udg_Point)
    udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
    udg_AbilityPower = udg_AbilityPower / 2.00
    ForGroupBJ(udg_UnitGroup, function Trig_Effect_9_Periodic_Func001Func006A)
    DestroyGroup(udg_UnitGroup)
endfunction

function Trig_Effect_9_Periodic_Actions
    ForGroupBJ(udg_AS_Effect9Group, function Trig_Effect_9_Periodic_Func001A)
endfunction

function InitTrig_Effect_9_Periodic
    gg_trg_Effect_9_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Effect_9_Periodic)
    TriggerRegisterTimerEvent(gg_trg_Effect_9_Periodic, 1.00, true)
    TriggerAddAction(gg_trg_Effect_9_Periodic, function Trig_Effect_9_Periodic_Actions)
endfunction
