trigger gg_trg_ChanceCrit = null

function Trig_ChanceCrit_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    DisplayTimedTextToForce(GetPlayersAll(), 1.00, R2S(udg_ChanceCrit))
endfunction

function InitTrig_ChanceCrit
    gg_trg_ChanceCrit = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_ChanceCrit, Player(0), "cr", true)
    TriggerAddAction(gg_trg_ChanceCrit, function Trig_ChanceCrit_Actions)
endfunction
