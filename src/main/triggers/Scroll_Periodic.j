trigger gg_trg_Scroll_Periodic = null

function Trig_Scroll_Periodic_Func017A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        udg_AbilityPower = I2R(udg_CO_Power) * 1.00 + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        udg_AbilityPower = udg_AbilityPower * 3.00
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        udg_CO_Point = GetUnitLoc(GetEnumUnit())
        AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Blue Lightning.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_CO_Point)
    endif
endfunction

function Trig_Scroll_Periodic_Actions
    udg_CO_Point = GetUnitLoc(udg_Arct)
    udg_CO_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_CO_Point)
    RemoveLocation(udg_CO_Point)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(0))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(1))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(9))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    ForGroupBJ(GetRandomSubGroup(1, udg_CO_UnitGroup), function Trig_Scroll_Periodic_Func017A)
    GroupClear(udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup)
endfunction

function InitTrig_Scroll_Periodic
    gg_trg_Scroll_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Scroll_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Scroll_Periodic, 3.00)
    TriggerAddAction(gg_trg_Scroll_Periodic, function Trig_Scroll_Periodic_Actions)
endfunction
