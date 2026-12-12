trigger gg_trg_Edemium_Portals_Cooldown = null

function Trig_Edemium_Portals_Cooldown_Actions
    EnableTrigger(gg_trg_Edemium_Portals)
endfunction

function InitTrig_Edemium_Portals_Cooldown
    gg_trg_Edemium_Portals_Cooldown = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Edemium_Portals_Cooldown, udg_D_TimerPortals)
    TriggerAddAction(gg_trg_Edemium_Portals_Cooldown, function Trig_Edemium_Portals_Cooldown_Actions)
endfunction
