trigger gg_trg_Follower_Dies = null

function Trig_Follower_Dies_Conditions returns boolean
    return IsUnitInGroup(GetTriggerUnit(), udg_FollowersGroup)
endfunction

function Trig_Follower_Dies_Actions
    GroupRemoveUnitSimple(GetTriggerUnit(), udg_FollowersGroup)
endfunction

function InitTrig_Follower_Dies
    gg_trg_Follower_Dies = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Follower_Dies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Follower_Dies, Condition(function Trig_Follower_Dies_Conditions))
    TriggerAddAction(gg_trg_Follower_Dies, function Trig_Follower_Dies_Actions)
endfunction
