trigger gg_trg_Boss_Troll_Entangle_Throw = null

function Trig_Boss_Troll_Entangle_Throw_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    real angle = LoadReal(udg_hash, h, 1)
    integer stage = LoadInteger(udg_hash, h, 2)
    unit entangle = LoadUnitHandle(udg_hash, h, 3)
    player p
    real x = GetUnitX(entangle) + 40. * Cos(angle * bj_DEGTORAD)
    real y = GetUnitY(entangle) + 40. * Sin(angle * bj_DEGTORAD)
    effect ef
    group g
    unit Picked
    unit dammi
    if stage > 0 then
        stage = stage - 1
        SaveInteger(udg_hash, h, 2, stage)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(entangle, x, y)
        endif
    else
        p = GetOwningPlayer(entangle)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, x, y, 250., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A096')
                IssueTargetOrderById(dammi, $D008A, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        KillUnit(entangle)
        DestroyTimer(t)
    endif
endfunction

function Trig_Boss_Troll_Entangle_Throw_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real ux = GetUnitX(caster)
    real uy = GetUnitY(caster)
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    real angle = bj_RADTODEG * Atan2(y - uy, x - ux)
    integer stage = R2I(SquareRoot((x - ux) * (x - ux) + (y - uy) * (y - uy)) / 40.)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit entangle = CreateUnit(GetOwningPlayer(caster), 'h00U', ux + 25. * Cos(angle * bj_DEGTORAD), uy + 25. * Sin(angle * bj_DEGTORAD), angle)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Ensnare\\EnsnareMissile.mdl", entangle, "chest")
    SetUnitScale(entangle, 2., 2., 2.)
    UnitAddAbility(entangle, 'Amrf')
    UnitRemoveAbility(entangle, 'Amrf')
    SetUnitFlyHeight(entangle, 50., .0)
    SetUnitFlyHeight(entangle, .0, .04 * stage)
    SaveReal(udg_hash, h, 1, angle)
    SaveInteger(udg_hash, h, 2, stage)
    SaveUnitHandle(udg_hash, h, 3, entangle)
    SaveEffectHandle(udg_hash, h, 4, ef)
    TimerStart(t, .04, true, function Trig_Boss_Troll_Entangle_Throw_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Boss_Troll_Entangle_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 'A0E8'
endfunction

function InitTrig_Boss_Troll_Entangle_Throw
    integer index = 0
    gg_trg_Boss_Troll_Entangle_Throw = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Boss_Troll_Entangle_Throw, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Boss_Troll_Entangle_Throw, Condition(function Trig_Boss_Troll_Entangle_Throw_Conditions))
    TriggerAddAction(gg_trg_Boss_Troll_Entangle_Throw, function Trig_Boss_Troll_Entangle_Throw_Actions)
endfunction
