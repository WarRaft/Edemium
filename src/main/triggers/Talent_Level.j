trigger gg_trg_Talent_Level = null

function Trig_Talent_Level_Actions
    udg_ART[S2I(SubStringBJ(GetEventPlayerChatString(), 2, 3))] = S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5))
endfunction

function InitTrig_Talent_Level
    gg_trg_Talent_Level = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Talent_Level, Player(0), "t", false)
    TriggerAddAction(gg_trg_Talent_Level, function Trig_Talent_Level_Actions)
endfunction
