integer udg_CO_Ability = 0
trigger gg_trg_Combo_Ability_Use = null

function Trig_Combo_Ability_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303138 or GetSpellAbilityId() == 0x41303537 or GetSpellAbilityId() == 0x41303530
endfunction

function Trig_Combo_Ability_Use_Func010Func018A
    udg_AS_EnemyTarget = udg_CO_AttackingUnit[GetUnitUserData(GetEnumUnit())]
    UnitAddAbilityBJ(0x41303445, GetTriggerUnit())
    StartTimerBJ(udg_CO_CombatTimer2, false, 0.40)
    if udg_CO_ComboSeries[1] == 3 or udg_CO_ComboSeries[2] == 5 or udg_CO_ComboSeries[3] == 7 or udg_CO_ComboSeries[4] == 9 then
        if udg_CO_ComboSeries[1] == 3 then
            udg_CO_ComboSeries[1] = 0
            udg_AS_SeriesNumber = 1
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if udg_CO_ComboSeries[2] == 5 then
            udg_CO_ComboSeries[2] = 0
            udg_AS_SeriesNumber = 2
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if udg_CO_ComboSeries[3] == 7 then
            udg_CO_ComboSeries[3] = 0
            udg_AS_SeriesNumber = 3
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if udg_CO_ComboSeries[4] == 9 then
            udg_CO_ComboSeries[4] = 0
            udg_AS_SeriesNumber = 4
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        RemoveUnit(GetEnumUnit())
    else
        udg_CO_Damage = true
        ConditionalTriggerExecute(gg_trg_Combat_Damage)
        RemoveUnit(GetEnumUnit())
    endif
endfunction

function Trig_Combo_Ability_Use_Actions
    GroupClear(udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup)
    if GetSpellAbilityId() == 0x41303138 then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x6830304F)
        udg_CO_Ability = 0x41303138
    endif
    if GetSpellAbilityId() == 0x41303537 then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x68303050)
        udg_CO_Ability = 0x41303537
    endif
    if GetSpellAbilityId() == 0x41303530 then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x68303051)
        udg_CO_Ability = 0x41303530
    endif
    udg_CO_UnitGroup2 = GetRandomSubGroup(1, udg_CO_UnitGroup)
    if CountUnitsInGroup(udg_CO_UnitGroup2) == 1 then
        DestroyEffectBJ(udg_CO_SweapEffect[1])
        DestroyEffectBJ(udg_CO_SweapEffect[2])
        AddSpecialEffectTargetUnitBJ("weapon", udg_Arct, "war3mapImported\\Sweep_Holy_Large.mdx")
        udg_CO_SweapEffect[1] = GetLastCreatedEffectBJ()
        if udg_CO_LeftWeapon then
            AddSpecialEffectTargetUnitBJ("foot, left", udg_Arct, "war3mapImported\\Sweep_Holy_Large.mdx")
            udg_CO_SweapEffect[2] = GetLastCreatedEffectBJ()
        endif
        udg_CO_Combo = udg_CO_Combo + 1
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_CO_ComboSeries[GetForLoopIndexA()] = udg_CO_ComboSeries[GetForLoopIndexA()] + 1
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        udg_CO_ComboSeries[5] = 0
        ForGroupBJ(udg_CO_UnitGroup2, function Trig_Combo_Ability_Use_Func010Func018A)
        if udg_ART[11] > 0 then
            if GetRandomInt(1, 100) <= 5 * udg_ART[11] then
                udg_Point = GetUnitLoc(udg_Arct)
                udg_Point2 = GetUnitLoc(udg_AS_EnemyTarget)
                CreateNUnitsAtLoc(1, 0x68303149, Player(0), udg_Point, bj_UNIT_FACING)
                UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
                IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
                RemoveLocation(udg_Point)
                RemoveLocation(udg_Point2)
            endif
        endif
    else
        udg_CO_Combo = 0
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_CO_ComboSeries[GetForLoopIndexA()] = 0
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 1)
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - 2.00)
        CreateTextTagUnitBJ("TRIGSTR_6228", udg_Arct, 0, 20.00, 80.00, 0.00, 0.00, 10.00)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 200.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.60)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.45)
    endif
    LeaderboardSetLabelBJ(udg_CO_ComboBoard, "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    GroupClear(udg_CO_UnitGroup2)
    DestroyGroup(udg_CO_UnitGroup2)
endfunction

function InitTrig_Combo_Ability_Use
    gg_trg_Combo_Ability_Use = CreateTrigger()
    DisableTrigger(gg_trg_Combo_Ability_Use)
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Combo_Ability_Use, Player(0), EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Combo_Ability_Use, Condition(function Trig_Combo_Ability_Use_Conditions))
    TriggerAddAction(gg_trg_Combo_Ability_Use, function Trig_Combo_Ability_Use_Actions)
endfunction
