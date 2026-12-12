trigger gg_trg_Ending_Dialogue_3 = null

function Trig_Ending_Dialogue_3_Actions
    if GetClickedButton() == udg_DialogButton[1] then
        TriggerSleepAction(3.00)
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_h00V_0029, "TRIGSTR_6630", gg_snd_Edemor6, "TRIGSTR_6631", bj_TIMETYPE_ADD, 1.00, true)
        udg_Transparent = 0.00
        EnableTrigger(gg_trg_Edemor_Transparent_2)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 4.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
        CinematicModeExBJ(true, bj_FORCE_PLAYER[0], 5.00)
        TriggerSleepAction(5.00)
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6794")
        StopMusic(false)
        ClearMapMusic()
        PlayMusic("/Edemium/MusicEnding.mp3")
        TriggerSleepAction(10.00)
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6797")
        TriggerSleepAction(25.00)
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6796")
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_h00V_0029, "TRIGSTR_6634", gg_snd_Edemor5, "TRIGSTR_6635", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Ending_Dialogue_3
    gg_trg_Ending_Dialogue_3 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_3)
    TriggerRegisterDialogEvent(gg_trg_Ending_Dialogue_3, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_3, function Trig_Ending_Dialogue_3_Actions)
endfunction
