integer udg_BL = 0
group udg_BL_Group = null
trigger gg_trg_Flying_Missile_Loop = null

function Trig_Flying_Missile_Loop_Func002Func001Func005002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) and not IsUnitDeadBJ(GetFilterUnit()), not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_BL_Hero[udg_BL])) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING)))
endfunction


function Trig_Flying_Missile_Loop_Func002Func001Func006Func003A
    UnitDamageTarget(udg_BL_Hero[udg_BL], GetEnumUnit(), udg_BL_Dmg[udg_BL], true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
    udg_BL_Distance[udg_BL] = 0.00
endfunction

function Trig_Flying_Missile_Loop_Actions
    udg_BL = 1
    loop
        exitwhen udg_BL > udg_BL_Times
        if udg_BL_Off[udg_BL] then
            udg_BL_Point[2] = GetUnitLoc(udg_BL_Missile[udg_BL])
            udg_BL_Point[3] = PolarProjectionBJ(udg_BL_Point[2], udg_BL_Speed[udg_BL], udg_BL_Angle[udg_BL])
            SetUnitPositionLoc(udg_BL_Missile[udg_BL], udg_BL_Point[3])
            udg_BL_Distance[udg_BL] = udg_BL_Distance[udg_BL] - udg_BL_Speed[udg_BL]
            udg_BL_Group = GetUnitsInRangeOfLocMatching(udg_BL_Collision[udg_BL], udg_BL_Point[3], Condition(function Trig_Flying_Missile_Loop_Func002Func001Func005002003))
            if CountUnitsInGroup(udg_BL_Group) > 0 then
                DestroyGroup(udg_BL_Group)
                udg_BL_Group = GetUnitsInRangeOfLocMatching(udg_BL_AoE[udg_BL], udg_BL_Point[3], Condition(function Trig_Flying_Missile_Loop_Func002Func001Func005002003))
                ForGroupBJ(udg_BL_Group, function Trig_Flying_Missile_Loop_Func002Func001Func006Func003A)
            endif
            RemoveLocation(udg_BL_Point[2])
            RemoveLocation(udg_BL_Point[3])
            DestroyGroup(udg_BL_Group)
            if udg_BL_Distance[udg_BL] <= 0.00 then
                DestroyEffect(udg_BL_Effect1[udg_BL])
                DestroyEffect(udg_BL_Effect2[udg_BL])
                KillUnit(udg_BL_Missile[udg_BL])
                udg_BL_Skip = udg_BL_Skip - 1
                udg_BL_Off[udg_BL] = false
                if udg_BL_Skip == 0 then
                    udg_BL_Times = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
        udg_BL = udg_BL + 1
    endloop
endfunction

function InitTrig_Flying_Missile_Loop
    gg_trg_Flying_Missile_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Flying_Missile_Loop)
    TriggerRegisterTimerEvent(gg_trg_Flying_Missile_Loop, 0.03, true)
    TriggerAddAction(gg_trg_Flying_Missile_Loop, function Trig_Flying_Missile_Loop_Actions)
endfunction
