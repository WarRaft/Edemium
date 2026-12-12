trigger gg_trg_Abilities_Study = null

function Trig_Abilities_Study_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303241
endfunction

function Trig_Abilities_Study_Actions
    if udg_AS_Points >= 300 then
        udg_AS_Points = udg_AS_Points - 300
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "SandTrap.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        UnitAddAbilityBJ(0x4130364A, udg_Target)
        UnitAddAbilityBJ(0x4130364B, udg_Target)
        UnitAddAbilityBJ(0x4130364C, udg_Target)
        UnitAddAbilityBJ(0x4130364D, udg_Target)
        UnitRemoveAbilityBJ(0x41303241, udg_Target)
        udg_AS_AbilityStudied[GetUnitUserData(udg_Target)] = 1
        if udg_Target == gg_unit_h006_0081 then
            RemoveDestructable(gg_dest_B003_2936)
            ShowDestructableBJ(true, gg_dest_B00B_1355)
        else
            if udg_Target == gg_unit_h006_0075 then
                RemoveDestructable(gg_dest_B003_2937)
                ShowDestructableBJ(true, gg_dest_B00B_1357)
            else
                if udg_Target == gg_unit_h006_0077 then
                    RemoveDestructable(gg_dest_B003_2939)
                    ShowDestructableBJ(true, gg_dest_B00B_1354)
                else
                    if udg_Target == gg_unit_h006_0079 then
                        RemoveDestructable(gg_dest_B003_2941)
                        ShowDestructableBJ(true, gg_dest_B00B_1356)
                    else
                        if udg_Target == gg_unit_h006_0082 then
                            RemoveDestructable(gg_dest_B003_2935)
                            ShowDestructableBJ(true, gg_dest_B00B_1366)
                        else
                            if udg_Target == gg_unit_h006_0076 then
                                RemoveDestructable(gg_dest_B003_2938)
                                ShowDestructableBJ(true, gg_dest_B00B_1367)
                            else
                                if udg_Target == gg_unit_h006_0078 then
                                    RemoveDestructable(gg_dest_B003_2940)
                                    ShowDestructableBJ(true, gg_dest_B00B_1389)
                                else
                                    if udg_Target == gg_unit_h006_0080 then
                                        RemoveDestructable(gg_dest_B003_2942)
                                        ShowDestructableBJ(true, gg_dest_B00B_1390)
                                    else
                                        if udg_Target == gg_unit_h006_0071 then
                                            RemoveDestructable(gg_dest_B003_2928)
                                            ShowDestructableBJ(true, gg_dest_B00B_1359)
                                        else
                                            if udg_Target == gg_unit_h006_0069 then
                                                RemoveDestructable(gg_dest_B003_2929)
                                                ShowDestructableBJ(true, gg_dest_B00B_1362)
                                            else
                                                if udg_Target == gg_unit_h006_0073 then
                                                    RemoveDestructable(gg_dest_B003_2932)
                                                    ShowDestructableBJ(true, gg_dest_B00B_1361)
                                                else
                                                    if udg_Target == gg_unit_h006_0067 then
                                                        RemoveDestructable(gg_dest_B003_2930)
                                                        ShowDestructableBJ(true, gg_dest_B00B_1360)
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
    else
        DisplayTimedTextToForce(GetPlayersAll(), 1.00, "TRIGSTR_4009")
    endif
    if udg_Tutorial[2] then
        udg_Tutorial[2] = false
        udg_Tutorial[3] = true
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4801", gg_snd_9F, "TRIGSTR_4802", bj_TIMETYPE_ADD, 0.00, true)
    endif
endfunction

function InitTrig_Abilities_Study
    gg_trg_Abilities_Study = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Study, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Study, Condition(function Trig_Abilities_Study_Conditions))
    TriggerAddAction(gg_trg_Abilities_Study, function Trig_Abilities_Study_Actions)
endfunction
