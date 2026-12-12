trigger gg_trg_Orbs_System_1 = null

function Trig_Orbs_System_1_Actions
    if udg_JD_Integers[1] == 0 then
        EnableTrigger(gg_trg_Orbs_System_2)
    endif
    udg_JD_Integers[1] = udg_JD_Integers[1] + 1
    udg_JD_Integers[2] = udg_JD_Integers[2] + 1
    udg_JD_TempPoint[1] = GetUnitLoc(udg_JDA_Unit)
    udg_JD_Distances[udg_JD_Integers[2]] = DistanceBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_ReachedDistance[udg_JD_Integers[2]] = 0.00
    udg_JD_SpeedUnits[udg_JD_Integers[2]] = udg_JDA_Speed
    udg_JD_Unit[udg_JD_Integers[2]] = udg_JDA_Unit
    udg_JD_Angle[udg_JD_Integers[2]] = AngleBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_Animations[udg_JD_Integers[2]] = udg_JDA_Animation
    udg_JD_HighSettings[udg_JD_Integers[2]] = udg_JDA_JumpHigh_Distance * udg_JD_Distances[udg_JD_Integers[2]]
    SetUnitPathing(udg_JDA_Unit, true)
    SetUnitTimeScalePercent(udg_JDA_Unit, udg_JDA_AnimationSpeed * 100.00)
    SetUnitAnimation(udg_JDA_Unit, udg_JDA_Animation)
    GroupAddUnitSimple(udg_JDA_Unit, udg_JD_Group)
    UnitAddAbilityBJ(0x41726176, udg_JDA_Unit)
    UnitRemoveAbilityBJ(0x41726176, udg_JDA_Unit)
    RemoveLocation(udg_JD_TempPoint[1])
    RemoveLocation(udg_JDA_TargetPoint)
endfunction

function InitTrig_Orbs_System_1
    gg_trg_Orbs_System_1 = CreateTrigger()
    TriggerAddAction(gg_trg_Orbs_System_1, function Trig_Orbs_System_1_Actions)
endfunction
