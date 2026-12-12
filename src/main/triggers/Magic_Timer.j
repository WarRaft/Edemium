trigger gg_trg_Magic_Timer = null

function Trig_Magic_Timer_Actions
    udg_ChanceCrit = udg_ChanceCrit - 5.00
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    udg_EnchantCritBool = false
endfunction

function InitTrig_Magic_Timer
    gg_trg_Magic_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Magic_Timer, udg_EnchantCritTimer)
    TriggerAddAction(gg_trg_Magic_Timer, function Trig_Magic_Timer_Actions)
endfunction
