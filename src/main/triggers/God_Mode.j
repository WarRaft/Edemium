trigger gg_trg_God_Mode = null

function Trig_God_Mode_Actions
    DestroyTrigger(gg_trg_WhosYourDaddy)
    DestroyTrigger(gg_trg_GreedIsGood)
    Cheat("whosyourdaddy")
    SetUnitMoveSpeed(udg_Arct, 522.00)
endfunction

function InitTrig_God_Mode
    gg_trg_God_Mode = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_God_Mode, Player(0), "5", true)
    TriggerAddAction(gg_trg_God_Mode, function Trig_God_Mode_Actions)
endfunction
