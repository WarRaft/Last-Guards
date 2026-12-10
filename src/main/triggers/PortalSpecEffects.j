trigger gg_trg_PortalSpecEffects = null

function Trig_PortalSpecEffects_Peridoic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit dummi = LoadUnitHandle(udg_hash, h, 1)
    unit missile = LoadUnitHandle(udg_hash, h, 2)
    real angle = LoadReal(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 4)
    real x = GetRectCenterX(gg_rct_cast_magi) + 310. * Cos(angle * bj_DEGTORAD)
    real y = GetRectCenterY(gg_rct_cast_magi) + 310. * Sin(angle * bj_DEGTORAD)
    if wait < 50 then
        wait = wait + 1
        SaveInteger(udg_hash, h, 4, wait)
    else
        wait = 0
        SaveInteger(udg_hash, h, 4, wait)
        DestroyEffect(AddSpecialEffectTarget("s_ShadowEruption_Rain.mdl", dummi, "origin"))
    endif
    SetUnitPosition(missile, x, y)
    SetUnitFacing(missile, angle + 90.)
    angle = angle + 7.2
    SaveReal(udg_hash, h, 3, angle)
endfunction

function Trig_PortalSpecEffects_Actions
    unit dummi = CreateUnit(Player($F), 'h00U', GetRectCenterX(gg_rct_cast_magi) + 20., GetRectCenterY(gg_rct_cast_magi) + 30., .0)
    unit missile = CreateUnit(Player($F), 'h00U', GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi), .0)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    AddSpecialEffectTarget("Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl", missile, "origin")
    SetUnitScale(dummi, 2., 2., 2.)
    UnitAddAbility(missile, 'Amrf')
    UnitRemoveAbility(missile, 'Amrf')
    SetUnitFlyHeight(missile, 150., .0)
    SaveUnitHandle(udg_hash, h, 1, dummi)
    SaveUnitHandle(udg_hash, h, 2, missile)
    SaveReal(udg_hash, h, 3, .0)
    SaveInteger(udg_hash, h, 4, 0)
    TimerStart(t, .04, true, function Trig_PortalSpecEffects_Peridoic_Actions)
endfunction

function InitTrig_PortalSpecEffects
    gg_trg_PortalSpecEffects = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_PortalSpecEffects, 2., false)
    TriggerAddAction(gg_trg_PortalSpecEffects, function Trig_PortalSpecEffects_Actions)
endfunction
