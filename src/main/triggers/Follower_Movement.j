trigger gg_trg_Follower_Movement = null

function Trig_Follower_Movement_Func001A
    if CountUnitsInGroup(udg_FollowersGroup) > 0 then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = GetUnitLoc(GetEnumUnit())
        if DistanceBetweenPoints(udg_Point, udg_Point2) >= 400.00 then
            RemoveLocation(udg_Point2)
            udg_Point2 = OffsetLocation(udg_Point, GetRandomReal(120.00, 150.00), GetRandomReal(50.00, 100.00))
            IssuePointOrderLoc(GetEnumUnit(), "attack", udg_Point2)
        endif
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
endfunction

function Trig_Follower_Movement_Actions
    ForGroupBJ(udg_FollowersGroup, function Trig_Follower_Movement_Func001A)
endfunction

function InitTrig_Follower_Movement
    gg_trg_Follower_Movement = CreateTrigger()
    DisableTrigger(gg_trg_Follower_Movement)
    TriggerRegisterTimerEventPeriodic(gg_trg_Follower_Movement, 1.00)
    TriggerAddAction(gg_trg_Follower_Movement, function Trig_Follower_Movement_Actions)
endfunction
