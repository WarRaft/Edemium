trigger gg_trg_Escape_Dialog_Dummy = null

function Trig_Escape_Dialog_Dummy_Actions
    IssueImmediateOrder( gg_unit_h009_0006, "berserk" )
endfunction

function InitTrig_Escape_Dialog_Dummy
    gg_trg_Escape_Dialog_Dummy = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    TriggerRegisterPlayerEvent(gg_trg_Escape_Dialog_Dummy, Player(0), EVENT_PLAYER_END_CINEMATIC)
    TriggerAddAction(gg_trg_Escape_Dialog_Dummy, function Trig_Escape_Dialog_Dummy_Actions)
endfunction
