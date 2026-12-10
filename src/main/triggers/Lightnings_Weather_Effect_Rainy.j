trigger gg_trg_Lightnings_Weather_Effect_Rainy = null

function Trig_Lightnings_Weather_Effect_Rainy_Conditions returns boolean
    return udg_Boolean_Is_Rain
endfunction

function Trig_Lightnings_Weather_Effect_Rainy_Func003A
    SoundForPlayer(GetEnumPlayer(), 17)
endfunction

function Trig_Lightnings_Weather_Effect_Rainy_Actions
    CinematicFadeBJ(1, 1., "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 60., 60., 65., 15.)
    CinematicFadeBJ(0, 2., "ReplaceableTextures\\CameraMasks\\White_mask.blp", 60., 60., 65., 15.)
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_Lightnings_Weather_Effect_Rainy_Func003A)
    StartTimerBJ(udg_Timer_Lightning_Strike_Weather, false, 10. + GetRandomReal(20., 40.))
endfunction

function InitTrig_Lightnings_Weather_Effect_Rainy
    gg_trg_Lightnings_Weather_Effect_Rainy = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_Lightnings_Weather_Effect_Rainy, udg_Timer_Lightning_Strike_Weather)
    TriggerAddCondition(gg_trg_Lightnings_Weather_Effect_Rainy, Condition(function Trig_Lightnings_Weather_Effect_Rainy_Conditions))
    TriggerAddAction(gg_trg_Lightnings_Weather_Effect_Rainy, function Trig_Lightnings_Weather_Effect_Rainy_Actions)
endfunction
