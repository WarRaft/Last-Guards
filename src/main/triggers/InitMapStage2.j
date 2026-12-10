trigger gg_trg_InitMapStage2 = null

function Trig_InitMapStage2_Func002A
    CameraSetupApplyForPlayer(true, gg_cam_Kamera_na_taverni, GetEnumPlayer(), 0)
    CinematicFadeBJ(0, 5., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 0)
endfunction

function Trig_InitMapStage2_Actions
    ShowInterfaceForceOn(bj_FORCE_ALL_PLAYERS, 5.)
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_InitMapStage2_Func002A)
endfunction

function InitTrig_InitMapStage2
    gg_trg_InitMapStage2 = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_InitMapStage2, udg_InitMapTimer)
    TriggerAddAction(gg_trg_InitMapStage2, function Trig_InitMapStage2_Actions)
endfunction
