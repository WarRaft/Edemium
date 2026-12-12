trigger gg_trg_Suicide = null

function Trig_Suicide_Actions
    KillUnit(gg_unit_H000_0004)
endfunction

function InitTrig_Suicide
    gg_trg_Suicide = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Suicide, Player(0), "8", true)
    TriggerAddAction(gg_trg_Suicide, function Trig_Suicide_Actions)
endfunction
