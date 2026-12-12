trigger gg_trg_Scrolls = null

function Trig_Scrolls_Actions
    CreateItemLoc(0x49303143, GetUnitLoc(udg_Arct))
    CreateItemLoc(0x49303131, GetUnitLoc(udg_Arct))
    CreateItemLoc(0x49303055, GetUnitLoc(udg_Arct))
endfunction

function InitTrig_Scrolls
    gg_trg_Scrolls = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Scrolls, Player(0), "sc", true)
    TriggerAddAction(gg_trg_Scrolls, function Trig_Scrolls_Actions)
endfunction
