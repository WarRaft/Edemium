trigger gg_trg_Events_Buttons = null

function Trig_Events_Buttons_Actions
    udg_EdemEventBool[udg_EdemEventType] = true
    if udg_EdemEventType == 1 then
        if GetClickedButtonBJ() == udg_EdemEventButton[1] then
            DialogClearBJ(udg_EdemEventDialog)
            DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_5584")
            DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5585")
            BlzEnableCursor(true)
            DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbilityBJ(0x41303450, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
        else
            if GetClickedButtonBJ() == udg_EdemEventButton[2] then
                if GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true) >= udg_EventAttribute then
                    udg_EventSucces = true
                else
                    if GetRandomInt(1, 100) <= 50 then
                        udg_EventSucces = true
                    else
                        udg_EventSucces = false
                    endif
                endif
                if udg_EventSucces then
                    DialogClearBJ(udg_EdemEventDialog)
                    DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_6704")
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6705")
                    BlzEnableCursor(true)
                    DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
                    udg_Point = GetUnitLoc(udg_Arct)
                    CreateNUnitsAtLoc(1, 0x6E303046, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, 180.00)
                    if GetRandomInt(1, 20) == 1 then
                        SetUnitUserData(GetLastCreatedUnit(), 10)
                    endif
                else
                    DialogClearBJ(udg_EdemEventDialog)
                    DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_6706")
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6707")
                    udg_EdemEventButton[1] = GetLastCreatedButtonBJ()
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6708")
                    BlzEnableCursor(true)
                    DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Events_Buttons
    gg_trg_Events_Buttons = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Events_Buttons, udg_EdemEventDialog)
    TriggerAddAction(gg_trg_Events_Buttons, function Trig_Events_Buttons_Actions)
endfunction
