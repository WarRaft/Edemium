trigger gg_trg_Chest_Unlock_Button = null

function Trig_Chest_Unlock_Button_Actions
    if GetClickedButtonBJ() == udg_ChestButtonEnergy then
        if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) >= I2R(udg_ChestEnergy) then
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - I2R(udg_ChestEnergy))
            if GetRandomInt(1, 10) <= 8 then
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5257", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
            endif
        else
            CreateTextTagUnitBJ("TRIGSTR_5253", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
        endif
    else
        if GetClickedButtonBJ() == udg_ChestButtonKey then
            if GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) > 0 then
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5265", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
            endif
        endif
    endif
    DialogDisplayBJ(false, udg_ChestDialog, Player(0))
endfunction

function InitTrig_Chest_Unlock_Button
    gg_trg_Chest_Unlock_Button = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Chest_Unlock_Button, udg_ChestDialog)
    TriggerAddAction(gg_trg_Chest_Unlock_Button, function Trig_Chest_Unlock_Button_Actions)
endfunction
