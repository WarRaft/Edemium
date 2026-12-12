trigger gg_trg_Quest_Progress = null

function Trig_Quest_Progress_Actions
    udg_QG_Count[udg_QG_ObjectiveState[1]] = udg_QG_Count[udg_QG_ObjectiveState[1]] + 3
    udg_QG_Count[udg_QG_ObjectiveState[2]] = udg_QG_Count[udg_QG_ObjectiveState[2]] + 3
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
endfunction

function InitTrig_Quest_Progress
    gg_trg_Quest_Progress = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Quest_Progress, Player(0), "-", true)
    TriggerAddAction(gg_trg_Quest_Progress, function Trig_Quest_Progress_Actions)
endfunction
