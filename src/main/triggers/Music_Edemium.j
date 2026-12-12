trigger gg_trg_Music_Edemium = null

function Trig_Music_Edemium_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    udg_RandomNumber = GetRandomInt(1, 4)
    if udg_RandomNumber == 1 then
        PlayMusic("/Edemium/MusicEdemium1.mp3")
    else
        if udg_RandomNumber == 2 then
            PlayMusic("/Edemium/MusicEdemium2.mp3")
        else
            if udg_RandomNumber == 3 then
                PlayMusic("/Edemium/MusicEdemium3.mp3")
            else
                PlayMusic("/Edemium/MusicEdemium4.mp3")
            endif
        endif
    endif
endfunction

function InitTrig_Music_Edemium
    gg_trg_Music_Edemium = CreateTrigger()
    TriggerAddAction(gg_trg_Music_Edemium, function Trig_Music_Edemium_Actions)
endfunction
