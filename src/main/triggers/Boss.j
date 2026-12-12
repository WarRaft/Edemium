trigger gg_trg_Boss = null

function Trig_Boss_Actions
    udg_Difficulty_Unlocked[1] = true
    SuspendHeroXPBJ(true, gg_unit_H000_0004)
    if GetEventPlayerChatString() == "boss1" then
        SetHeroLevelBJ(gg_unit_H000_0004, 10, false)
        AdjustPlayerStateBJ(100, Player(0), PLAYER_STATE_RESOURCE_GOLD)
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
    else
        if GetEventPlayerChatString() == "boss2" then
            udg_EM_Boss[1] = true
            udg_EM_Generate = 2
            SetHeroLevelBJ(gg_unit_H000_0004, 20, false)
            AdjustPlayerStateBJ(200, Player(0), PLAYER_STATE_RESOURCE_GOLD)
            ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ConditionalTriggerExecute(gg_trg_Map_Generate)
        else
            if GetEventPlayerChatString() == "boss3" then
                udg_EM_Boss[1] = true
                udg_EM_Boss[2] = true
                udg_EM_Generate = 3
                SetHeroLevelBJ(gg_unit_H000_0004, 40, false)
                AdjustPlayerStateBJ(300, Player(0), PLAYER_STATE_RESOURCE_GOLD)
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            else
                udg_EM_Boss[1] = true
                udg_EM_Boss[2] = true
                udg_EM_Boss[3] = true
                udg_EM_Generate = 4
                SetHeroLevelBJ(gg_unit_H000_0004, 60, false)
                AdjustPlayerStateBJ(500, Player(0), PLAYER_STATE_RESOURCE_GOLD)
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            endif
        endif
    endif
    ConditionalTriggerExecute(gg_trg_Attributes_Multiboard)
    AdjustPlayerStateBJ(50, Player(0), PLAYER_STATE_RESOURCE_LUMBER)
    SuspendHeroXPBJ(false, gg_unit_H000_0004)
endfunction

function InitTrig_Boss
    gg_trg_Boss = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss1", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss2", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss3", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss4", true)
    TriggerAddAction(gg_trg_Boss, function Trig_Boss_Actions)
endfunction
