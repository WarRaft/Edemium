trigger gg_trg_Escape_Dialog_Dummy = null

function Trig_Escape_Dialog_Dummy_Actions
    IssueImmediateOrderBJ(gg_unit_h009_0006, "berserk")
endfunction

function InitTrig_Escape_Dialog_Dummy
    gg_trg_Escape_Dialog_Dummy = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    TriggerRegisterPlayerEventEndCinematic(gg_trg_Escape_Dialog_Dummy, Player(0))
    TriggerAddAction(gg_trg_Escape_Dialog_Dummy, function Trig_Escape_Dialog_Dummy_Actions)
endfunction
