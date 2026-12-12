trigger gg_trg_Pause_Off = null

function Trig_Pause_Off_Actions
    PauseAllUnitsBJ(false)
    SuspendHeroXPBJ(true, udg_Arct)
    EnableTrigger(gg_trg_Trap_Periodic)
    EnableTrigger(gg_trg_Tile_Damage)
    if udg_TutorialHintsOn and not udg_TutorialHint[3] then
        udg_TutorialHint[3] = true
        DialogClearBJ(udg_TeleportDialog)
        DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_5106")
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5107")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
        TriggerSleepAction(1.00)
        udg_TutorialHint[4] = true
        ConditionalTriggerExecute(gg_trg_QG_Generate)
    else
        if not udg_TutorialHint[4] then
            udg_TutorialHint[4] = true
            ConditionalTriggerExecute(gg_trg_QG_Generate)
        endif
    endif
    if udg_EM_BossRoom then
        if GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038 then
            udg_Boss3PortalCounter = 0
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6245", gg_snd_AbominationYesAttack3, "TRIGSTR_6246", bj_TIMETYPE_ADD, 0, false)
            EnableTrigger(gg_trg_Boss_III_Creep_Spawn)
            EnableTrigger(gg_trg_Boss_III_Portal_Spawn)
            EnableTrigger(gg_trg_Boss_III_Phase_2_Init)
        endif
    endif
endfunction

function InitTrig_Pause_Off
    gg_trg_Pause_Off = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Pause_Off, udg_PauseTimer)
    TriggerAddAction(gg_trg_Pause_Off, function Trig_Pause_Off_Actions)
endfunction
