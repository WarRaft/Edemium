integer udg_ChestDust = 0
trigger gg_trg_Chest_Reward = null

function Trig_Chest_Reward_Actions
    udg_QG_Count[4] = udg_QG_Count[4] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    udg_IG_Point = GetUnitLoc(udg_Chest)
    KillUnit(udg_Chest)
    AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\GoldCoinBuffLargeV.015.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    if GetUnitUserData(udg_Chest) == 10 then
        CreateTextTagUnitBJ("TRIGSTR_5520", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_IG_Point, bj_UNIT_FACING)
        UnitAddAbilityBJ(0x4130344C, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.70, 0x42544C46, GetLastCreatedUnit())
        IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
    endif
    if udg_ART[10] > 0 then
        CreateNUnitsAtLoc(1, 0x48303148, Player(1), udg_IG_Point, bj_UNIT_FACING)
        GroupAddUnitSimple(GetLastCreatedUnit(), udg_FollowersGroup)
        SetHeroLevelBJ(GetLastCreatedUnit(), udg_ART[10], false)
        SuspendHeroXPBJ(false, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(60.00, 0x42544C46, GetLastCreatedUnit())
        EnableTrigger(gg_trg_Follower_Movement)
    endif
    if GetUnitTypeId(udg_Chest) == 0x6E303044 then
        if GetRandomInt(1, 2) == 1 then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        udg_RandomNumber = GetRandomInt(2, 4)
        udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
        udg_ChestDust = udg_RandomNumber
        udg_IG_ItemQuality = 1
        ConditionalTriggerExecute(gg_trg_IG_Generate)
    else
        if GetUnitTypeId(udg_Chest) == 0x6E303045 then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            udg_RandomNumber = GetRandomInt(4, 8)
            udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
            udg_ChestDust = udg_RandomNumber
            udg_IG_ItemQuality = 2
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if GetUnitTypeId(udg_Chest) == 0x6E303046 then
                bj_forLoopAIndex = 2
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_RandomNumber = GetRandomInt(4, 6)
                udg_LightOrbs[3] = udg_LightOrbs[3] + udg_RandomNumber
                udg_ChestDust = udg_RandomNumber
                udg_IG_ItemQuality = 3
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
    endif
    if GetRandomInt(1, 100) <= 5 then
        if not udg_CC_SecretUnlocked[13] then
            CreateItemLoc(0x49303046, udg_IG_Point)
        endif
    endif
    if GetRandomInt(1, 100) <= 5 then
        if not udg_CC_SecretUnlocked[17] then
            CreateItemLoc(0x4930304B, udg_IG_Point)
        endif
    endif
    udg_LightIterations = udg_LightIterations + udg_ChestDust
    EnableTrigger(gg_trg_Orbs_Spawn)
    RemoveLocation(udg_IG_Point)
endfunction

function InitTrig_Chest_Reward
    gg_trg_Chest_Reward = CreateTrigger()
    TriggerAddAction(gg_trg_Chest_Reward, function Trig_Chest_Reward_Actions)
endfunction
