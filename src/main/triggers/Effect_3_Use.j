trigger gg_trg_Effect_3_Use = null

function Trig_Effect_3_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130334B
endfunction

function Trig_Effect_3_Use_Actions
    UnitRemoveAbility(udg_Arct, 0x4130334B)
    udg_Point = GetUnitLoc(udg_Arct)
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbility(bj_lastCreatedUnit, 0x41303338)
    SetUnitAbilityLevel(bj_lastCreatedUnit, 0x41303338, udg_AS_AbilityLVL[3])
    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
    IssueTargetOrder( bj_lastCreatedUnit, "invisibility", udg_Arct )
    AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl")
    DestroyEffect(bj_lastCreatedEffect)
endfunction

function InitTrig_Effect_3_Use
    gg_trg_Effect_3_Use = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(gg_trg_Effect_3_Use, Player(0), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
    TriggerAddCondition(gg_trg_Effect_3_Use, Condition(function Trig_Effect_3_Use_Conditions))
    TriggerAddAction(gg_trg_Effect_3_Use, function Trig_Effect_3_Use_Actions)
endfunction
