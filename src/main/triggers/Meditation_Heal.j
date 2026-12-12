trigger gg_trg_Meditation_Heal = null

function Trig_Meditation_Heal_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > 0.00 then
        if GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) != GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) then
            if GetRandomInt(1, 100) <= GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true) then
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + I2R(udg_MeditationPower) * 3.00)
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                CreateTextTagUnitBJ("+" + I2S(udg_MeditationPower * 3), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
            else
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + I2R(udg_MeditationPower))
                CreateTextTagUnitBJ("+" + I2S(udg_MeditationPower), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
            endif
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 1.50)
        endif
    else
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
        SetUnitMoveSpeed(gg_unit_H000_0004, GetUnitDefaultMoveSpeed(gg_unit_H000_0004))
        SetUnitTurnSpeedBJ(gg_unit_H000_0004, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
        SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
        EnableTrigger(gg_trg_Camera_Hero)
        EnableTrigger(gg_trg_Camera_Angle_Increase)
        EnableTrigger(gg_trg_Camera_Angle_Decrease)
        EnableTrigger(gg_trg_Camera_Increase)
        EnableTrigger(gg_trg_Camera_Decrease)
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Meditation_Heal
    gg_trg_Meditation_Heal = CreateTrigger()
    DisableTrigger(gg_trg_Meditation_Heal)
    TriggerRegisterTimerEventPeriodic(gg_trg_Meditation_Heal, 1.00)
    TriggerAddAction(gg_trg_Meditation_Heal, function Trig_Meditation_Heal_Actions)
endfunction
