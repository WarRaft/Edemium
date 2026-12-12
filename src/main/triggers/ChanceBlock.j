trigger gg_trg_ChanceBlock = null

function Trig_ChanceBlock_Actions
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1.00, R2S(udg_ChanceBlock))
endfunction

function InitTrig_ChanceBlock
    gg_trg_ChanceBlock = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_ChanceBlock, Player(0), "bl", true)
    TriggerAddAction(gg_trg_ChanceBlock, function Trig_ChanceBlock_Actions)
endfunction
