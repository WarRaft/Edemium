real udg_ER_RewardReal = 0
trigger gg_trg_Edemor_Check = null

function Trig_Edemor_Check_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Arena_Pick, Player(11))
    udg_ER_Count = CountUnitsInGroup(udg_UnitGroup)
    if udg_ER_Count == 0 then
        udg_QG_Count[3] = udg_QG_Count[3] + 1
        ConditionalTriggerExecute(gg_trg_QG_Change_Text)
        udg_ER_RewardReal = I2R(udg_ER_Reward)
        udg_ER_RewardReal = udg_ER_RewardReal * udg_DifficultyRate
        udg_ER_RewardReal = udg_ER_RewardReal * udg_EX_Rate
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        udg_ER_Reward = R2I(udg_ER_RewardReal)
        AdjustPlayerStateBJ(udg_ER_Reward, Player(0), PLAYER_STATE_RESOURCE_GOLD)
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Получено: |cFFFFFF89" + (I2S(udg_ER_Reward) + " |rСвета."))
        udg_ER_Reward = 0
        EnableTrigger(gg_trg_Escape_Dialog_Dummy)
        EnableTrigger(gg_trg_Escape_Dialog)
        DisableTrigger(GetTriggeringTrigger())
    endif
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Edemor_Check
    gg_trg_Edemor_Check = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Check)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Check, 1.00)
    TriggerAddAction(gg_trg_Edemor_Check, function Trig_Edemor_Check_Actions)
endfunction
