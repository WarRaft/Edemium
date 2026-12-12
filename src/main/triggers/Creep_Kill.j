trigger gg_trg_Creep_Kill = null

function Trig_Creep_Kill_Actions
    if GetUnitTypeId(GetTriggerUnit()) == 0x48303148 then
        GroupRemoveUnitSimple(GetTriggerUnit(), udg_FollowersGroup)
        RemoveUnit(GetTriggerUnit())
        udg_Point = GetUnitLoc(GetTriggerUnit())
        AddSpecialEffectLocBJ(udg_Point, "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x48303030 and GetOwningPlayer(GetTriggerUnit()) == Player(1) then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        AddSpecialEffectLocBJ(udg_Point, "Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
        RemoveUnit(GetTriggerUnit())
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(11) or GetOwningPlayer(GetTriggerUnit()) == Player(1) and GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1 or GetUnitAbilityLevelSwapped(0x41303559, GetTriggerUnit()) == 1 then
        udg_FadeUnitKey = GetHandleId(GetTriggerUnit())
        GroupAddUnitSimple(GetTriggerUnit(), udg_FadeSystemGroup)
        SaveRealBJ(0.00, udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
        SaveRealBJ(100.00, udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)
        SaveRealBJ(2.50, udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash)
        SaveBooleanBJ(false, udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
        EnableTrigger(gg_trg_Fade_Loop)
        RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetDyingUnit())])
        DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
        if not udg_Artefactorium then
            if GetRandomInt(1, 5) == 1 and GetUnitTypeId(GetTriggerUnit()) != 0x6E303038 then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateItemLoc(udg_CC_IngredientItem[GetUnitLevel(GetTriggerUnit())], udg_Point)
                RemoveLocation(udg_Point)
            endif
            if GetUnitTypeId(GetTriggerUnit()) == 0x6E303035 then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbilityBJ(0x41303356, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(2.00, 0x42544C46, GetLastCreatedUnit())
                IssueImmediateOrderBJ(GetLastCreatedUnit(), "roar")
            else
                if GetUnitTypeId(GetTriggerUnit()) == 0x6E303034 then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    CreateNUnitsAtLoc(3, 0x6E30304D, Player(11), udg_Point, bj_UNIT_FACING)
                    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Small.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    RemoveLocation(udg_Point)
                endif
            endif
            if GetTriggerUnit() == udg_EM_BossUnit and GetUnitTypeId(udg_EM_BossUnit) != 0x6E303038 then
                DisableTrigger(gg_trg_Boss_Creep_Spawn)
                if GetUnitTypeId(udg_EM_BossUnit) == 0x6E30304C then
                    if not udg_Difficulty_Unlocked[1] then
                        udg_Difficulty_Unlocked[1] = true
                        udg_TierUnlocked = 1
                        DisplayTimedTextToForce(GetPlayersAll(), 30, "TRIGSTR_6053")
                        udg_IG_Point = GetUnitLoc(udg_IG_Monster)
                        udg_IG_ItemQuality = 3
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    endif
                    if not udg_CC_SecretUnlocked[5] then
                        udg_Point = GetUnitLoc(udg_Arct)
                        CreateItemLoc(0x49303135, udg_Point)
                        RemoveLocation(udg_Point)
                    endif
                else
                    if GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047 then
                        if not udg_Difficulty_Unlocked[2] then
                            udg_Difficulty_Unlocked[2] = true
                            udg_Difficulty_Unlocked[3] = true
                            udg_TierUnlocked = 2
                            DisplayTimedTextToForce(GetPlayersAll(), 30, "TRIGSTR_6049")
                            udg_IG_Point = GetUnitLoc(udg_IG_Monster)
                            udg_IG_ItemQuality = 3
                            ConditionalTriggerExecute(gg_trg_IG_Generate)
                        endif
                        if not udg_CC_SecretUnlocked[20] then
                            udg_Point = GetUnitLoc(udg_Arct)
                            CreateItemLoc(0x49303050, udg_Point)
                            RemoveLocation(udg_Point)
                        endif
                    endif
                endif
                DisplayTimedTextToForce(GetPlayersAll(), 30.00, "TRIGSTR_5339")
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_EM_BossDead[GetForLoopIndexA()] = true
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                ConditionalTriggerExecute(gg_trg_Boss_Kill_Check)
                EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                EnableTrigger(gg_trg_Escape_Dialog)
                AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                udg_IG_Point = GetUnitLoc(udg_Arct)
                udg_RandomNumber = GetRandomInt(1, 10)
                AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                if udg_RandomNumber == 1 then
                    udg_IG_ItemQuality = 3
                    ConditionalTriggerExecute(gg_trg_IG_Generate)
                else
                    if GetBooleanAnd(udg_RandomNumber >= 2, udg_RandomNumber <= 4) then
                        udg_IG_ItemQuality = 2
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    else
                        udg_IG_ItemQuality = 1
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    endif
                endif
                RemoveLocation(udg_Point)
            else
                if GetUnitTypeId(GetDyingUnit()) == 0x6E303038 then
                    ConditionalTriggerExecute(gg_trg_Ending_Init)
                endif
            endif
            if GetRandomInt(1, 100) >= 80 - 1 * udg_ART[3] and GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1 then
                if not udg_EM_BossRoom then
                    udg_IG_Monster = GetTriggerUnit()
                    ConditionalTriggerExecute(gg_trg_Creep_Kill_Reward)
                endif
            else
                if GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1 then
                    if not udg_EM_BossRoom then
                        udg_RewardDustReal = udg_RewardDustReal + 1.00
                        ConditionalTriggerExecute(gg_trg_Creep_Kill_Recipes)
                        udg_QG_Count[1] = udg_QG_Count[1] + 1
                        ConditionalTriggerExecute(gg_trg_QG_Change_Text)
                    endif
                endif
            endif
            if GetTriggerUnit() == udg_ChestKeyOwner[1] or GetTriggerUnit() == udg_ChestKeyOwner[2] or GetTriggerUnit() == udg_ChestKeyOwner[3] or GetTriggerUnit() == udg_ChestKeyOwner[4] then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateItemLoc(0x4930304D, udg_Point)
                RemoveLocation(udg_Point)
            endif
        endif
    endif
endfunction

function InitTrig_Creep_Kill
    gg_trg_Creep_Kill = CreateTrigger()
    DisableTrigger(gg_trg_Creep_Kill)
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddAction(gg_trg_Creep_Kill, function Trig_Creep_Kill_Actions)
endfunction
