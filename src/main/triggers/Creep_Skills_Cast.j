trigger gg_trg_Creep_Skills_Cast = null

function Trig_Creep_Skills_Cast_Conditions returns boolean
    return GetOwningPlayer(GetTriggerUnit()) == Player(11) and GetUnitTypeId(GetTriggerUnit()) != 0x68303039 and GetUnitTypeId(GetTriggerUnit()) != 0x6E303053 and GetUnitTypeId(GetTriggerUnit()) != 0x68303134
endfunction

function Trig_Creep_Skills_Cast_Actions
    udg_Combat = true
    StartTimerBJ(udg_CO_CombatTimer, false, 6.50)
    EnableTrigger(gg_trg_Combo_Ability_Use)
    if GetSpellAbilityId() == 0x41303139 or GetSpellAbilityId() == 0x41303456 then
        RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())] = GetUnitLoc(GetSpellTargetUnit())
        DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
        AddSpecialEffectTargetUnitBJ("hand right", GetTriggerUnit(), "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
        udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())] = GetLastCreatedEffectBJ()
    else
        if GetSpellAbilityId() == 0x41303232 then
            RemoveLocation(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())] = GetUnitLoc(GetSpellTargetUnit())
            DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
            AddSpecialEffectTargetUnitBJ("hand right", GetTriggerUnit(), "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
            udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())] = GetLastCreatedEffectBJ()
        else
            if GetSpellAbilityId() == 0x4130354A then
                IssueImmediateOrderBJ(GetTriggerUnit(), "whirlwind")
                IssueTargetOrderBJ(GetTriggerUnit(), "smart", udg_Arct)
            else
                if GetSpellAbilityId() == 0x41303639 then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    udg_Point2 = PolarProjectionBJ(udg_Point, 350.00, GetRandomDirectionDeg())
                    if GetTerrainTypeBJ(udg_Point2) != 0x4972626B and GetTerrainTypeBJ(udg_Point2) != 0x58626C6D and GetTerrainTypeBJ(udg_Point2) != 0x56737470 then
                        SetUnitPositionLoc(GetTriggerUnit(), udg_Point2)
                        AddSpecialEffectLocBJ(udg_Point2, "Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl")
                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                        if GetUnitTypeId(GetTriggerUnit()) == 0x6E30305A then
                            CreateNUnitsAtLoc(1, 0x6830314B, Player(11), udg_Point, bj_UNIT_FACING)
                        else
                            CreateNUnitsAtLoc(1, 0x6830314C, Player(11), udg_Point, bj_UNIT_FACING)
                        endif
                        UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
                        IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
                    else
                        UnitResetCooldown(GetTriggerUnit())
                        IssuePointOrderLocBJ(GetTriggerUnit(), "move", udg_Point)
                    endif
                    RemoveLocation(udg_Point)
                    RemoveLocation(udg_Point2)
                else
                    if GetSpellAbilityId() == 0x41303231 then
                        GroupAddUnitSimple(GetTriggerUnit(), udg_FallenGroup)
                        EnableTrigger(gg_trg_Creep_Fallen_Spawn)
                    else
                        if GetSpellAbilityId() == 0x41303551 then
                            udg_CO_Point = GetUnitLoc(GetSpellAbilityUnit())
                            udg_CO_Point2 = PolarProjectionBJ(udg_CO_Point, 70.00, GetRandomDirectionDeg())
                            CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_CO_Point2, bj_UNIT_FACING)
                            UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
                            RemoveLocation(udg_CO_Point)
                            RemoveLocation(udg_CO_Point2)
                            if GetUnitTypeId(GetTriggerUnit()) == 0x6E303054 then
                                SetUnitManaBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) + 15.00)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    CreateTextTagUnitBJ("TRIGSTR_6394", GetTriggerUnit(), 0, 16.00, 100.00, 0.00, 0.00, 0)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 30.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.80)
endfunction

function InitTrig_Creep_Skills_Cast
    gg_trg_Creep_Skills_Cast = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Skills_Cast, EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Creep_Skills_Cast, Condition(function Trig_Creep_Skills_Cast_Conditions))
    TriggerAddAction(gg_trg_Creep_Skills_Cast, function Trig_Creep_Skills_Cast_Actions)
endfunction
