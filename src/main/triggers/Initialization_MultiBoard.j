trigger gg_trg_Initialization_MultiBoard = null

function Trig_Initialization_MultiBoard_Func029A
    MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[1 + GetPlayerId(GetEnumPlayer())] + (GetPlayerName(GetEnumPlayer()) + "|r"))
    MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[20] + "0|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 4, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[21] + "0|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 5, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[24] + "0|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 6, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[22] + "0|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 7, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[23] + "0|r")
endfunction

function Trig_Initialization_MultiBoard_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if GetPlayerSlotState(Player(-1 + bj_forLoopAIndex)) == PLAYER_SLOT_STATE_PLAYING then
            ForceAddPlayer(udg_Players_Ally_Group, Player(-1 + bj_forLoopAIndex))
            udg_CountPlayers = udg_CountPlayers + 1
            udg_PlayerNumberInMB[1 + GetPlayerId(Player(-1 + bj_forLoopAIndex))] = udg_CountPlayers + 1
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    CreateMultiboardBJ(7, udg_CountPlayers + 3, "Последние Стражи")
    udg_MultiBoard = bj_lastCreatedMultiboard
    MultiboardSetItemValueBJ(udg_MultiBoard, 1, 1, "")
    MultiboardSetItemStyleBJ(udg_MultiBoard, 1, 1, false, false)
    MultiboardSetItemValueBJ(udg_MultiBoard, 2, 1, "Игрок")
    MultiboardSetItemValueBJ(udg_MultiBoard, 3, 1, udg_ColorString[20] + "Убийств|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 4, 1, udg_ColorString[21] + "Cмертей|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 5, 1, udg_ColorString[24] + "Помощи|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 6, 1, udg_ColorString[22] + "Уровень|r")
    MultiboardSetItemIconBJ(udg_MultiBoard, 7, 1, "UI\\Feedback\\Resources\\ResourceGold.blp")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_CountPlayers + 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        MultiboardSetItemWidthBJ(udg_MultiBoard, 1, bj_forLoopAIndex, 2.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 2, bj_forLoopAIndex, 10.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 3, bj_forLoopAIndex, 6.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 4, bj_forLoopAIndex, 6.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 5, bj_forLoopAIndex, 6.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 6, bj_forLoopAIndex, 6.)
        MultiboardSetItemWidthBJ(udg_MultiBoard, 7, bj_forLoopAIndex, 4.)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 1, bj_forLoopAIndex, false, true)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 2, bj_forLoopAIndex, true, false)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 3, bj_forLoopAIndex, true, false)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 4, bj_forLoopAIndex, true, false)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 5, bj_forLoopAIndex, true, false)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 6, bj_forLoopAIndex, true, false)
        MultiboardSetItemStyleBJ(udg_MultiBoard, 7, bj_forLoopAIndex, true, false)
        MultiboardSetItemIconBJ(udg_MultiBoard, 1, bj_forLoopAIndex, "ReplaceableTextures\\CommandButtons\\BTNSelectHeroOn.blp")
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    MultiboardSetItemStyleBJ(udg_MultiBoard, 7, 1, false, true)
    MultiboardSetItemStyleBJ(udg_MultiBoard, 1, 1, false, false)
    MultiboardSetItemStyleBJ(udg_MultiBoard, 1, udg_CountPlayers + 2, false, true)
    MultiboardSetItemStyleBJ(udg_MultiBoard, 2, udg_CountPlayers + 2, true, false)
    MultiboardSetItemIconBJ(udg_MultiBoard, 1, udg_CountPlayers + 2, "ReplaceableTextures\\CommandButtons\\ClockTime.blp")
    MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_CountPlayers + 2, "|cff00CD00Время Игры|r")
    MultiboardSetItemStyleBJ(udg_MultiBoard, 1, udg_CountPlayers + 3, false, false)
    MultiboardSetItemStyleBJ(udg_MultiBoard, 2, udg_CountPlayers + 3, true, false)
    MultiboardSetItemIconBJ(udg_MultiBoard, 1, udg_CountPlayers + 2, "ReplaceableTextures\\CommandButtons\\ClockTime.blp")
    MultiboardSetItemValueBJ(udg_MultiBoard, 2, udg_CountPlayers + 3, "|cff99ccffПрогресс волны:|r")
    MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_CountPlayers + 3, "|Cfffed3120|r|cFF969696/|r|Cfffed3129|r")
    ForForce(udg_Players_Ally_Group, function Trig_Initialization_MultiBoard_Func029A)
    MultiboardDisplay(udg_MultiBoard, false)
    MultiboardDisplay(udg_MultiBoard, true)
    MultiboardMinimize(udg_MultiBoard, true)
endfunction

function InitTrig_Initialization_MultiBoard
    gg_trg_Initialization_MultiBoard = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Initialization_MultiBoard, 3.)
    TriggerAddAction(gg_trg_Initialization_MultiBoard, function Trig_Initialization_MultiBoard_Actions)
endfunction
