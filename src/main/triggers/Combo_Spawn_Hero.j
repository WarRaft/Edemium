trigger gg_trg_Combo_Spawn_Hero = null

function Trig_Combo_Spawn_Hero_Conditions returns boolean
    return udg_DamageEventSource == udg_Arct and GetUnitAbilityLevelSwapped(0x41303559, udg_DamageEventTarget) == 1 and udg_ComboSpawnAllowed
endfunction

function Trig_Combo_Spawn_Hero_Actions
    udg_CO_Point = GetUnitLoc(udg_DamageEventSource)
    udg_CO_Point2 = GetUnitLoc(udg_DamageEventTarget)
    if DistanceBetweenPoints(udg_CO_Point, udg_CO_Point2) <= 250.00 then
        RemoveLocation(udg_CO_Point)
        RemoveLocation(udg_CO_Point2)
        udg_CO_Point = GetUnitLoc(udg_DamageEventSource)
        RemoveUnit(udg_CO_OpportunityUnit[71])
        if GetUnitAbilityLevelSwapped(0x41303559, udg_DamageEventTarget) == 1 then
            udg_RandomNumber = GetRandomInt(1, 3)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        if udg_RandomNumber == 1 then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if udg_RandomNumber == 2 then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if udg_RandomNumber == 3 then
            CreateNUnitsAtLoc(1, 0x68303051, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        SetUnitUserData(GetLastCreatedUnit(), 71)
        UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
        udg_CO_AttackingUnit[71] = udg_DamageEventTarget
        udg_CO_OpportunityUnit[71] = GetLastCreatedUnit()
        RemoveLocation(udg_CO_Point)
    endif
    StartTimerBJ(udg_CO_Timer, false, 2.00)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Combo_Spawn_Hero
    gg_trg_Combo_Spawn_Hero = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Combo_Spawn_Hero, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Combo_Spawn_Hero, Condition(function Trig_Combo_Spawn_Hero_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Hero, function Trig_Combo_Spawn_Hero_Actions)
endfunction
