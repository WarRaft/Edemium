trigger gg_trg_Unlock_Difficulties = null

function Trig_Unlock_Difficulties_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Difficulty_Unlocked[GetForLoopIndexA()] = true
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_Unlock_Difficulties
    gg_trg_Unlock_Difficulties = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Unlock_Difficulties, Player(0), "4", true)
    TriggerAddAction(gg_trg_Unlock_Difficulties, function Trig_Unlock_Difficulties_Actions)
endfunction
