trigger gg_trg_Item_Max_Lvl = null

function Trig_Item_Max_Lvl_Actions
    udg_IG_ItemLVL_Max = S2I(SubStringBJ(GetEventPlayerChatString(), 2, 2))
endfunction

function InitTrig_Item_Max_Lvl
    gg_trg_Item_Max_Lvl = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Max_Lvl, Player(0), "+", false)
    TriggerAddAction(gg_trg_Item_Max_Lvl, function Trig_Item_Max_Lvl_Actions)
endfunction
