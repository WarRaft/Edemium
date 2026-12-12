trigger gg_trg_Escape_Initiate = null

function Trig_Escape_Initiate_Conditions returns boolean
    return GetTriggerUnit() == udg_Arct
endfunction

function Trig_Escape_Initiate_Actions
    udg_D_Point1 = GetUnitLoc(udg_D_Exit)
    CreateNUnitsAtLocFacingLocBJ(1, 0x6E303042, Player(11), udg_D_Point1, GetUnitLoc(GetTriggerUnit()))
    udg_D_Guardian = GetLastCreatedUnit()
    PlaySoundAtPointBJ(gg_snd_HPitLordYes3, 100, udg_D_Point1, 0)
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Exit)
    SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    AddSpecialEffectTargetUnitBJ("origin", udg_D_Guardian, "Abilities\\Spells\\Other\\HowlOfTerror\\HowlCaster.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Escape_Initiate
    gg_trg_Escape_Initiate = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Initiate)
    TriggerRegisterUnitInRangeSimple(gg_trg_Escape_Initiate, 256.00, gg_unit_h00N_0045)
    TriggerAddCondition(gg_trg_Escape_Initiate, Condition(function Trig_Escape_Initiate_Conditions))
    TriggerAddAction(gg_trg_Escape_Initiate, function Trig_Escape_Initiate_Actions)
endfunction
