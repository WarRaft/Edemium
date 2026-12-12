trigger gg_trg_Ending_Dialogue_1 = null

function Trig_Ending_Dialogue_1_Actions
    if GetClickedButtonBJ() == udg_DialogButton[1] or GetClickedButtonBJ() == udg_DialogButton[5] or GetClickedButtonBJ() == udg_DialogButton[6] then
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6588", gg_snd_Edemor2, "TRIGSTR_6589", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6590", gg_snd_Edemor3, "TRIGSTR_6591", bj_TIMETYPE_ADD, 1.00, true)
        DialogClearBJ(udg_EndingDialog)
        DialogSetMessageBJ(udg_EndingDialog, "TRIGSTR_6592")
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6593")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6594")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_EndingDialog, Player(0))
        EnableTrigger(gg_trg_Ending_Dialogue_2)
        DestroyTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Ending_Dialogue_1
    gg_trg_Ending_Dialogue_1 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_1)
    TriggerRegisterDialogEventBJ(gg_trg_Ending_Dialogue_1, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_1, function Trig_Ending_Dialogue_1_Actions)
endfunction
