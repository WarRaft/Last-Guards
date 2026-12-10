trigger gg_trg_Bloody_Jump = null

function Trig_Bloody_Jump_Delete_Dammi_Actions
    timer tvoid = GetExpiredTimer()
    integer hvoid = GetHandleId(tvoid)
    unit dammivoid = LoadUnitHandle(udg_hash, hvoid, 1)
    RemoveUnit(dammivoid)
    FlushChildHashtable(udg_hash, hvoid)
    DestroyTimer(tvoid)
endfunction

function Trig_Bloody_Jump_Periodic_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Bloody_Jump_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer waitef = LoadInteger(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    real face = LoadReal(udg_hash, h, 4)
    group gdamage = LoadGroupHandle(udg_hash, h, 5)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xnew = x + 30. * Cos(face * bj_DEGTORAD)
    real ynew = y + 30. * Sin(face * bj_DEGTORAD)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    unit dammi
    unit dammivoid
    rect r
    timer tvoid
    integer hvoid
    if wait > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        r = Rect(x - 75., y - 75., x + 75., y + 75.)
        EnumDestructablesInRect(r, null, function Trig_Bloody_Jump_Periodic_Dest_Actions)
        if IsTerrainPathable(x + 30. * Cos(face * bj_DEGTORAD), y + 30. * Sin(face * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(caster, x + 30. * Cos(face * bj_DEGTORAD), y + 30. * Sin(face * bj_DEGTORAD))
        endif
        if waitef == 7 then
            waitef = 0
            tvoid = CreateTimer()
            hvoid = GetHandleId(tvoid)
            dammivoid = CreateUnit(Player(0), 'n008', x - 50. * Cos(face * bj_DEGTORAD), y - 50. * Sin(face * bj_DEGTORAD), face)
            SetUnitAnimation(dammivoid, "stand")
            SetUnitPathing(dammivoid, false)
            SetUnitTimeScale(dammivoid, 2.)
            PauseUnit(dammivoid, true)
            SetUnitMoveSpeed(dammivoid, .0)
            UnitAddAbility(dammivoid, 'Aloc')
            SetUnitVertexColor(dammivoid, $9B, $FF, $FF, 75)
            SetUnitAnimationByIndex(dammivoid, 6)
            SaveUnitHandle(udg_hash, hvoid, 1, dammivoid)
            TimerStart(tvoid, .7, false, function Trig_Bloody_Jump_Delete_Dammi_Actions)
            dammivoid = null
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", dammivoid, "chest"))
            DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", GetUnitX(caster), GetUnitY(caster)))
        else
            waitef = waitef + 1
        endif
        SaveInteger(udg_hash, h, 2, waitef)
        SetUnitFacing(caster, face)
        GroupEnumUnitsInRange(g, x + 50. * Cos(face * bj_DEGTORAD), y + 50. * Sin(face * bj_DEGTORAD), 200., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodRifleman.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', xnew, ynew, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0GN')
                IssueTargetOrderById(dammi, $D006B, Picked)
                dammi = null
                dammi = CreateUnit(p, 'h00U', xnew, ynew, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0GO')
                IssueTargetOrderById(dammi, $D007F, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 5, gdamage)
    endif
    if wait <= 0 or GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        SetUnitAnimation(caster, "stand")
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        PauseUnit(caster, false)
        SetUnitVertexColor(caster, $9B, $FF, $FF, $FF)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        IssueImmediateOrderById(caster, $D0080)
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Bloody_Jump_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    location loc
    real tx
    real ty
    real dist
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group gdamage = CreateGroup()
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
    SetUnitTimeScale(caster, 3.)
    PauseUnit(caster, true)
    SetUnitVertexColor(caster, $9B, $FF, $FF, $96)
    SetUnitAnimationByIndex(caster, 0)
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y)) + 200.
    SetUnitFacing(caster, angle)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, 6)
    SaveInteger(udg_hash, h, 3, R2I(dist / 30.))
    SaveReal(udg_hash, h, 4, angle)
    SaveGroupHandle(udg_hash, h, 5, gdamage)
    TimerStart(t, .03, true, function Trig_Bloody_Jump_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Bloody_Jump_Conditions returns boolean
    return GetSpellAbilityId() == 'A0GM'
endfunction

function InitTrig_Bloody_Jump
    integer index = 0
    gg_trg_Bloody_Jump = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Bloody_Jump, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Bloody_Jump, Condition(function Trig_Bloody_Jump_Conditions))
    TriggerAddAction(gg_trg_Bloody_Jump, function Trig_Bloody_Jump_Actions)
endfunction
