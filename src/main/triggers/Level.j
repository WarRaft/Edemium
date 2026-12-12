trigger gg_trg_Level = null

function Trig_Level_Actions
    SetHeroLevelBJ(udg_Arct, S2I(SubStringBJ(GetEventPlayerChatString(), 5, 6)), false)
endfunction

function InitTrig_Level
    gg_trg_Level = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Level, Player(0), "lvl", false)
    TriggerAddAction(gg_trg_Level, function Trig_Level_Actions)
endfunction
