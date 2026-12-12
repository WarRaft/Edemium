trigger gg_trg_Bad_Ending_Good_Job = null

function Trig_Bad_Ending_Good_Job_Actions
    StopMusic(false)
    ClearMapMusic()
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 4.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
    CinematicModeExBJ(true, bj_FORCE_PLAYER[0], 5.00)
    TriggerSleepAction(5.00)
    PlayMusic("/Edemium/MusicEnding.mp3")
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6800")
    TriggerSleepAction(10.00)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6798")
    TriggerSleepAction(25.00)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_6799")
endfunction

function InitTrig_Bad_Ending_Good_Job
    gg_trg_Bad_Ending_Good_Job = CreateTrigger()
    TriggerAddAction(gg_trg_Bad_Ending_Good_Job, function Trig_Bad_Ending_Good_Job_Actions)
endfunction
