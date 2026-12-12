trigger gg_trg_Chest_Unlock_Button = null

function Trig_Chest_Unlock_Button_Actions
    if GetClickedButton() == udg_ChestButtonEnergy then
        if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) >= I2R(udg_ChestEnergy) then
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - I2R(udg_ChestEnergy))
            if GetRandomInt(1, 10) <= 8 then
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5257", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
                SetTextTagPermanent(bj_lastCreatedTextTag, false)
                SetTextTagLifespan(bj_lastCreatedTextTag, 3.00)
                SetTextTagFadepoint(bj_lastCreatedTextTag, 2.50)
            endif
        else
            CreateTextTagUnitBJ("TRIGSTR_5253", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
            SetTextTagPermanent(bj_lastCreatedTextTag, false)
            SetTextTagLifespan(bj_lastCreatedTextTag, 3.00)
            SetTextTagFadepoint(bj_lastCreatedTextTag, 2.50)
        endif
    else
        if GetClickedButton() == udg_ChestButtonKey then
            if GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) > 0 then
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5265", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
                SetTextTagPermanent(bj_lastCreatedTextTag, false)
                SetTextTagLifespan(bj_lastCreatedTextTag, 3.00)
                SetTextTagFadepoint(bj_lastCreatedTextTag, 2.50)
            endif
        endif
    endif
    DialogDisplay(Player(0), udg_ChestDialog, false)
endfunction

function InitTrig_Chest_Unlock_Button
    gg_trg_Chest_Unlock_Button = CreateTrigger()
    TriggerRegisterDialogEvent(gg_trg_Chest_Unlock_Button, udg_ChestDialog)
    TriggerAddAction(gg_trg_Chest_Unlock_Button, function Trig_Chest_Unlock_Button_Actions)
endfunction
