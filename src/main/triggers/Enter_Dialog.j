trigger gg_trg_Enter_Dialog = null

function Trig_Enter_Dialog_Conditions returns boolean
    return GetEnteringUnit() == udg_Arct
endfunction

function Trig_Enter_Dialog_Actions
    if not udg_Tutorial[5] then
        DialogClearBJ(udg_TeleportDialog)
        DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_4885")
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4886")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        if udg_Difficulty == 1 then
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4891")
        else
            if udg_Difficulty == 2 then
                DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4890")
            else
                if udg_Difficulty == 3 then
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4889")
                else
                    if udg_Difficulty == 4 then
                        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4888")
                    else
                        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4887")
                    endif
                endif
            endif
        endif
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4892")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
    else
        udg_Tutorial[5] = false
        DisableTrigger(gg_trg_Camera_Fix)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 1.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0)
        TriggerSleepAction(1.00)
        TriggerExecute(gg_trg_Tutorial_Cinematic)
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Enter_Dialog
    gg_trg_Enter_Dialog = CreateTrigger()
    DisableTrigger(gg_trg_Enter_Dialog)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Dialog, gg_rct_Edemium)
    TriggerAddCondition(gg_trg_Enter_Dialog, Condition(function Trig_Enter_Dialog_Conditions))
    TriggerAddAction(gg_trg_Enter_Dialog, function Trig_Enter_Dialog_Actions)
endfunction
