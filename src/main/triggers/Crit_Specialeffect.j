trigger gg_trg_Crit_Specialeffect = null

function Trig_Crit_Specialeffect_Actions
    CameraSetEQNoiseForPlayer(Player(0), 3.00)
    TriggerSleepAction(0.15)
    CameraClearNoiseForPlayer(Player(0))
endfunction

function InitTrig_Crit_Specialeffect
    gg_trg_Crit_Specialeffect = CreateTrigger()
    TriggerAddAction(gg_trg_Crit_Specialeffect, function Trig_Crit_Specialeffect_Actions)
endfunction
