trigger gg_trg_Boss_Units_Remove = null






function Trig_Boss_Units_Remove_Actions
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_2_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(1))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
endfunction

function InitTrig_Boss_Units_Remove
    gg_trg_Boss_Units_Remove = CreateTrigger()
    TriggerAddAction(gg_trg_Boss_Units_Remove, function Trig_Boss_Units_Remove_Actions)
endfunction
