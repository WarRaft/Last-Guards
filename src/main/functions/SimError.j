sound udg_SimError = null

function SimError takes player ForPlayer, string msg
    if udg_SimError == null then
        udg_SimError = CreateSoundFromLabel("InterfaceError", false, false, false, $A, $A)
    endif
    if GetLocalPlayer() == ForPlayer then
        ClearTextMessages()
        DisplayTimedTextToPlayer(ForPlayer, .52, -1., 3., "|cffffcc00" + msg + "|r")
        StartSound(udg_SimError)
    endif
endfunction
