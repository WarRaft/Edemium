trigger gg_trg_Edemium_Difficulty_Dialog = null

function Trig_Edemium_Difficulty_Dialog_Conditions returns boolean
    return GetClickedButtonBJ() == udg_DialogButton[2]
endfunction

function Trig_Edemium_Difficulty_Dialog_Actions
    DialogClearBJ(udg_DifficultyDialog)
    DialogSetMessageBJ(udg_DifficultyDialog, "TRIGSTR_3171")
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3172")
    udg_DialogButton[3] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3175")
    udg_DialogButton[4] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3176")
    udg_DialogButton[5] = GetLastCreatedButtonBJ()
    if udg_Difficulty_Unlocked[1] then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3177")
        udg_DialogButton[6] = GetLastCreatedButtonBJ()
    endif
    if udg_Difficulty_Unlocked[2] then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_5120")
        udg_DialogButton[7] = GetLastCreatedButtonBJ()
    endif
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3174")
    udg_DialogButton[8] = GetLastCreatedButtonBJ()
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_DifficultyDialog, Player(0))
endfunction

function InitTrig_Edemium_Difficulty_Dialog
    gg_trg_Edemium_Difficulty_Dialog = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Edemium_Difficulty_Dialog, udg_TeleportDialog)
    TriggerAddCondition(gg_trg_Edemium_Difficulty_Dialog, Condition(function Trig_Edemium_Difficulty_Dialog_Conditions))
    TriggerAddAction(gg_trg_Edemium_Difficulty_Dialog, function Trig_Edemium_Difficulty_Dialog_Actions)
endfunction
