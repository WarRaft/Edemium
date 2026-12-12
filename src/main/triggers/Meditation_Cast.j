trigger gg_trg_Meditation_Cast = null

function Trig_Meditation_Cast_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303147
endfunction

function Trig_Meditation_Cast_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) == 0.00 then
        CreateTextTagUnitBJ("TRIGSTR_6360", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
    else
        udg_MeditationPower = GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        if not IsTriggerEnabled(gg_trg_Combo_Ability_Use) then
            udg_MeditationLogic = true
            AddUnitAnimationPropertiesBJ(true, "gold", gg_unit_H000_0004)
            SetUnitMoveSpeed(GetTriggerUnit(), 0.00)
            SetUnitTurnSpeedBJ(GetTriggerUnit(), 0.00)
            AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl")
            udg_MeditationEffect = GetLastCreatedEffectBJ()
            udg_SprintLogic = false
            DisableTrigger(gg_trg_Sprint_Energy)
            EnableTrigger(gg_trg_Meditation_Heal)
            EnableTrigger(gg_trg_Meditation_Turn_Off)
            SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
            SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
            DisableTrigger(gg_trg_Camera_Hero)
            DisableTrigger(gg_trg_Camera_Angle_Increase)
            DisableTrigger(gg_trg_Camera_Angle_Decrease)
            DisableTrigger(gg_trg_Camera_Increase)
            DisableTrigger(gg_trg_Camera_Decrease)
            udg_Point = GetUnitLoc(udg_Arct)
            PanCameraToTimedLocForPlayer(Player(0), udg_Point, 0)
            RemoveLocation(udg_Point)
        else
            CreateTextTagUnitBJ("TRIGSTR_6359", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
        endif
    endif
endfunction

function InitTrig_Meditation_Cast
    gg_trg_Meditation_Cast = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Meditation_Cast, gg_unit_H000_0004, EVENT_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Meditation_Cast, Condition(function Trig_Meditation_Cast_Conditions))
    TriggerAddAction(gg_trg_Meditation_Cast, function Trig_Meditation_Cast_Actions)
endfunction
