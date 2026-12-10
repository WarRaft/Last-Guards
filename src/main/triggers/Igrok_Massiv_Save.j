trigger gg_trg_Igrok_Massiv_Save = null

function Trig_Igrok_Massiv_Save_Func006002
    SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_FOOD_CAP, 1)
endfunction

function Trig_Igrok_Massiv_Save_Actions
    RemoveAllGuardPositions(Player(9))
    RemoveAllGuardPositions(Player($A))
    RemoveAllGuardPositions(Player($B))
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if GetPlayerSlotState(Player(-1 + bj_forLoopAIndex)) == PLAYER_SLOT_STATE_PLAYING and GetPlayerController(Player(-1 + bj_forLoopAIndex)) != MAP_CONTROL_COMPUTER then
            udg_Igraet_Igrok[bj_forLoopAIndex] = true
            ForceAddPlayer(udg_IGRAET, Player(-1 + bj_forLoopAIndex))
        else
            udg_Igraet_Igrok[bj_forLoopAIndex] = false
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ForForce(udg_IGRAET, function Trig_Igrok_Massiv_Save_Func006002)
    if CountPlayersInForceBJ(udg_IGRAET) <= 0 then
        DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "Игра одному пока что запрещена!!!")
        CustomVictoryBJ(ForcePickRandomPlayer(udg_IGRAET), true, false)
    endif
endfunction

function InitTrig_Igrok_Massiv_Save
    gg_trg_Igrok_Massiv_Save = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Igrok_Massiv_Save, .0)
    TriggerAddAction(gg_trg_Igrok_Massiv_Save, function Trig_Igrok_Massiv_Save_Actions)
endfunction
