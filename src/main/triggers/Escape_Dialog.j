trigger gg_trg_Escape_Dialog = null

function Trig_Escape_Dialog_Actions
    DestroyGroup(udg_UnitGroup)
    DialogClear(udg_LeaveDialog)
    DialogSetMessage(udg_LeaveDialog, "TRIGSTR_3868")
    DialogAddButtonBJ(udg_LeaveDialog, "TRIGSTR_3869")
    if not udg_EnchantingRoom and not udg_ER_Logic and not udg_OnkieRoom and not udg_CS_Bool then
        udg_LeaveButton = bj_lastCreatedButton
    else
        udg_LeaveButton2 = bj_lastCreatedButton
    endif
    DialogAddButtonBJ(udg_LeaveDialog, "TRIGSTR_3870")
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_LeaveDialog, true)
endfunction

function InitTrig_Escape_Dialog
    gg_trg_Escape_Dialog = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Dialog)
    TriggerRegisterUnitEvent(gg_trg_Escape_Dialog, gg_unit_h009_0006, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddAction(gg_trg_Escape_Dialog, function Trig_Escape_Dialog_Actions)
endfunction
