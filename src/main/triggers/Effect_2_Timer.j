trigger gg_trg_Effect_2_Timer = null

function Trig_Effect_2_Timer_Actions
    if udg_AS_Effect2 then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    endif
endfunction

function InitTrig_Effect_2_Timer
    gg_trg_Effect_2_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_2_Timer, udg_AS_TimerEffect2)
    TriggerAddAction(gg_trg_Effect_2_Timer, function Trig_Effect_2_Timer_Actions)
endfunction
