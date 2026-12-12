trigger gg_trg_Combo_Spawn_Creeps = null

function Trig_Combo_Spawn_Creeps_Conditions returns boolean
    return GetUnitTypeId(GetAttacker()) != 0x6F687764 and GetUnitTypeId(GetAttacker()) != 0x6E303038 and udg_ComboSpawnAllowed
endfunction

function Trig_Combo_Spawn_Creeps_Actions
    udg_CO_Point = GetUnitLoc(GetAttacker())
    udg_CO_Point2 = GetUnitLoc(GetAttackedUnitBJ())
    if DistanceBetweenPoints(udg_CO_Point, udg_CO_Point2) <= 300.00 then
        RemoveLocation(udg_CO_Point)
        RemoveLocation(udg_CO_Point2)
        udg_CO_Point = GetUnitLoc(GetAttacker())
        if GetUnitAbilityLevelSwapped(0x41303559, GetAttacker()) == 1 then
            udg_RandomNumber = GetRandomInt(2, 3)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetAttacker())])
        if udg_RandomNumber == 1 then
            CreateNUnitsAtLoc(1, 0x6830304F, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if udg_RandomNumber == 2 then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if udg_RandomNumber == 3 then
            CreateNUnitsAtLoc(1, 0x68303051, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        SetUnitUserData(GetLastCreatedUnit(), GetUnitUserData(GetAttacker()))
        UnitApplyTimedLifeBJ(udg_CO_Time, 0x42544C46, GetLastCreatedUnit())
        udg_CO_AttackingUnit[GetUnitUserData(GetLastCreatedUnit())] = GetAttacker()
        udg_CO_OpportunityUnit[GetUnitUserData(GetLastCreatedUnit())] = GetLastCreatedUnit()
        RemoveLocation(udg_CO_Point)
    endif
endfunction

function InitTrig_Combo_Spawn_Creeps
    gg_trg_Combo_Spawn_Creeps = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Combo_Spawn_Creeps, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Combo_Spawn_Creeps, Condition(function Trig_Combo_Spawn_Creeps_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Creeps, function Trig_Combo_Spawn_Creeps_Actions)
endfunction
