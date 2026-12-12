group udg_UnitGroupPlayer = null
trigger gg_trg_Talent_Periodic = null

function Trig_Talent_Periodic_Func002Func001Func011A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) and IsUnitAliveBJ(GetEnumUnit()) then
        udg_Point = GetUnitLoc(GetEnumUnit())
        UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Blue Lightning.mdx")
        DestroyEffect(bj_lastCreatedEffect)
        RemoveLocation(udg_Point)
    endif
endfunction

function Trig_Talent_Periodic_Actions
    if udg_ART[2] > 0 then
        if udg_Combat and not udg_Artefactorium then
            udg_ARTInteger[1] = udg_ARTInteger[1] + 1
            if udg_ARTInteger[1] == 10 then
                udg_ARTInteger[1] = 0
                udg_RandomNumber = udg_ART[GetUnitUserData(gg_unit_h00H_0002)] + 1
                udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                EnableTrigger(gg_trg_Orbs_Spawn)
            endif
        endif
    endif
    if udg_ART[8] > 0 then
        if GetRandomInt(1, 100) <= 5 then
            udg_AbilityPower = I2R(udg_ART[8]) * 50.00
            udg_Point = GetUnitLoc(udg_Arct)
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(500.00, udg_Point, null)
            RemoveLocation(udg_Point)
            udg_UnitGroupPlayer = GetUnitsOfPlayerMatching(Player(0), null)
            GroupRemoveGroup(udg_UnitGroupPlayer, udg_UnitGroup)
            DestroyGroup(udg_UnitGroupPlayer)
            udg_UnitGroupPlayer = GetUnitsOfPlayerMatching(Player(1), null)
            GroupRemoveGroup(udg_UnitGroupPlayer, udg_UnitGroup)
            DestroyGroup(udg_UnitGroupPlayer)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Talent_Periodic_Func002Func001Func011A)
            DestroyGroup(udg_UnitGroup)
        endif
    endif
    if udg_ART[9] > 0 then
        if udg_Combat then
            udg_ARTInteger[2] = udg_ARTInteger[2] + 1
            if udg_ARTInteger[2] == 5 then
                udg_ARTInteger[2] = 0
                udg_CO_Combo = udg_CO_Combo + 1 * udg_ART[9]
                LeaderboardSetLabelBJ(udg_CO_ComboBoard, "Серия ударов: " + I2S(udg_CO_Combo))
            endif
        endif
    endif
    if udg_ART[14] > 0 then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00
        udg_AbilityPower = udg_AbilityPower / 100.00
        if udg_AbilityPower > GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) then
            if udg_ARTInteger[4] == 0 then
                udg_ARTInteger[4] = 1
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + 100.00 * I2R(udg_ART[14]))
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl")
                DestroyEffect(bj_lastCreatedEffect)
            endif
        endif
    endif
endfunction

function InitTrig_Talent_Periodic
    gg_trg_Talent_Periodic = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Talent_Periodic, 1.00, true)
    TriggerAddAction(gg_trg_Talent_Periodic, function Trig_Talent_Periodic_Actions)
endfunction
