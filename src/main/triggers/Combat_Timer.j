trigger gg_trg_Combat_Timer = null

function Trig_Combat_Timer_Actions
    udg_Combat = false
    udg_CO_Combo = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CO_ComboSeries[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    LeaderboardSetLabelBJ(udg_CO_ComboBoard, "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    CreateTextTagUnitBJ("TRIGSTR_5315", udg_Arct, 0, 20.00, 80.00, 0.00, 0.00, 10.00)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 200.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.50)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.25)
    DisableTrigger(gg_trg_Combo_Ability_Use)
endfunction

function InitTrig_Combat_Timer
    gg_trg_Combat_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combat_Timer, udg_CO_CombatTimer)
    TriggerAddAction(gg_trg_Combat_Timer, function Trig_Combat_Timer_Actions)
endfunction
