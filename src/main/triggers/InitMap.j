trigger gg_trg_InitMap = null

function Trig_InitMap_Func009A
    CreateFogModifierRectBJ(true, GetEnumPlayer(), FOG_OF_WAR_VISIBLE, gg_rct_PlayableAreaVisionDeBag)
    FogModifierStart(bj_lastCreatedFogModifier)
    DestroyFogModifier(bj_lastCreatedFogModifier)
    CreateFogModifierRectBJ(true, GetEnumPlayer(), FOG_OF_WAR_MASKED, gg_rct_MinusVision1)
    FogModifierStart(bj_lastCreatedFogModifier)
    CameraSetupApplyForPlayer(true, gg_cam_Kamera_na_taverni, GetEnumPlayer(), 0)
    CinematicFadeBJ(1, .0, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 0)
endfunction

function Trig_InitMap_Actions
    SetTimeOfDay(5.45)
    SetMapFlag(MAP_RESOURCE_TRADING_ALLIES_ONLY, true)
    ShowInterfaceForceOff(bj_FORCE_ALL_PLAYERS, .0)
    StartTimerBJ(udg_InitMapTimer, false, 10.)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 12., "|cff99ccffДобро пожаловать на альфа версию карты|r |Cfffed312Последние Стражи|r (|Cfffed312Last Guards|r)|cff99ccff!|r")
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 12., "|cff99ccffЦель игры: выстоять против 10 разнообразнейших волн врагов, защищая стражей-заклинателей. По ходу прохождения вы также поучавствуете во множестве различных игровых событий, сражений, битв с боссами и многое другое...|r")
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 12., "|cff99ccffА теперь - выберете своего героя, и отправляйтесь в бой!|r")
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_InitMap_Func009A)
endfunction

function InitTrig_InitMap
    gg_trg_InitMap = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_InitMap, .0)
    TriggerAddAction(gg_trg_InitMap, function Trig_InitMap_Actions)
endfunction
