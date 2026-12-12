trigger gg_trg_Tutorial_Initialisation = null

function Trig_Tutorial_Initialisation_Actions
    udg_Tutorial[4] = true
    udg_Tutorial[5] = true
    udg_TutorialHint[1] = true
    udg_TutorialHintsOn = true
    EnableTrigger(gg_trg_Escape_Dialog)
    EnableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Item_Pickup)
    DisableTrigger(gg_trg_Damage_Effects)
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Enter)
    SuspendHeroXPBJ(false, udg_Arct)
    SetUnitPositionLoc(udg_Arct, GetRectCenter(gg_rct_Artefactorium_Enter))
    RemoveLocation(udg_Point)
    udg_Camera = gg_cam_Camera_Artefactorium
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    udg_Training = true
    udg_Artefactorium = true
    udg_Tutorial[1] = true
    udg_Tutorial[2] = true
    udg_Tutorial[3] = false
    udg_Tutorial[4] = true
    udg_Tutorial[5] = true
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Tutorial_Initialisation
    gg_trg_Tutorial_Initialisation = CreateTrigger()
    TriggerAddAction(gg_trg_Tutorial_Initialisation, function Trig_Tutorial_Initialisation_Actions)
endfunction
