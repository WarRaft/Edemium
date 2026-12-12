trigger gg_trg_Ability_Points = null

function Trig_Ability_Points_Actions
    udg_AS_Points = S2I(SubStringBJ(GetEventPlayerChatString(), 2, 5))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
endfunction

function InitTrig_Ability_Points
    gg_trg_Ability_Points = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Ability_Points, Player(0), ".", false)
    TriggerAddAction(gg_trg_Ability_Points, function Trig_Ability_Points_Actions)
endfunction
