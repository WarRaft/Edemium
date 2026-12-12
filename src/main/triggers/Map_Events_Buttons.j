trigger gg_trg_Map_Events_Buttons = null

function Trig_Map_Events_Buttons_Actions
    if GetClickedButtonBJ() == udg_EventButton[1] then
        if GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) >= udg_EventAttribute then
            udg_EventSucces = true
        else
            if GetRandomInt(1, 100) <= 50 then
                udg_EventSucces = true
            else
                udg_EventSucces = false
            endif
        endif
    else
        if GetClickedButtonBJ() == udg_EventButton[2] then
            if GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true) >= udg_EventAttribute then
                udg_EventSucces = true
            else
                if GetRandomInt(1, 100) <= 50 then
                    udg_EventSucces = true
                else
                    udg_EventSucces = false
                endif
            endif
        else
            if GetClickedButtonBJ() == udg_EventButton[3] then
                if GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) >= udg_EventAttribute then
                    udg_EventSucces = true
                else
                    if GetRandomInt(1, 100) <= 50 then
                        udg_EventSucces = true
                    else
                        udg_EventSucces = false
                    endif
                endif
            endif
        endif
    endif
    if udg_EventSucces then
        CreateTextTagUnitBJ("TRIGSTR_6709", udg_Target, 0, 10.00, 0.00, 100.00, 0.00, 0)
    else
        if udg_RandomNumber != 1 then
            SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_EventLux)
            CreateTextTagUnitBJ("TRIGSTR_6711", udg_Target, 0, 10.00, 100.00, 0.00, 0.00, 0)
        endif
    endif
    udg_EventSucces = false
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
endfunction

function InitTrig_Map_Events_Buttons
    gg_trg_Map_Events_Buttons = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Map_Events_Buttons, udg_EventDialog)
    TriggerAddAction(gg_trg_Map_Events_Buttons, function Trig_Map_Events_Buttons_Actions)
endfunction
