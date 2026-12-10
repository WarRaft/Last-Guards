trigger gg_trg_Astral_Dispersal = null

function Trig_Astral_Dispersal_Periodic_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Astral_Dispersal_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 3)
    integer waitstand = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    unit dammi
    boolean endgroupcheck = false
    effect ef
    rect r
    if waitstand > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        waitstand = waitstand - 1
        SaveInteger(udg_hash, h, 4, waitstand)
    endif
    if waitstand <= 0 and wait > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        r = Rect(x - 100., y - 100., x + 100., y + 100.)
        EnumDestructablesInRect(r, null, function Trig_Astral_Dispersal_Periodic_Dest_Actions)
        if IsTerrainPathable(x + 25. * Cos(face * bj_DEGTORAD), y + 25. * Sin(face * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(caster, x + 25. * Cos(face * bj_DEGTORAD), y + 25. * Sin(face * bj_DEGTORAD))
        endif
        SetUnitFacing(caster, face)
        GroupEnumUnitsInRange(g, x + 50. * Cos(face * bj_DEGTORAD), y + 50. * Sin(face * bj_DEGTORAD), 125., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null or endgroupcheck
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                endgroupcheck = true
                wait = -1
                SaveInteger(udg_hash, h, 5, wait)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\OrbOfDeath\\AnnihilationMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', .5)
                UnitAddAbility(dammi, 'A0GG')
                IssueTargetOrderById(dammi, $D007F, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    endif
    if wait <= 0 or GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        SetUnitAnimation(caster, "stand")
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        PauseUnit(caster, false)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Astral_Dispersal_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    real damage = 400.
    location loc
    real tx
    real ty
    real dist
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef = AddSpecialEffectTarget("Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl", caster, "chest")
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitTimeScale(caster, 4.)
    PauseUnit(caster, true)
    SetUnitAnimationByIndex(caster, 1)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\OrbOfDeath\\AnnihilationMissile.mdl", tx, ty))
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y)) + 100.
    SetUnitFacing(caster, angle)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, 66)
    SaveInteger(udg_hash, h, 5, R2I(dist / 25.))
    SaveReal(udg_hash, h, 6, angle)
    SaveEffectHandle(udg_hash, h, 7, ef)
    TimerStart(t, .03, true, function Trig_Astral_Dispersal_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Astral_Dispersal_Conditions returns boolean
    return GetSpellAbilityId() == 'A0GF'
endfunction

function InitTrig_Astral_Dispersal
    integer index = 0
    gg_trg_Astral_Dispersal = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Astral_Dispersal, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Astral_Dispersal, Condition(function Trig_Astral_Dispersal_Conditions))
    TriggerAddAction(gg_trg_Astral_Dispersal, function Trig_Astral_Dispersal_Actions)
endfunction
