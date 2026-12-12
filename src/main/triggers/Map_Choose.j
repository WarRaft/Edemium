trigger gg_trg_Map_Choose = null


function Trig_Map_Choose_Actions
    UnitRemoveAbilityBJ(0x4130345A, udg_Target)
    UnitRemoveAbilityBJ(0x4130354E, udg_Target)
    udg_Target = GetTriggerUnit()
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    ClearTextMessagesBJ(GetPlayersAll())
    udg_D_Point1 = GetUnitLoc(udg_EM_Target)
    udg_D_Point2 = GetUnitLoc(GetTriggerUnit())
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
    if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) <= 180.00 and GetTriggerUnit() != udg_EM_Target and GetUnitUserData(GetTriggerUnit()) != 10 then
        UnitAddAbilityBJ(0x4130345A, GetTriggerUnit())
    else
        if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) >= 180.00 and GetUnitUserData(GetTriggerUnit()) != 10 and udg_Difficulty_Unlocked[1] then
            UnitAddAbilityBJ(0x4130354E, GetTriggerUnit())
        endif
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction

function InitTrig_Map_Choose
    gg_trg_Map_Choose = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Map_Choose, Player(0), true)
    TriggerAddCondition(gg_trg_Map_Choose, Condition(function IsTriggerUnitEdemiumTower))
    TriggerAddAction(gg_trg_Map_Choose, function Trig_Map_Choose_Actions)
endfunction
