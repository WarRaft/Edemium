trigger gg_trg_Ending_Dialogue_2 = null

function Trig_Ending_Dialogue_2_Actions
    if GetClickedButton() == udg_DialogButton[1] then
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_h00V_0029, "TRIGSTR_6604", gg_snd_Edemor4, "TRIGSTR_6605", bj_TIMETYPE_ADD, 1.00, true)
        DialogClear(udg_EndingDialog)
        DialogSetMessage(udg_EndingDialog, "TRIGSTR_6606")
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6607")
        udg_DialogButton[1] = bj_lastCreatedButton
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6608")
        udg_DialogButton[2] = bj_lastCreatedButton
        BlzEnableCursor(true)
        DialogDisplay(Player(0), udg_EndingDialog, true)
        EnableTrigger(gg_trg_Ending_Dialogue_3)
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_h00V_0029, "TRIGSTR_6599", gg_snd_Edemor5, "TRIGSTR_6600", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Ending_Dialogue_2
    gg_trg_Ending_Dialogue_2 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_2)
    TriggerRegisterDialogEvent(gg_trg_Ending_Dialogue_2, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_2, function Trig_Ending_Dialogue_2_Actions)
endfunction
