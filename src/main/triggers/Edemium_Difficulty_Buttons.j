trigger gg_trg_Edemium_Difficulty_Buttons = null

function Trig_Edemium_Difficulty_Buttons_Actions
    if GetClickedButton() == udg_DialogButton[3] then
        udg_Difficulty = 1
        udg_DifficultyRate = 1.00
        udg_CO_Time = 2.00
    else
        if GetClickedButton() == udg_DialogButton[4] then
            udg_Difficulty = 2
            udg_DifficultyRate = 1.50
            udg_CO_Time = 1.75
        else
            if GetClickedButton() == udg_DialogButton[5] then
                udg_Difficulty = 3
                udg_DifficultyRate = 2.00
                udg_CO_Time = 1.50
            else
                if GetClickedButton() == udg_DialogButton[6] then
                    udg_Difficulty = 4
                    udg_DifficultyRate = 2.50
                    udg_CO_Time = 1.25
                else
                    if GetClickedButton() == udg_DialogButton[7] then
                        udg_Difficulty = 5
                        udg_DifficultyRate = 3.00
                        udg_CO_Time = 1.00
                    endif
                endif
            endif
        endif
    endif
    DialogClear(udg_TeleportDialog)
    DialogSetMessage(udg_TeleportDialog, "TRIGSTR_3194")
    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3195")
    udg_DialogButton[1] = bj_lastCreatedButton
    if udg_Difficulty == 1 then
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3202")
    else
        if udg_Difficulty == 2 then
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3203")
        else
            if udg_Difficulty == 3 then
                DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3204")
            else
                if udg_Difficulty == 4 then
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3205")
                else
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3206")
                endif
            endif
        endif
    endif
    udg_DialogButton[2] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3197")
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_TeleportDialog, true)
endfunction

function InitTrig_Edemium_Difficulty_Buttons
    gg_trg_Edemium_Difficulty_Buttons = CreateTrigger()
    TriggerRegisterDialogEvent(gg_trg_Edemium_Difficulty_Buttons, udg_DifficultyDialog)
    TriggerAddAction(gg_trg_Edemium_Difficulty_Buttons, function Trig_Edemium_Difficulty_Buttons_Actions)
endfunction
