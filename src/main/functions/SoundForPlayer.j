function SoundForPlayer takes player ForPlayer, integer number
    if GetLocalPlayer() == ForPlayer then
        StartSound(udg_Game_Sound[number])
    endif
endfunction
