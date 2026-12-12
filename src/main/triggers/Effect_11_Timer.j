trigger gg_trg_Effect_11_Timer = null

function Trig_Effect_11_Timer_Actions
    if udg_AS_Effect11 then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
endfunction

function InitTrig_Effect_11_Timer
    gg_trg_Effect_11_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_11_Timer, udg_AS_TimerEffect11)
    TriggerAddAction(gg_trg_Effect_11_Timer, function Trig_Effect_11_Timer_Actions)
endfunction
