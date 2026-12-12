trigger gg_trg_IG_Text = null


function Trig_IG_Text_Actions
    if not udg_IG_InfoBool then
        udg_IG_InfoItem = GetManipulatedItem()
    else
        udg_IG_InfoBool = false
    endif
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    udg_IG_ItemValue[1] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 1, 1))
    udg_IG_ItemValue[2] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 2, 2))
    udg_IG_ItemValue[3] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 3, 3))
    udg_IG_ItemValue[4] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 4, 4))
    udg_IG_ItemValue[6] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 6, 6))
    if GetItemLevel(udg_IG_InfoItem) == 4 then
        udg_IG_ItemValue[5] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 5, 5))
        udg_IG_ItemValue[7] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 7, 7))
        udg_IG_ItemValue[8] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 8, 8))
        udg_IG_ItemValue[9] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 9, 9))
        if udg_IG_ItemValue[1] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Стойкость +" + I2S(udg_IG_ItemValue[1]))
        endif
        if udg_IG_ItemValue[2] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Ловкость +" + I2S(udg_IG_ItemValue[2]))
        endif
        if udg_IG_ItemValue[3] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Мудрость +" + I2S(udg_IG_ItemValue[3]))
        endif
        if udg_IG_ItemValue[4] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Шанс блока +" + (I2S(udg_IG_ItemValue[4]) + "%"))
        endif
        if udg_IG_ItemValue[5] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Шанс разгрома +" + (I2S(udg_IG_ItemValue[5]) + "%"))
        endif
        if udg_IG_ItemValue[6] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Здоровье +" + I2S(udg_IG_ItemValue[6] * 30))
        endif
        if udg_IG_ItemValue[7] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Энергия +" + I2S(udg_IG_ItemValue[7] * 10))
        endif
        if udg_IG_ItemValue[8] > 1 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Регенерация здоровья +" + I2S(udg_IG_ItemValue[8]))
        endif
        if udg_IG_ItemValue[9] > 1 then
            if udg_IG_ItemValue[9] == 2 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6758")
            else
                if udg_IG_ItemValue[9] == 3 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6765")
                else
                    if udg_IG_ItemValue[9] == 4 then
                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6783")
                    else
                        if udg_IG_ItemValue[9] == 5 then
                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6784")
                        else
                            if udg_IG_ItemValue[9] == 6 then
                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6785")
                            else
                                if udg_IG_ItemValue[9] == 7 then
                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6786")
                                else
                                    if udg_IG_ItemValue[9] == 8 then
                                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6787")
                                    else
                                        if udg_IG_ItemValue[9] == 9 then
                                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6788")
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
        if GetItemLevel(udg_IG_InfoItem) == 1 or GetItemLevel(udg_IG_InfoItem) == 2 then
            if udg_IG_ItemValue[1] > 1 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Атака +" + I2S(udg_IG_ItemValue[1] * 2))
            endif
            if udg_IG_ItemValue[2] > 1 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Шанс разгрома +" + (I2S(udg_IG_ItemValue[2]) + "%"))
            endif
            if udg_IG_ItemValue[3] > 1 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Скорость атаки +" + (I2S(udg_IG_ItemValue[3] * 3) + "%"))
            endif
            if udg_IG_ItemValue[4] > 1 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Ловкость +" + I2S(udg_IG_ItemValue[4]))
            endif
            if udg_IG_ItemValue[6] == 2 then
                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5180")
            else
                if udg_IG_ItemValue[6] == 3 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5181")
                else
                    if udg_IG_ItemValue[6] == 4 then
                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5185")
                    else
                        if udg_IG_ItemValue[6] == 5 then
                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5182")
                        else
                            if udg_IG_ItemValue[6] == 6 then
                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_5184")
                            endif
                        endif
                    endif
                endif
            endif
        else
            if GetItemLevel(udg_IG_InfoItem) == 3 then
                if udg_IG_ItemValue[1] > 1 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Броня +" + I2S(udg_IG_ItemValue[1] * 2))
                endif
                if udg_IG_ItemValue[2] > 1 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Шанс блока +" + (I2S(udg_IG_ItemValue[2]) + "%"))
                endif
                if udg_IG_ItemValue[3] > 1 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Здоровье +" + I2S(udg_IG_ItemValue[3] * 30))
                endif
                if udg_IG_ItemValue[4] > 1 then
                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Стойкость +" + I2S(udg_IG_ItemValue[4]))
                endif
                if udg_IG_ItemValue[6] > 1 then
                    if udg_IG_ItemValue[6] == 2 then
                        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6745")
                    else
                        if udg_IG_ItemValue[6] == 3 then
                            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6752")
                        else
                            if udg_IG_ItemValue[6] == 4 then
                                DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6753")
                            else
                                if udg_IG_ItemValue[6] == 5 then
                                    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "TRIGSTR_6764")
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_IG_Text
    gg_trg_IG_Text = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_IG_Text, gg_unit_H000_0004, EVENT_UNIT_USE_ITEM)
    TriggerAddCondition(gg_trg_IG_Text, Condition(function IsManipulatedItemCharged))
    TriggerAddAction(gg_trg_IG_Text, function Trig_IG_Text_Actions)
endfunction
