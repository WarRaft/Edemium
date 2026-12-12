trigger gg_trg_Augment_Info = null

function Trig_Augment_Info_Actions
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303132 then
        udg_Target = GetTriggerUnit()
        RemoveLocation(udg_TargetPoint)
        udg_TargetPoint = GetUnitLoc(udg_Target)
        ClearTextMessagesBJ(GetPlayersAll())
        udg_AugmentValue = GetUnitUserData(udg_Target)
        if GetTriggerUnit() == gg_unit_h012_0012 then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4699")
        else
            if GetTriggerUnit() == gg_unit_h012_0011 then
                DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4698")
            else
                if GetTriggerUnit() == gg_unit_h012_0013 then
                    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4697")
                endif
            endif
        endif
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Стоимость: " + I2S(udg_AugmentCost[udg_AugmentValue]))
    else
        if GetTriggerUnit() == gg_unit_n009_0061 then
            ClearTextMessagesBJ(GetPlayersAll())
        endif
    endif
endfunction

function InitTrig_Augment_Info
    gg_trg_Augment_Info = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Augment_Info, Player(0), true)
    TriggerAddAction(gg_trg_Augment_Info, function Trig_Augment_Info_Actions)
endfunction
