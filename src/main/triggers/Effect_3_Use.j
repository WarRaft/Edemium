trigger gg_trg_Effect_3_Use = null

function Trig_Effect_3_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130334B
endfunction

function Trig_Effect_3_Use_Actions
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    udg_Point = GetUnitLoc(udg_Arct)
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbilityBJ(0x41303338, GetLastCreatedUnit())
    SetUnitAbilityLevelSwapped(0x41303338, GetLastCreatedUnit(), udg_AS_AbilityLVL[3])
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    IssueTargetOrderBJ(GetLastCreatedUnit(), "invisibility", udg_Arct)
    AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction

function InitTrig_Effect_3_Use
    gg_trg_Effect_3_Use = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Effect_3_Use, Player(0), EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Effect_3_Use, Condition(function Trig_Effect_3_Use_Conditions))
    TriggerAddAction(gg_trg_Effect_3_Use, function Trig_Effect_3_Use_Actions)
endfunction
