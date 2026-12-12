integer udg_KB = 0
boolean udg_KB_Bool = false
trigger gg_trg_Knockback_System = null

function Trig_Knockback_System_Func001Func001Func001Func005A
    if GetDestructableMaxLife(GetEnumDestructable()) == 10 or GetDestructableTypeId(GetEnumDestructable()) == 0x4230304A then
        udg_KB_Bool = false
    endif
endfunction

function Trig_Knockback_System_Actions
    udg_KB = 1
    loop
        exitwhen udg_KB > udg_KB_Times
        if udg_KB_Off[udg_KB] then
            if udg_KB_Distance[udg_KB] <= 0.00 then
                PauseUnitBJ(false, udg_KB_Target[udg_KB])
                udg_KB_Off[udg_KB] = false
                if udg_KB < udg_KB_Times then
                    udg_KB_Off[udg_KB] = udg_KB_Off[udg_KB_Times]
                    udg_KB_Target[udg_KB] = udg_KB_Target[udg_KB_Times]
                    udg_KB_Distance[udg_KB] = udg_KB_Distance[udg_KB_Times]
                    udg_KB_Speed[udg_KB] = udg_KB_Speed[udg_KB_Times]
                    udg_KB_Spam[udg_KB] = udg_KB_Spam[udg_KB_Times]
                    udg_KB_Angle[udg_KB] = udg_KB_Angle[udg_KB_Times]
                endif
                udg_KB_Times = udg_KB_Times - 1
                udg_KB = udg_KB - 1
                udg_KB_Skip = udg_KB_Skip - 1
                if udg_KB_Times == 0 then
                    DisableTrigger(GetTriggeringTrigger())
                endif
            else
                udg_KB_Point[2] = GetUnitLoc(udg_KB_Target[udg_KB])
                udg_KB_Point[3] = PolarProjectionBJ(udg_KB_Point[2], udg_KB_Speed[udg_KB], udg_KB_Angle[udg_KB])
                udg_KB_Bool = true
                EnumDestructablesInCircleBJ(250.00, udg_KB_Point[3], function Trig_Knockback_System_Func001Func001Func001Func005A)
                if udg_KB_Bool then
                    SetUnitX(udg_KB_Target[udg_KB], GetLocationX(udg_KB_Point[3]))
                    SetUnitY(udg_KB_Target[udg_KB], GetLocationY(udg_KB_Point[3]))
                else
                    udg_KB_Distance[udg_KB] = 0.00
                endif
                udg_KB_Distance[udg_KB] = udg_KB_Distance[udg_KB] - udg_KB_Speed[udg_KB]
                udg_KB_Spam[udg_KB] = udg_KB_Spam[udg_KB] + 1
                if udg_KB_Spam[udg_KB] >= 5 then
                    udg_KB_Spam[udg_KB] = 0
                    AddSpecialEffectLocBJ(udg_KB_Point[3], "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                endif
                RemoveLocation(udg_KB_Point[2])
                RemoveLocation(udg_KB_Point[3])
            endif
        endif
        udg_KB = udg_KB + 1
    endloop
endfunction

function InitTrig_Knockback_System
    gg_trg_Knockback_System = CreateTrigger()
    DisableTrigger(gg_trg_Knockback_System)
    TriggerRegisterTimerEventPeriodic(gg_trg_Knockback_System, 0.02)
    TriggerAddAction(gg_trg_Knockback_System, function Trig_Knockback_System_Actions)
endfunction
