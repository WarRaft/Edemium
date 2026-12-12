trigger gg_trg_Ending_Dialogue_2 = null

function Trig_Ending_Dialogue_2_Actions
    if GetClickedButtonBJ() == udg_DialogButton[1] then
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6604", gg_snd_Edemor4, "TRIGSTR_6605", bj_TIMETYPE_ADD, 1.00, true)
        DialogClearBJ(udg_EndingDialog)
        DialogSetMessageBJ(udg_EndingDialog, "TRIGSTR_6606")
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6607")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6608")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_EndingDialog, Player(0))
        EnableTrigger(gg_trg_Ending_Dialogue_3)
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6599", gg_snd_Edemor5, "TRIGSTR_6600", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Ending_Dialogue_2
    gg_trg_Ending_Dialogue_2 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_2)
    TriggerRegisterDialogEventBJ(gg_trg_Ending_Dialogue_2, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_2, function Trig_Ending_Dialogue_2_Actions)
endfunction
