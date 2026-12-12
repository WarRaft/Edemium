trigger gg_trg_Attributes = null

function Trig_Attributes_Actions
    if SubStringBJ(GetEventPlayerChatString(), 2, 2) == "a" then
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
    if SubStringBJ(GetEventPlayerChatString(), 2, 2) == "f" then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
    if SubStringBJ(GetEventPlayerChatString(), 2, 2) == "w" then
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
endfunction

function InitTrig_Attributes
    gg_trg_Attributes = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-a", false)
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-f", false)
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-w", false)
    TriggerAddAction(gg_trg_Attributes, function Trig_Attributes_Actions)
endfunction
