trigger gg_trg_Loading_Succes = null

function Trig_Loading_Succes_Actions
    if udg_LoadSucces then
        CinematicModeExBJ(false, GetPlayersAll(), 2.00)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
        ConditionalTriggerExecute(gg_trg_Attributes_Multiboard)
        udg_TutorialHint[4] = true
        ConditionalTriggerExecute(gg_trg_QG_Generate)
        DestroyTrigger(gg_trg_Initialisation_Dialog)
    else
        DialogClearBJ(udg_InitDialog)
        DialogSetMessageBJ(udg_InitDialog, "TRIGSTR_6349")
        DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6298")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6299")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_InitDialog, Player(0))
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Loading_Succes
    gg_trg_Loading_Succes = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Loading_Succes, udg_LoadingTimer)
    TriggerAddAction(gg_trg_Loading_Succes, function Trig_Loading_Succes_Actions)
endfunction
