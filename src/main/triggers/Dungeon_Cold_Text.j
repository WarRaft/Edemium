trigger gg_trg_Dungeon_Cold_Text = null

function Trig_Dungeon_Cold_Text_Actions
    if udg_DungeonColdLevel == 1 then
        SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6662", 11.00)
    else
        if udg_DungeonColdLevel == 2 then
            SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6663", 11.00)
        else
            if udg_DungeonColdLevel == 3 then
                SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6664", 11.00)
            else
                SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6665", 11.00)
            endif
        endif
    endif
    SetTextTagPosUnitBJ(udg_DungeonColdText, udg_Arct, 0.00)
endfunction

function InitTrig_Dungeon_Cold_Text
    gg_trg_Dungeon_Cold_Text = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold_Text)
    TriggerRegisterTimerEventPeriodic(gg_trg_Dungeon_Cold_Text, 0.03)
    TriggerAddAction(gg_trg_Dungeon_Cold_Text, function Trig_Dungeon_Cold_Text_Actions)
endfunction
