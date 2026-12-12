trigger gg_trg_Map_Events = null

function Trig_Map_Events_Actions
    udg_RandomNumber = GetRandomInt(1, 4)
    udg_EventAttribute = 10 + GetHeroLevel(udg_Arct)
    udg_EventLux = udg_EventAttribute * 3
    DialogClear(udg_EventDialog)
    if udg_RandomNumber == 1 then
        DialogSetMessage(udg_EventDialog, "TRIGSTR_5430")
        DialogAddButtonBJ(udg_EventDialog, "TRIGSTR_5431")
        udg_EM_Encounter = true
        ConditionalTriggerExecute(gg_trg_Map_Move)
    else
        if udg_RandomNumber == 2 then
            if GetRandomInt(1, 2) == 1 then
                DialogSetMessage(udg_EventDialog, "TRIGSTR_5433")
                DialogAddButtonBJ(udg_EventDialog, "Разгрести (необходимо " + (I2S(udg_EventAttribute) + " стойкости)."))
            else
                DialogSetMessage(udg_EventDialog, "TRIGSTR_6712")
                DialogAddButtonBJ(udg_EventDialog, "Откатить (необходимо " + (I2S(udg_EventAttribute) + " стойкости)."))
            endif
            udg_EventButton[1] = bj_lastCreatedButton
        else
            if udg_RandomNumber == 3 then
                if GetRandomInt(1, 2) == 1 then
                    DialogSetMessage(udg_EventDialog, "TRIGSTR_6713")
                    DialogAddButtonBJ(udg_EventDialog, "Изучить (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
                else
                    DialogSetMessage(udg_EventDialog, "TRIGSTR_6714")
                    DialogAddButtonBJ(udg_EventDialog, "Отгадать (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
                endif
                udg_EventButton[2] = bj_lastCreatedButton
            else
                if udg_RandomNumber == 4 then
                    if GetRandomInt(1, 2) == 1 then
                        DialogSetMessage(udg_EventDialog, "TRIGSTR_6715")
                        DialogAddButtonBJ(udg_EventDialog, "Пройти (необходимо " + (I2S(udg_EventAttribute) + " ловкости)."))
                    else
                        DialogSetMessage(udg_EventDialog, "TRIGSTR_6716")
                        DialogAddButtonBJ(udg_EventDialog, "Бежать! (необходимо " + (I2S(udg_EventAttribute) + " ловкости)."))
                    endif
                    udg_EventButton[3] = bj_lastCreatedButton
                endif
            endif
        endif
    endif
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_EventDialog, true)
endfunction

function InitTrig_Map_Events
    gg_trg_Map_Events = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Events, function Trig_Map_Events_Actions)
endfunction
