string array udg_IG_ItemAtt
string udg_IG_ItemCode
integer udg_IG_ItemRandom = 0
trigger gg_trg_IG_Generate = null

function Trig_IG_Generate_Actions
    if udg_IG_ItemQuality == 1 then
        udg_IG_ItemRandom = GetRandomInt(1, 4)
        CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
        if udg_IG_ItemRandom == 3 then
            bj_forLoopBIndex = 1
            bj_forLoopBIndexEnd = 9
            loop
                exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                udg_IG_ItemAtt[GetForLoopIndexB()] = "1"
                bj_forLoopBIndex = bj_forLoopBIndex + 1
            endloop
            udg_IG_ItemAtt[GetRandomInt(1, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
            if GetRandomInt(1, 10) <= 4 then
                udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
            endif
        else
            bj_forLoopAIndex = 2
            bj_forLoopAIndexEnd = 4
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
            udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
            udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
            if udg_IG_ItemRandom != 4 then
                if GetRandomInt(1, 10) <= 3 then
                    udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                else
                    udg_IG_ItemAtt[6] = "1"
                endif
            else
                if GetRandomInt(1, 10) <= 4 then
                    udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                else
                    udg_IG_ItemAtt[6] = "1"
                endif
            endif
        endif
    else
        if udg_IG_ItemQuality == 2 then
            udg_IG_ItemRandom = GetRandomInt(5, 8)
            CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
            if udg_IG_ItemRandom != 7 then
                udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
                udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
                udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
                if udg_IG_ItemRandom != 8 then
                    if GetRandomInt(1, 10) <= 3 then
                        if GetHeroLevel(udg_Arct) >= 25 then
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 6))
                        else
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                        endif
                    else
                        udg_IG_ItemAtt[6] = "1"
                    endif
                else
                    if GetRandomInt(1, 10) <= 4 then
                        udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                    else
                        udg_IG_ItemAtt[6] = "1"
                    endif
                endif
                bj_forLoopAIndex = 2
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_IG_ItemAtt[GetRandomInt(2, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
            else
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 9
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_IG_ItemAtt[GetRandomInt(1, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                udg_IG_ItemAtt[GetRandomInt(5, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                if GetRandomInt(1, 10) <= 4 then
                    udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
                endif
            endif
        else
            if udg_IG_ItemQuality == 3 then
                udg_IG_ItemRandom = GetRandomInt(9, 12)
                CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
                if udg_IG_ItemRandom != 11 then
                    udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
                    udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
                    udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
                    if udg_IG_ItemRandom != 12 then
                        if GetRandomInt(1, 10) <= 3 then
                            if GetHeroLevel(udg_Arct) >= 15 then
                                udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 6))
                            else
                                udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                            endif
                        else
                            udg_IG_ItemAtt[6] = "1"
                        endif
                    else
                        if GetRandomInt(1, 10) <= 4 then
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                        else
                            udg_IG_ItemAtt[6] = "1"
                        endif
                    endif
                    bj_forLoopAIndex = 2
                    bj_forLoopAIndexEnd = 4
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_IG_ItemAtt[GetForLoopIndexA()] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    udg_IG_ItemAtt[GetRandomInt(2, 4)] = "1"
                else
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 9
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    udg_IG_ItemAtt[GetRandomInt(1, 2)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(3, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(5, 6)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(7, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    if GetRandomInt(1, 10) <= 4 then
                        udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_IG_Point)
    udg_IG_ItemCode = udg_IG_ItemAtt[1] + udg_IG_ItemAtt[2] + udg_IG_ItemAtt[3] + udg_IG_ItemAtt[4] + udg_IG_ItemAtt[5] + udg_IG_ItemAtt[6] + udg_IG_ItemAtt[7] + udg_IG_ItemAtt[8] + udg_IG_ItemAtt[9]
    SetItemUserData(GetLastCreatedItem(), S2I(udg_IG_ItemCode))
endfunction

function InitTrig_IG_Generate
    gg_trg_IG_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_IG_Generate, function Trig_IG_Generate_Actions)
endfunction
