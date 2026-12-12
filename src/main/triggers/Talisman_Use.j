integer array udg_SB_Level
location udg_PointTalisman = null
trigger gg_trg_Talisman_Use = null

function Trig_Talisman_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303532 or GetSpellAbilityId() == 0x41303347
endfunction

function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        IssueTargetOrder( GetEnumUnit(), "attack", bj_lastCreatedUnit )
    endif
endfunction


function Trig_Talisman_Use_Actions
    if udg_IG_ItemEnchant[2] == 2 then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 10.00 / 100.00
        if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
            if udg_SB_Skip == 0 then
                EnableTrigger(gg_trg_Lightspeed_Loop)
            endif
            udg_SB_Skip = udg_SB_Skip + 1
            udg_SB_Times = udg_SB_Times + 1
            udg_SB_On[udg_SB_Times] = true
            udg_SB_Hero[udg_SB_Times] = GetTriggerUnit()
            udg_SB_Level[udg_SB_Times] = 1
            udg_SB_Point[0] = GetUnitLoc(GetTriggerUnit())
            udg_SB_Point[1] = GetSpellTargetLoc()
            udg_SB_Distance[udg_SB_Times] = DistanceBetweenPoints(udg_SB_Point[0], udg_SB_Point[1])
            udg_SB_Angle[udg_SB_Times] = AngleBetweenPoints(udg_SB_Point[0], udg_SB_Point[1])
            udg_SB_Speed[udg_SB_Times] = 15.00
            udg_SB_Damage[udg_SB_Times] = 30.00 + I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true))
            udg_SB_Spam[udg_SB_Times] = 0
            PauseUnit(GetTriggerUnit(), true)
            SetUnitAnimation(GetTriggerUnit(), "Attack Slam")
            RemoveLocation(udg_SB_Point[0])
            RemoveLocation(udg_SB_Point[1])
        endif
    else
        if udg_IG_ItemEnchant[2] == 3 then
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
            if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                udg_Point = GetUnitLoc(udg_Arct)
                udg_PointTalisman = GetSpellTargetLoc()
                CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbility(bj_lastCreatedUnit, 0x4130364E)
                UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                IssuePointOrderLoc( bj_lastCreatedUnit, "clusterrockets", udg_PointTalisman )
                PolledWait(0.60)
                udg_AbilityPower = 2.00 * (I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
                udg_AbilityPower = udg_AbilityPower + 30.00
                udg_UnitGroup = GetUnitsInRangeOfLocMatching(300.00, udg_PointTalisman, null)
                ForGroupBJ(udg_UnitGroup, function ArctDamageEnumCreep)
                RemoveLocation(udg_PointTalisman)
                GroupClear(udg_UnitGroup)
                DestroyGroup(udg_UnitGroup)
            endif
        else
            if udg_IG_ItemEnchant[2] == 4 then
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                    udg_Point = GetUnitLoc(GetSpellTargetUnit())
                    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                    RemoveLocation(udg_Point)
                    UnitAddAbility(bj_lastCreatedUnit, 0x53303030)
                    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                    IssueTargetOrder( bj_lastCreatedUnit, "cripple", GetSpellTargetUnit() )
                endif
            else
                if udg_IG_ItemEnchant[2] == 5 then
                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                        if GetUnitAbilityLevel(GetSpellTargetUnit(), 0x41303345) == 1 then
                            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                            SetUnitOwner(GetSpellTargetUnit(), Player(1), true)
                            GroupAddUnitSimple(GetSpellTargetUnit(), udg_FollowersGroup)
                            UnitApplyTimedLifeBJ(I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)), 0x42544C46, GetSpellTargetUnit())
                            EnableTrigger(gg_trg_Follower_Movement)
                            AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\DarknessLeechTarget_Portrait.mdx")
                            DestroyEffect(bj_lastCreatedEffect)
                        endif
                    endif
                else
                    if udg_IG_ItemEnchant[2] == 6 then
                        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                        if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                            udg_RandomNumber = R2I(GetUnitState(GetSpellTargetUnit(), UNIT_STATE_MAX_LIFE)) * 50 / 100
                            if GetUnitAbilityLevel(GetSpellTargetUnit(), 0x41303345) == 1 and GetUnitState(GetSpellTargetUnit(), UNIT_STATE_LIFE) < I2R(udg_RandomNumber) then
                                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\BloodEX-Special-2.mdx")
                                DestroyEffect(bj_lastCreatedEffect)
                                KillUnit(GetSpellTargetUnit())
                                udg_RandomNumber = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) / 5
                                udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
                                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                                EnableTrigger(gg_trg_Orbs_Spawn)
                            endif
                        endif
                    else
                        if udg_IG_ItemEnchant[2] == 7 then
                            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                            if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                udg_Point = GetUnitLoc(GetSpellTargetUnit())
                                udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(300.00, 450.00), GetRandomReal(0, 360))
                                CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                                RemoveLocation(udg_Point)
                                UnitAddAbility(bj_lastCreatedUnit, 0x4130364F)
                                UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
                                IssueTargetOrder( bj_lastCreatedUnit, "hex", GetSpellTargetUnit() )
                                IssuePointOrderLoc( GetSpellTargetUnit(), "move", udg_Point2 )
                                RemoveLocation(udg_Point2)
                            endif
                        else
                            if udg_IG_ItemEnchant[2] == 8 then
                                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                                if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                    udg_Point = GetSpellTargetLoc()
                                    CreateNUnitsAtLoc(1, 0x68303035, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 5.00)
                                    udg_CO_UnitGroup = GetUnitsInRangeOfLocMatching(450.00, udg_Point, null)
                                    RemoveLocation(udg_Point)
                                    ForGroupBJ(udg_CO_UnitGroup, function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007A)
                                    GroupClear(udg_CO_UnitGroup)
                                    DestroyGroup(udg_CO_UnitGroup)
                                endif
                            else
                                if udg_IG_ItemEnchant[2] == 9 then
                                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                        udg_AbilityPower = I2R(GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true)) * 3.00
                                        UnitDamageTarget(udg_Arct, GetSpellTargetUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
                                        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
                                        AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\DarknessLeechTarget.mdx")
                                        DestroyEffect(bj_lastCreatedEffect)
                                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\DarknessLeechTarget_Portrait.mdx")
                                        DestroyEffect(bj_lastCreatedEffect)
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Talisman_Use
    gg_trg_Talisman_Use = CreateTrigger()
    DisableTrigger(gg_trg_Talisman_Use)
    TriggerRegisterAnyUnitEventBJ(gg_trg_Talisman_Use, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Talisman_Use, Condition(function Trig_Talisman_Use_Conditions))
    TriggerAddAction(gg_trg_Talisman_Use, function Trig_Talisman_Use_Actions)
endfunction
