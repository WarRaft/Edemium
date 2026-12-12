trigger gg_trg_QG_Completion_Check = null

function Trig_QG_Completion_Check_Actions
    if udg_QG_Count[udg_QG_ObjectiveState[1]] >= udg_QG_ObjectiveStateMax[1] and udg_QG_Count[udg_QG_ObjectiveState[2]] >= udg_QG_ObjectiveStateMax[2] then
        DestroyQuestBJ(GetLastCreatedQuestBJ())
        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6809")
        udg_EX_Rate = udg_EX_Rate + 0.10
        udg_QG_QuestCompleted = udg_QG_QuestCompleted + 1
        ConditionalTriggerExecute(gg_trg_QG_Generate)
    endif
endfunction

function InitTrig_QG_Completion_Check
    gg_trg_QG_Completion_Check = CreateTrigger()
    DisableTrigger(gg_trg_QG_Completion_Check)
    TriggerRegisterTimerEventPeriodic(gg_trg_QG_Completion_Check, 1.00)
    TriggerAddAction(gg_trg_QG_Completion_Check, function Trig_QG_Completion_Check_Actions)
endfunction
