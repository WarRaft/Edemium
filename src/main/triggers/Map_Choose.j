trigger gg_trg_Map_Choose = null


function Trig_Map_Choose_Actions
    UnitRemoveAbility(udg_Target, 0x4130345A)
    UnitRemoveAbility(udg_Target, 0x4130354E)
    udg_Target = GetTriggerUnit()
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    udg_D_Point1 = GetUnitLoc(udg_EM_Target)
    udg_D_Point2 = GetUnitLoc(GetTriggerUnit())
    UnitAddAbility(udg_EM_Target, 0x4130354D)
    if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) <= 180.00 and GetTriggerUnit() != udg_EM_Target and GetUnitUserData(GetTriggerUnit()) != 10 then
        UnitAddAbility(GetTriggerUnit(), 0x4130345A)
    else
        if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) >= 180.00 and GetUnitUserData(GetTriggerUnit()) != 10 and udg_Difficulty_Unlocked[1] then
            UnitAddAbility(GetTriggerUnit(), 0x4130354E)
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
