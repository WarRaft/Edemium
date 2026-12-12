trigger gg_trg_Events_Elapsed = null

function Trig_Events_Elapsed_Actions
    if udg_EdemEventType == 1 then
        udg_EventAttribute = 10 + GetHeroLevel(udg_Arct)
        DialogClear(udg_EdemEventDialog)
        DialogSetMessage(udg_EdemEventDialog, "TRIGSTR_5580")
        DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5581")
        udg_EdemEventButton[1] = bj_lastCreatedButton
        DialogAddButtonBJ(udg_EdemEventDialog, "Осмотреться (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
        udg_EdemEventButton[2] = bj_lastCreatedButton
        DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5583")
        BlzEnableCursor(true)
        DialogDisplay(Player(0), udg_EdemEventDialog, true)
    endif
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Events_Elapsed
    gg_trg_Events_Elapsed = CreateTrigger()
    DisableTrigger(gg_trg_Events_Elapsed)
    TriggerRegisterTimerEvent(gg_trg_Events_Elapsed, 120.00, true)
    TriggerAddAction(gg_trg_Events_Elapsed, function Trig_Events_Elapsed_Actions)
endfunction
