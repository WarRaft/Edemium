trigger gg_trg_Edemium_Difficulty_Dialog = null

function Trig_Edemium_Difficulty_Dialog_Conditions returns boolean
    return GetClickedButton() == udg_DialogButton[2]
endfunction

function Trig_Edemium_Difficulty_Dialog_Actions
    DialogClear(udg_DifficultyDialog)
    DialogSetMessage(udg_DifficultyDialog, "TRIGSTR_3171")
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3172")
    udg_DialogButton[3] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3175")
    udg_DialogButton[4] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3176")
    udg_DialogButton[5] = bj_lastCreatedButton
    if udg_Difficulty_Unlocked[1] then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3177")
        udg_DialogButton[6] = bj_lastCreatedButton
    endif
    if udg_Difficulty_Unlocked[2] then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_5120")
        udg_DialogButton[7] = bj_lastCreatedButton
    endif
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3174")
    udg_DialogButton[8] = bj_lastCreatedButton
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_DifficultyDialog, true)
endfunction

function InitTrig_Edemium_Difficulty_Dialog
    gg_trg_Edemium_Difficulty_Dialog = CreateTrigger()
    TriggerRegisterDialogEvent(gg_trg_Edemium_Difficulty_Dialog, udg_TeleportDialog)
    TriggerAddCondition(gg_trg_Edemium_Difficulty_Dialog, Condition(function Trig_Edemium_Difficulty_Dialog_Conditions))
    TriggerAddAction(gg_trg_Edemium_Difficulty_Dialog, function Trig_Edemium_Difficulty_Dialog_Actions)
endfunction
