trigger gg_trg_Abilities_Info = null

function Trig_Abilities_Info_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 0x68303036
endfunction

function Trig_Abilities_Info_Actions
    udg_Target = GetTriggerUnit()
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    if GetTriggerUnit() != gg_unit_h006_0035 then
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "|cFFBFBFC2\"" + (udg_AS_Name[GetUnitUserData(udg_Target)] + "\"|r"))
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "Уровень/опыт: " + (I2S(udg_AS_AbilityLVL[GetUnitUserData(udg_Target)]) + ("/" + I2S(udg_AS_AbilityEXP[GetUnitUserData(udg_Target)]))))
    endif
    if GetTriggerUnit() == gg_unit_h006_0081 then
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3921")
    else
        if GetTriggerUnit() == gg_unit_h006_0075 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3957")
        else
            if GetTriggerUnit() == gg_unit_h006_0077 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3958")
            else
                if GetTriggerUnit() == gg_unit_h006_0079 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3959")
                else
                    if GetTriggerUnit() == gg_unit_h006_0082 then
                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3977")
                    else
                        if GetTriggerUnit() == gg_unit_h006_0076 then
                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3978")
                        else
                            if GetTriggerUnit() == gg_unit_h006_0078 then
                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3979")
                            else
                                if GetTriggerUnit() == gg_unit_h006_0080 then
                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_3980")
                                else
                                    if GetTriggerUnit() == gg_unit_h006_0071 then
                                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_4605")
                                    else
                                        if GetTriggerUnit() == gg_unit_h006_0069 then
                                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_4604")
                                        else
                                            if GetTriggerUnit() == gg_unit_h006_0073 then
                                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_4603")
                                            else
                                                if GetTriggerUnit() == gg_unit_h006_0067 then
                                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1000000000.00, "TRIGSTR_4602")
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Abilities_Info
    gg_trg_Abilities_Info = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Abilities_Info, Player(0), true)
    TriggerAddCondition(gg_trg_Abilities_Info, Condition(function Trig_Abilities_Info_Conditions))
    TriggerAddAction(gg_trg_Abilities_Info, function Trig_Abilities_Info_Actions)
endfunction
