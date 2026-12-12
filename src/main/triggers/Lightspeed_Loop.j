integer udg_SB = 0
effect udg_SB_Effect = null
trigger gg_trg_Lightspeed_Loop = null

function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func006002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING) and not IsUnitDeadBJ(GetFilterUnit()), GetFilterUnit() != udg_SB_Hero[udg_SB])
endfunction

function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func005002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING), GetBooleanAnd(not IsUnitDeadBJ(GetFilterUnit()), not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_SB_Hero[udg_SB])) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE))))
endfunction

function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006A
    UnitDamageTarget(udg_SB_Hero[udg_SB], GetEnumUnit(), udg_SB_Damage[udg_SB], true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_FORCE, WEAPON_TYPE_WHOKNOWS)
    if udg_KB_Skip == 0 then
        EnableTrigger(gg_trg_Knockback_System)
    endif
    udg_KB_Skip = udg_KB_Skip + 1
    udg_KB_Times = udg_KB_Times + 1
    udg_KB_Off[udg_KB_Times] = true
    udg_KB_Target[udg_KB_Times] = GetEnumUnit()
    DestroyEffect(udg_CreepCastEffect[GetUnitUserData(udg_KB_Target[udg_KB_Times])])
    PauseUnit(udg_KB_Target[udg_KB_Times], true)
    udg_KB_Point[1] = GetUnitLoc(udg_KB_Target[udg_KB_Times])
    udg_KB_Angle[udg_KB_Times] = AngleBetweenPoints(udg_KB_Point[0], udg_KB_Point[1])
    udg_KB_Distance[udg_KB_Times] = 200.00
    udg_KB_Speed[udg_KB_Times] = udg_KB_Distance[udg_KB_Times] / 50.00
    udg_KB_Spam[udg_KB_Times] = 10
    RemoveLocation(udg_KB_Point[1])
endfunction

function Trig_Lightspeed_Loop_Actions
    udg_SB = 1
    loop
        exitwhen udg_SB > udg_SB_Times
        if udg_SB_On[udg_SB] then
            if udg_SB_Distance[udg_SB] <= 0.00 then
                SetUnitAnimation(udg_SB_Hero[udg_SB], "stand")
                PauseUnit(udg_SB_Hero[udg_SB], false)
                DestroyEffect(udg_SB_Effect)
                udg_SB_On[udg_SB] = false
                udg_SB_Skip = udg_SB_Skip - 1
                if udg_SB_Skip <= 0 then
                    udg_SB_Times = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            else
                if IsUnitType(udg_SB_Hero[udg_SB], UNIT_TYPE_STUNNED) or IsUnitDeadBJ(udg_SB_Hero[udg_SB]) then
                    udg_SB_Distance[udg_SB] = 0.00
                else
                    udg_SB_Point[2] = GetUnitLoc(udg_SB_Hero[udg_SB])
                    udg_SB_Point[3] = PolarProjectionBJ(udg_SB_Point[2], udg_SB_Speed[udg_SB], udg_SB_Angle[udg_SB])
                    SetUnitPositionLocFacingBJ(udg_SB_Hero[udg_SB], udg_SB_Point[3], udg_SB_Angle[udg_SB])
                    if udg_SB_Spam[udg_SB] == 0 then
                        udg_SB_Spam[udg_SB] = 50
                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Holy_Penance.mdx")
                        udg_SB_Effect = bj_lastCreatedEffect
                    else
                        udg_SB_Spam[udg_SB] = udg_SB_Spam[udg_SB] - 1
                    endif
                    udg_SB_Distance[udg_SB] = udg_SB_Distance[udg_SB] - udg_SB_Speed[udg_SB]
                    udg_SB_Group[udg_SB] = GetUnitsInRangeOfLocMatching(100.00, udg_SB_Point[3], Condition(function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func006002003))
                    if CountUnitsInGroup(udg_SB_Group[udg_SB]) > 0 then
                        DestroyGroup(udg_SB_Group[udg_SB])
                        udg_SB_Distance[udg_SB] = 0.00
                        udg_KB_Point[0] = udg_SB_Point[3]
                        udg_SB_Group[udg_SB] = GetUnitsInRangeOfLocMatching(150.00, udg_SB_Point[3], Condition(function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func005002003))
                        ForGroupBJ(udg_SB_Group[udg_SB], function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006A)
                        RemoveLocation(udg_KB_Point[0])
                    else
                        DestroyGroup(udg_SB_Group[udg_SB])
                    endif
                    RemoveLocation(udg_SB_Point[2])
                    RemoveLocation(udg_SB_Point[3])
                endif
            endif
        endif
        udg_SB = udg_SB + 1
    endloop
endfunction

function InitTrig_Lightspeed_Loop
    gg_trg_Lightspeed_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Lightspeed_Loop)
    TriggerRegisterTimerEvent(gg_trg_Lightspeed_Loop, 0.02, true)
    TriggerAddAction(gg_trg_Lightspeed_Loop, function Trig_Lightspeed_Loop_Actions)
endfunction
