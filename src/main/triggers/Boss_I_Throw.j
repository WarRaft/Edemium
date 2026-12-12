trigger gg_trg_Boss_I_Throw = null

function Trig_Boss_I_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303053
endfunction

function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        IssueTargetOrder( bj_lastCreatedUnit, "bloodlust", GetEnumUnit() )
    endif
endfunction

function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        IssueTargetOrder( bj_lastCreatedUnit, "bloodlust", GetEnumUnit() )
    endif
endfunction

function Trig_Boss_I_Throw_Func010Func001Func001Func005A
    UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), 80.00 * I2R(udg_Difficulty), true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
endfunction

function Trig_Boss_I_Throw_Func010Func001Func009A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        IssueTargetOrder( bj_lastCreatedUnit, "rejuvination", GetEnumUnit() )
    endif
endfunction

function Trig_Boss_I_Throw_Func010Func001Func014A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        IssueTargetOrder( bj_lastCreatedUnit, "rejuvination", GetEnumUnit() )
    endif
endfunction

function Trig_Boss_I_Throw_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbility(bj_lastCreatedUnit, 0x4130305A)
    SetUnitAbilityLevel(bj_lastCreatedUnit, 0x4130305A, 1)
    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
    IssuePointOrderLoc( bj_lastCreatedUnit, "clusterrockets", udg_Boss_Ability_Point )
    if GetRandomInt(1, 2) == 1 then
        udg_RandomNumber = GetRandomInt(1, 5)
        if udg_RandomNumber == 1 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6082", gg_snd_HeroAlchemistYesAttack1, "TRIGSTR_6083", bj_TIMETYPE_ADD, 0, false)
        else
            if udg_RandomNumber == 2 then
                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6086", gg_snd_HeroAlchemistYesAttack2, "TRIGSTR_6087", bj_TIMETYPE_ADD, 0, false)
            else
                if udg_RandomNumber == 3 then
                    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6088", gg_snd_HeroAlchemistWhat4, "TRIGSTR_6089", bj_TIMETYPE_ADD, 0, false)
                else
                    if udg_RandomNumber == 4 then
                        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6090", gg_snd_GoblinZeppelinYes4, "TRIGSTR_6091", bj_TIMETYPE_ADD, 0, false)
                    else
                        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6092", gg_snd_GoblinZeppelinYes3, "TRIGSTR_6093", bj_TIMETYPE_ADD, 0, false)
                    endif
                endif
            endif
        endif
    endif
    TriggerSleepAction(0.60)
    udg_RandomNumber = GetRandomInt(1, 5)
    if udg_RandomNumber == 1 then
        SetTerrainTypeBJ(udg_Boss_Ability_Point, 0x43706F73, -1, 3, 0)
        AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\GreatElderHydraAcidSpewV.153.mdx")
        DestroyEffect(bj_lastCreatedEffect)
    else
        if udg_RandomNumber == 2 then
            AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\HolyAwakening.mdx")
            DestroyEffect(bj_lastCreatedEffect)
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(400.00, udg_Boss_Ability_Point, null)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303131)
            SetUnitAbilityLevel(bj_lastCreatedUnit, 0x4130305A, 1)
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func009A)
            CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Boss_Ability_Point, bj_UNIT_FACING)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303131)
            SetUnitAbilityLevel(bj_lastCreatedUnit, 0x4130305A, 1)
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func014A)
            DestroyGroup(udg_UnitGroup)
        else
            if udg_RandomNumber == 3 then
                AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\Holy_Fire_Slam.mdx")
                DestroyEffect(bj_lastCreatedEffect)
                udg_UnitGroup = GetUnitsInRangeOfLocMatching(350.00, udg_Boss_Ability_Point, null)
                ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func005A)
            else
                if udg_RandomNumber == 4 then
                    AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\Arcane Nova.mdx")
                    DestroyEffect(bj_lastCreatedEffect)
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(4, 6)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(10, 10)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                else
                    if udg_RandomNumber == 5 then
                        AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\BloodEX-Special-2.mdx")
                        DestroyEffect(bj_lastCreatedEffect)
                        udg_UnitGroup = GetUnitsInRangeOfLocMatching(400.00, udg_Boss_Ability_Point, null)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
                        UnitAddAbility(bj_lastCreatedUnit, 0x41303132)
                        SetUnitAbilityLevel(bj_lastCreatedUnit, 0x41303132, 1)
                        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                        ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008A)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Boss_Ability_Point, bj_UNIT_FACING)
                        UnitAddAbility(bj_lastCreatedUnit, 0x41303132)
                        SetUnitAbilityLevel(bj_lastCreatedUnit, 0x41303132, 1)
                        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                        ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013A)
                        DestroyGroup(udg_UnitGroup)
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_Boss_Ability_Point)
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Boss_I_Throw
    gg_trg_Boss_I_Throw = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_I_Throw, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_I_Throw, Condition(function Trig_Boss_I_Throw_Conditions))
    TriggerAddAction(gg_trg_Boss_I_Throw, function Trig_Boss_I_Throw_Actions)
endfunction
