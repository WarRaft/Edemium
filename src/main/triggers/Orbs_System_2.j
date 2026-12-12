real array udg_JD_RealTimer
string array udg_JD_Effect
real array udg_JD_JumpHigh
trigger gg_trg_Orbs_System_2 = null

function Trig_Orbs_System_2_Actions
    udg_JD_Integers[3] = 1
    loop
        exitwhen udg_JD_Integers[3] > udg_JD_Integers[2]
        if IsUnitInGroup(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group) then
            if udg_JD_ReachedDistance[udg_JD_Integers[3]] < udg_JD_Distances[udg_JD_Integers[3]] then
                QueueUnitAnimationBJ(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Animations[udg_JD_Integers[3]])
                udg_JD_TempPoint[1] = GetUnitLoc(udg_JD_Unit[udg_JD_Integers[3]])
                udg_JD_TempPoint[2] = PolarProjectionBJ(udg_JD_TempPoint[1], udg_JD_SpeedUnits[udg_JD_Integers[3]], udg_JD_Angle[udg_JD_Integers[3]])
                SetUnitPositionLoc(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_TempPoint[2])
                udg_JD_ReachedDistance[udg_JD_Integers[3]] = udg_JD_ReachedDistance[udg_JD_Integers[3]] + udg_JD_SpeedUnits[udg_JD_Integers[3]]
                if GetRandomInt(1, 5) == 1 then
                    AddSpecialEffectTargetUnitBJ("chest", udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Effect[udg_JD_Integers[3]])
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                endif
                udg_JD_RealTimer[udg_JD_Integers[3]] = udg_JD_RealTimer[udg_JD_Integers[3]] + 180.00 / (udg_JD_Distances[udg_JD_Integers[3]] / udg_JD_SpeedUnits[udg_JD_Integers[3]])
                udg_JD_JumpHigh[udg_JD_Integers[3]] = SinBJ(udg_JD_RealTimer[udg_JD_Integers[3]]) * udg_JD_HighSettings[udg_JD_Integers[3]]
                SetUnitFlyHeightBJ(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_JumpHigh[udg_JD_Integers[3]], 1000000000.00)
                RemoveLocation(udg_JD_TempPoint[1])
                RemoveLocation(udg_JD_TempPoint[2])
            else
                SetUnitPathing(udg_JD_Unit[udg_JD_Integers[3]], true)
                GroupRemoveUnitSimple(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group)
                SetUnitTimeScalePercent(udg_JD_Unit[udg_JD_Integers[3]], 100.00)
                ResetUnitAnimation(udg_JD_Unit[udg_JD_Integers[3]])
                udg_JD_RealTimer[udg_JD_Integers[3]] = 0.00
                udg_JD_Integers[1] = udg_JD_Integers[1] - 1
                udg_Point = GetUnitLoc(udg_JD_Unit[udg_JD_Integers[3]])
                if udg_LightOrbs[3] > 0 then
                    udg_LightOrbs[3] = udg_LightOrbs[3] - 1
                    CreateItemLoc(0x49303059, udg_Point)
                else
                    if udg_LightOrbs[2] > 0 then
                        udg_LightOrbs[2] = udg_LightOrbs[2] - 1
                        CreateItemLoc(0x49303058, udg_Point)
                    else
                        if udg_LightOrbs[1] > 0 then
                            udg_LightOrbs[1] = udg_LightOrbs[1] - 1
                            CreateItemLoc(0x72686532, udg_Point)
                        endif
                    endif
                endif
                RemoveUnit(udg_JD_Unit[udg_JD_Integers[3]])
                RemoveLocation(udg_Point)
                if udg_JD_Integers[1] == 0 then
                    udg_JD_Integers[2] = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
        udg_JD_Integers[3] = udg_JD_Integers[3] + 1
    endloop
endfunction

function InitTrig_Orbs_System_2
    gg_trg_Orbs_System_2 = CreateTrigger()
    DisableTrigger(gg_trg_Orbs_System_2)
    TriggerRegisterTimerEventPeriodic(gg_trg_Orbs_System_2, 0.02)
    TriggerAddAction(gg_trg_Orbs_System_2, function Trig_Orbs_System_2_Actions)
endfunction
