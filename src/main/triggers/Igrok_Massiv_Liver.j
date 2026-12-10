trigger gg_trg_Igrok_Massiv_Liver = null

function Trig_Igrok_Massiv_Liver_Func004A
    if IsUnitType(GetEnumUnit(), UNIT_TYPE_HERO) != null then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 6
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            RemoveItem(UnitItemInSlotBJ(GetEnumUnit(), bj_forLoopAIndex))
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    KillUnit(GetEnumUnit())
    RemoveUnit(GetEnumUnit())
endfunction

function Trig_Igrok_Massiv_Liver_Actions
    udg_Igraet_Igrok[1 + GetPlayerId(GetTriggerPlayer())] = false
    ForceRemovePlayer(udg_IGRAET, GetTriggerPlayer())
    ForGroupBJ(GetUnitsOfPlayerAll(GetTriggerPlayer()), function Trig_Igrok_Massiv_Liver_Func004A)
    udg_herounit[1 + GetPlayerId(GetTriggerPlayer())] = null
    DestroyEffect(udg_Rune_On_Base_Effect[CountPlayersInForceBJ(udg_IGRAET) + 1])
    RemoveUnit(udg_Rune_On_Base_Dummy[CountPlayersInForceBJ(udg_IGRAET) + 1])
    udg_Rune_On_Base_Dummy[CountPlayersInForceBJ(udg_IGRAET) + 1] = null
    udg_ColorString[1 + GetPlayerId(GetTriggerPlayer())] = "|cFF969696"
    MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_PlayerNumberInMB[1 + GetPlayerId(GetTriggerPlayer())], "|cFF969696" + (GetPlayerName(GetTriggerPlayer()) + "|r"))
    if udg_Is_Fast_Wave_Start_On_Off then
        if udg_Is_Player_Fast_Wave_Start[1 + GetPlayerId(GetTriggerPlayer())] then
            udg_Count_Players_Fast_Wave_Start = udg_Count_Players_Fast_Wave_Start - 1
            udg_Is_Player_Fast_Wave_Start[1 + GetPlayerId(GetTriggerPlayer())] = false
        endif
        if udg_Count_Players_Fast_Wave_Start >= CountPlayersInForceBJ(udg_IGRAET) then
            StartTimerBJ(udg_Timer_Nomera_Volni, false, 1.)
        endif
    endif
    if GetRandomInt(1, 2) == 1 then
        if GetRandomInt(1, 2) == 1 then
            DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_ColorString[1 + GetPlayerId(GetTriggerPlayer())] + (GetPlayerName(GetTriggerPlayer()) + "|r по непонятным причинам решил ливнуть!"))
        else
            DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_ColorString[1 + GetPlayerId(GetTriggerPlayer())] + (GetPlayerName(GetTriggerPlayer()) + "|r вышел из игры! Ну почему всегда найдется тот, кто запорет всю игру?!"))
        endif
    else
        if GetRandomInt(1, 2) == 1 then
            DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_ColorString[1 + GetPlayerId(GetTriggerPlayer())] + (GetPlayerName(GetTriggerPlayer()) + "|r сбежал с поля боя...Чтож‚ придется подолжать без него!"))
        else
            DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_ColorString[1 + GetPlayerId(GetTriggerPlayer())] + (GetPlayerName(GetTriggerPlayer()) + "|r специально (а может случайно?) покинул игру!"))
        endif
    endif
endfunction

function InitTrig_Igrok_Massiv_Liver
    gg_trg_Igrok_Massiv_Liver = CreateTrigger()
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(0))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(1))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(2))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(3))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(4))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(5))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(6))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(7))
    TriggerRegisterPlayerEventLeave(gg_trg_Igrok_Massiv_Liver, Player(8))
    TriggerAddAction(gg_trg_Igrok_Massiv_Liver, function Trig_Igrok_Massiv_Liver_Actions)
endfunction
