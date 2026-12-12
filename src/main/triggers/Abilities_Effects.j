integer udg_AS_EffectNumber = 0
integer udg_AS_Effect9Count = 0
real udg_AbilityPowerEnergy = 0
trigger gg_trg_Abilities_Effects = null

function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        SetUnitLifeBJ(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 0.70)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.40)
    else
        if GetOwningPlayer(GetEnumUnit()) == Player(11) then
            UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        endif
    endif
endfunction


function Trig_Abilities_Effects_Func001Func009Func001Func020A
    udg_AbilityPower = I2R(udg_CO_Power) * 1.00 + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
endfunction

function Trig_Abilities_Effects_Actions
    if udg_AS_Effect[udg_AS_SeriesNumber] == 0 then
        udg_CO_Power = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        udg_CO_Power = udg_CO_Power / 3
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + 20.00
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        udg_AbilityPower = udg_AbilityPower - 10.00
        UnitDamageTarget(udg_Arct, udg_AS_EnemyTarget, udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        RemoveUnit(GetEnumUnit())
    else
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 1.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.60)
        if udg_AS_Effect[udg_AS_SeriesNumber] == 1 then
            udg_AS_EffectNumber = 1
            udg_AbilityPower = I2R(udg_CO_Power) * 2.00 + I2R(udg_CO_Combo)
            udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
            UnitDamageTarget(udg_Arct, udg_AS_EnemyTarget, 10.00 + I2R(udg_CO_Combo), true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
            AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl")
            DestroyEffect(bj_lastCreatedEffect)
            EnableTrigger(gg_trg_Effect_1_Heal)
            StartTimerBJ(udg_AS_TimerEffect1, false, 5.00 * I2R(udg_AS_AbilityLVL[1]))
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303543)
            SetUnitAbilityLevel(bj_lastCreatedUnit, 0x41303543, udg_AS_AbilityLVL[1])
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            IssueTargetOrder( bj_lastCreatedUnit, "innerfire", udg_Arct )
        else
            if udg_AS_Effect[udg_AS_SeriesNumber] == 2 then
                udg_AS_EffectNumber = 2
                GroupClear(udg_CO_UnitGroup)
                GroupClear(udg_CO_UnitGroup2)
                DestroyGroup(udg_CO_UnitGroup)
                DestroyGroup(udg_CO_UnitGroup2)
                udg_CO_Point = GetUnitLoc(udg_Arct)
                udg_CO_UnitGroup = GetUnitsInRangeOfLocMatching(300.00, udg_CO_Point, null)
                RemoveLocation(udg_CO_Point)
                udg_CO_UnitGroup2 = GetUnitsOfPlayerMatching(Player(0), null)
                GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
                udg_CO_UnitGroup2 = GetUnitsOfPlayerMatching(Player(PLAYER_NEUTRAL_PASSIVE), null)
                GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
                SetUnitAnimation(udg_Arct, "stand")
                SetUnitAnimation(udg_Arct, "attack slam")
                AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\insWhirl(sound).mdx")
                DestroyEffect(bj_lastCreatedEffect)
                if not udg_AS_Effect2 then
                    udg_AS_Effect2 = true
                    udg_ChanceCrit = udg_ChanceCrit + 10.00
                    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                endif
                StartTimerBJ(udg_AS_TimerEffect2, false, 4.00 * I2R(udg_AS_AbilityLVL[2]))
                ForGroupBJ(udg_CO_UnitGroup, function Trig_Abilities_Effects_Func001Func009Func001Func020A)
            else
                if udg_AS_Effect[udg_AS_SeriesNumber] == 3 then
                    udg_AS_EffectNumber = 3
                    UnitRemoveAbility(udg_Arct, 0x4130334B)
                    UnitAddAbility(udg_Arct, 0x4130334B)
                else
                    if udg_AS_Effect[udg_AS_SeriesNumber] == 4 then
                        udg_AS_EffectNumber = 4
                        udg_Point = GetUnitLoc(udg_Arct)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                        RemoveLocation(udg_Point)
                        UnitAddAbility(bj_lastCreatedUnit, 0x41303547)
                        SetUnitAbilityLevel(bj_lastCreatedUnit, 0x41303547, udg_AS_AbilityLVL[4])
                        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                        IssueTargetOrder( bj_lastCreatedUnit, "bloodlust", udg_Arct )
                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\StompRed.mdx")
                        DestroyEffect(bj_lastCreatedEffect)
                        EnableTrigger(gg_trg_Effect_4_Vampirism)
                        StartTimerBJ(udg_AS_TimerEffect4, false, 3.00 * I2R(udg_AS_AbilityLVL[4]))
                    else
                        if udg_AS_Effect[udg_AS_SeriesNumber] == 5 then
                            udg_AS_EffectNumber = 5
                            udg_CO_Point = GetUnitLoc(udg_Arct)
                            CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(0), udg_CO_Point, GetRandomReal(0, 360.00))
                            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 5.00 + 2.00 * I2R(udg_AS_AbilityLVL[5]))
                            UnitAddAbility(bj_lastCreatedUnit, 0x416C6F63)
                            AddSpecialEffectTargetUnitBJ("origin", bj_lastCreatedUnit, "Abilities\\Spells\\Demon\\DemonBoltImpact\\DemonBoltImpact.mdl")
                            DestroyEffect(bj_lastCreatedEffect)
                            SetUnitVertexColorBJ(bj_lastCreatedUnit, 100.00, 100, 100, 50.00)
                            RemoveLocation(udg_CO_Point)
                        else
                            if udg_AS_Effect[udg_AS_SeriesNumber] == 6 then
                                udg_AS_EffectNumber = 6
                                udg_CO_Effect6Power = 1 * udg_AS_AbilityLVL[6]
                                EnableTrigger(gg_trg_Effect_6_Periodic)
                                DestroyEffect(udg_CO_Effect6Sweep[1])
                                DestroyEffect(udg_CO_Effect6Sweep[2])
                                AddSpecialEffectTargetUnitBJ("weapon", udg_Arct, "war3mapImported\\Sweep_Lightning_Large.mdx")
                                udg_CO_Effect6Sweep[1] = bj_lastCreatedEffect
                                if udg_CO_LeftWeapon then
                                    AddSpecialEffectTargetUnitBJ("foot, left", udg_Arct, "war3mapImported\\Sweep_Lightning_Large.mdx")
                                    udg_CO_Effect6Sweep[2] = bj_lastCreatedEffect
                                endif
                            else
                                if udg_AS_Effect[udg_AS_SeriesNumber] == 7 then
                                    udg_AS_EffectNumber = 7
                                    udg_AbilityPowerEnergy = GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct)
                                    SetUnitManaPercentBJ(udg_Arct, 100)
                                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) * 0.90
                                    SetUnitManaBJ(udg_Arct, udg_AbilityPowerEnergy)
                                    if udg_AbilityPowerEnergy >= udg_AbilityPower then
                                        udg_Point = GetUnitLoc(udg_Arct)
                                        udg_UnitGroup = GetUnitsInRangeOfLocMatching(400.00, udg_Point, null)
                                        RemoveLocation(udg_Point)
                                        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
                                        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
                                        udg_AbilityPower = udg_AbilityPower + GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct)
                                        udg_AbilityPower = udg_AbilityPower / 2.00
                                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Thunder Slam.mdx")
                                        DestroyEffect(bj_lastCreatedEffect)
                                        ForGroupBJ(udg_UnitGroup, function ArctDamageEnumCreep)
                                        DestroyGroup(udg_UnitGroup)
                                    else
                                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + (2.00 + I2R(udg_AS_AbilityLVL[7])))
                                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl")
                                        DestroyEffect(bj_lastCreatedEffect)
                                    endif
                                else
                                    if udg_AS_Effect[udg_AS_SeriesNumber] == 8 then
                                        udg_AS_EffectNumber = 8
                                        ConditionalTriggerExecute(gg_trg_Effect_8_Cast)
                                    else
                                        if udg_AS_Effect[udg_AS_SeriesNumber] == 9 then
                                            udg_Point = GetUnitLoc(udg_Arct)
                                            udg_Point2 = OffsetLocation(udg_Point, GetRandomReal(0, 200.00), GetRandomReal(0, 200.00))
                                            CreateNUnitsAtLoc(1, 0x68303058, Player(0), udg_Point2, GetRandomReal(0, 360))
                                            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 2.00 * I2R(udg_AS_AbilityLVL[9]))
                                            GroupAddUnitSimple(bj_lastCreatedUnit, udg_AS_Effect9Group)
                                            StartTimerBJ(udg_AS_TimerEffect9, false, 2.00 * I2R(udg_AS_AbilityLVL[9]))
                                            EnableTrigger(gg_trg_Effect_9_Periodic)
                                            AddSpecialEffectLocBJ(udg_Point2, "Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
                                            DestroyEffect(bj_lastCreatedEffect)
                                            RemoveLocation(udg_Point)
                                            RemoveLocation(udg_Point2)
                                            udg_AS_EffectNumber = 9
                                            udg_AS_Effect9Count = udg_AS_Effect9Count + 1
                                            if udg_AS_Effect9Count == 3 then
                                                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl")
                                                DestroyEffect(bj_lastCreatedEffect)
                                                udg_AS_Effect9Count = 0
                                                udg_AS_Effect9Count2 = udg_AS_Effect9Count2 + 1
                                                if not udg_Training then
                                                    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                endif
                                            endif
                                        else
                                            if udg_AS_Effect[udg_AS_SeriesNumber] == 10 then
                                                udg_AS_EffectNumber = 10
                                                if not udg_AS_Effect10 then
                                                    udg_AS_Effect10 = true
                                                    udg_Point = GetUnitLoc(udg_Arct)
                                                    CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point, bj_UNIT_FACING)
                                                    UnitAddAbility(bj_lastCreatedUnit, 0x416C6F63)
                                                    SetHeroLevelBJ(bj_lastCreatedUnit, udg_AS_AbilityLVL[10], false)
                                                    SuspendHeroXPBJ(false, bj_lastCreatedUnit)
                                                    udg_AS_Effect10Unit = bj_lastCreatedUnit
                                                    IssuePointOrderLoc( udg_AS_Effect10Unit, "attack", udg_Point )
                                                    AddSpecialEffectTargetUnitBJ("origin", bj_lastCreatedUnit, "war3mapImported\\Flash.mdx")
                                                    DestroyEffect(bj_lastCreatedEffect)
                                                    SetUnitVertexColorBJ(bj_lastCreatedUnit, 100, 100, 100, 40.00)
                                                    RemoveLocation(udg_Point)
                                                    GroupAddUnitSimple(bj_lastCreatedUnit, udg_FollowersGroup)
                                                    EnableTrigger(gg_trg_Follower_Movement)
                                                else
                                                    AddSpecialEffectTargetUnitBJ("origin", udg_AS_Effect10Unit, "war3mapImported\\Holy-Nova.mdx")
                                                    DestroyEffect(bj_lastCreatedEffect)
                                                    udg_Point = GetUnitLoc(udg_AS_Effect10Unit)
                                                    udg_UnitGroup = GetUnitsInRangeOfLocMatching(400.00, udg_Point, null)
                                                    udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
                                                    ForGroupBJ(udg_UnitGroup, function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006A)
                                                    RemoveLocation(udg_Point)
                                                    DestroyGroup(udg_UnitGroup)
                                                endif
                                            else
                                                if udg_AS_Effect[udg_AS_SeriesNumber] == 11 then
                                                    udg_AS_EffectNumber = 11
                                                    if not udg_AS_Effect11 then
                                                        udg_AS_Effect11 = true
                                                        udg_ChanceBlock = udg_ChanceBlock + 20.00
                                                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
                                                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\FrozenShell.MDX")
                                                        SetUnitVertexColorBJ(udg_Arct, 30.00, 80.00, 100, 0)
                                                        udg_AS_Effect11SE = bj_lastCreatedEffect
                                                        StartTimerBJ(udg_AS_TimerEffect11, false, 4.00 * I2R(udg_AS_AbilityLVL[11]))
                                                    endif
                                                else
                                                    if udg_AS_Effect[udg_AS_SeriesNumber] == 12 then
                                                        udg_AS_EffectNumber = 12
                                                        udg_Point = GetUnitLoc(udg_Arct)
                                                        SetTerrainTypeBJ(udg_Point, 0x446C7663, -1, 2, 0)
                                                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                                                        UnitAddAbility(bj_lastCreatedUnit, 0x4130334C)
                                                        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                                                        SetUnitAbilityLevel(bj_lastCreatedUnit, 0x4130334C, udg_AS_AbilityLVL[12])
                                                        IssueTargetOrder( bj_lastCreatedUnit, "innerfire", udg_Arct )
                                                        RemoveLocation(udg_Point)
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
        if not udg_Training then
            udg_QG_Count[7] = udg_QG_Count[7] + 1
            ConditionalTriggerExecute(gg_trg_QG_Change_Text)
            udg_AS_AbilityEXP[udg_AS_EffectNumber] = udg_AS_AbilityEXP[udg_AS_EffectNumber] + 1
            udg_AS_Points = udg_AS_Points + 1
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        endif
    endif
    if udg_AS_AbilityLVL[udg_AS_EffectNumber] < 5 and udg_AS_AbilityEXP[udg_AS_EffectNumber] == 70 then
        udg_AS_AbilityEXP[udg_AS_EffectNumber] = 0
        udg_AS_AbilityLVL[udg_AS_EffectNumber] = udg_AS_AbilityLVL[udg_AS_EffectNumber] + 1
        udg_AS_AbilityCountLVL = udg_AS_AbilityCountLVL + 1
        ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
        DisplayTimedTextToPlayer(GetLocalPlayer(), 0.9, 1.0, 2.5, "Навык улучшен: |cFF00CD00" + (udg_AS_Name[udg_AS_EffectNumber] + (" |r(" + (I2S(udg_AS_AbilityLVL[udg_AS_EffectNumber]) + ")"))))
        AddSpecialEffectTargetUnitBJ("chest", gg_unit_H000_0004, "war3mapImported\\SoundEffect3.mdx")
        DestroyEffect(bj_lastCreatedEffect)
    endif
    if udg_ART[18] > 0 then
        udg_CO_Combo = udg_CO_Combo + 1 * udg_ART[18]
    endif
endfunction

function InitTrig_Abilities_Effects
    gg_trg_Abilities_Effects = CreateTrigger()
    TriggerAddAction(gg_trg_Abilities_Effects, function Trig_Abilities_Effects_Actions)
endfunction
