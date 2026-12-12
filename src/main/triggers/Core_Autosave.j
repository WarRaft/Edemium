trigger gg_trg_Core_Autosave = null

function Trig_Core_Autosave_Actions
    SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, udg_Autosave)
    ExecuteFunc("Autosave")
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Core_Autosave
    gg_trg_Core_Autosave = CreateTrigger()
    DisableTrigger(gg_trg_Core_Autosave)
    TriggerRegisterPlayerStateEvent(gg_trg_Core_Autosave, Player(0), PLAYER_STATE_RESOURCE_GOLD, GREATER_THAN_OR_EQUAL, 15000.00)
    TriggerAddAction(gg_trg_Core_Autosave, function Trig_Core_Autosave_Actions)
endfunction
