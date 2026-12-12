trigger gg_trg_Core_Secret_Select = null

function Trig_Core_Secret_Select_Conditions returns boolean
    return IsUnitInGroup(GetTriggerUnit(), udg_SecretGroup)
endfunction

function Trig_Core_Secret_Select_Actions
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    if GetTriggerUnit() == gg_unit_h00Y_0005 then
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5910")
    else
        if GetTriggerUnit() == gg_unit_h00H_0002 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5350")
        else
            if GetTriggerUnit() == gg_unit_h00Z_0007 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5911")
            else
                if GetTriggerUnit() == gg_unit_h011_0009 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5912")
                else
                    if GetTriggerUnit() == gg_unit_h010_0008 then
                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5913")
                    else
                        if GetTriggerUnit() == gg_unit_h002_0010 then
                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5914")
                        else
                            if GetTriggerUnit() == gg_unit_h003_0014 then
                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5915")
                            else
                                if GetTriggerUnit() == gg_unit_h00U_0015 then
                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5916")
                                else
                                    if GetTriggerUnit() == gg_unit_h015_0016 then
                                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5917")
                                    else
                                        if GetTriggerUnit() == gg_unit_h016_0017 then
                                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5918")
                                        else
                                            if GetTriggerUnit() == gg_unit_h017_0018 then
                                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5919")
                                            else
                                                if GetTriggerUnit() == gg_unit_h018_0019 then
                                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5920")
                                                else
                                                    if GetTriggerUnit() == gg_unit_h019_0020 then
                                                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5922")
                                                    else
                                                        if GetTriggerUnit() == gg_unit_h01A_0021 then
                                                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5923")
                                                        else
                                                            if GetTriggerUnit() == gg_unit_h01B_0022 then
                                                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5924")
                                                            else
                                                                if GetTriggerUnit() == gg_unit_h01C_0023 then
                                                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5925")
                                                                else
                                                                    if GetTriggerUnit() == gg_unit_h01D_0024 then
                                                                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5926")
                                                                    else
                                                                        if GetTriggerUnit() == gg_unit_h01E_0025 then
                                                                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5927")
                                                                        else
                                                                            if GetTriggerUnit() == gg_unit_h01F_0026 then
                                                                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5928")
                                                                            else
                                                                                if GetTriggerUnit() == gg_unit_h01G_0027 then
                                                                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5929")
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
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Core_Secret_Select
    gg_trg_Core_Secret_Select = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Core_Secret_Select, Player(0), true)
    TriggerAddCondition(gg_trg_Core_Secret_Select, Condition(function Trig_Core_Secret_Select_Conditions))
    TriggerAddAction(gg_trg_Core_Secret_Select, function Trig_Core_Secret_Select_Actions)
endfunction
