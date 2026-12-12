trigger gg_trg_Item_Generate = null

function Trig_Item_Generate_Actions
    udg_IG_ItemQuality = GetRandomInt(1, 3)
    udg_IG_Point = GetUnitLoc(udg_Arct)
    ConditionalTriggerExecute(gg_trg_IG_Generate)
endfunction

function InitTrig_Item_Generate
    gg_trg_Item_Generate = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Generate, Player(0), "/", true)
    TriggerAddAction(gg_trg_Item_Generate, function Trig_Item_Generate_Actions)
endfunction
