trigger gg_trg_QG_Generate = null

function Trig_QG_Generate_Actions
    udg_RandomNumber = GetRandomInt(1, 4)
    if udg_RandomNumber == 1 then
        udg_QG_Count[1] = 0
        udg_RandomNumber = GetRandomInt(40, 80)
        udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
        udg_QG_ObjectiveState[1] = 1
        udg_QG_CountMax[1] = udg_RandomNumber
        udg_QG_ObjectiveName[1] = "Убито монстров "
        udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
    else
        if udg_RandomNumber == 2 then
            udg_QG_Count[2] = 0
            udg_RandomNumber = GetRandomInt(1, 2)
            udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
            udg_QG_ObjectiveState[1] = 2
            udg_QG_CountMax[2] = udg_RandomNumber
            udg_QG_ObjectiveName[1] = "Пройдено подземелий "
            udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
        else
            if udg_RandomNumber == 3 then
                udg_QG_Count[3] = 0
                udg_RandomNumber = GetRandomInt(2, 4)
                udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
                udg_QG_ObjectiveState[1] = 3
                udg_QG_CountMax[3] = udg_RandomNumber
                udg_QG_ObjectiveName[1] = "Пройдено арен Эдемора "
                udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
            else
                if udg_RandomNumber == 4 then
                    udg_QG_Count[4] = 0
                    udg_RandomNumber = GetRandomInt(2, 6)
                    udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
                    udg_QG_ObjectiveState[1] = 4
                    udg_QG_CountMax[4] = udg_RandomNumber
                    udg_QG_ObjectiveName[1] = "Открыто сундуков "
                    udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
                endif
            endif
        endif
    endif
    udg_RandomNumber = GetRandomInt(1, 4)
    if udg_RandomNumber == 1 then
        udg_QG_Count[5] = 0
        udg_RandomNumber = GetRandomInt(1, 2)
        udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
        udg_QG_ObjectiveState[2] = 5
        udg_QG_CountMax[5] = udg_RandomNumber
        udg_QG_ObjectiveName[2] = "Убито боссов "
        udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
    else
        if udg_RandomNumber == 2 then
            udg_QG_Count[6] = 0
            udg_RandomNumber = GetRandomInt(5, 10)
            udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
            udg_QG_ObjectiveState[2] = 6
            udg_QG_CountMax[6] = udg_RandomNumber
            udg_QG_ObjectiveName[2] = "Распылено предметов "
            udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
        else
            if udg_RandomNumber == 3 then
                udg_QG_Count[7] = 0
                udg_RandomNumber = GetRandomInt(40, 80)
                udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
                udg_QG_ObjectiveState[2] = 7
                udg_QG_CountMax[7] = udg_RandomNumber
                udg_QG_ObjectiveName[2] = "Применено навыков "
                udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
            else
                if udg_RandomNumber == 4 then
                    udg_QG_Count[8] = 0
                    udg_RandomNumber = GetRandomInt(2, 4)
                    udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
                    udg_QG_ObjectiveState[2] = 8
                    udg_QG_CountMax[8] = udg_RandomNumber
                    udg_QG_ObjectiveName[2] = "Изучено секретов "
                    udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
                endif
            endif
        endif
    endif
    PlaySoundBJ(gg_snd_NewQuest)
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6810", "Текущий коэффициент получения опыта и Света: |cFF00FF00" + R2SW(udg_EX_Rate, 1, 1), "ReplaceableTextures\\CommandButtons\\BTNArcturus.blp")
    CreateQuestItemBJ(GetLastCreatedQuestBJ(), udg_QG_Objective[1])
    udg_QG_Requirement[1] = GetLastCreatedQuestItemBJ()
    CreateQuestItemBJ(GetLastCreatedQuestBJ(), udg_QG_Objective[2])
    udg_QG_Requirement[2] = GetLastCreatedQuestItemBJ()
    DisplayTimedTextToForce(GetPlayersAll(), 10.00, udg_QG_Objective[1])
    DisplayTimedTextToForce(GetPlayersAll(), 10.00, udg_QG_Objective[2])
    EnableTrigger(gg_trg_QG_Completion_Check)
endfunction

function InitTrig_QG_Generate
    gg_trg_QG_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_QG_Generate, function Trig_QG_Generate_Actions)
endfunction
