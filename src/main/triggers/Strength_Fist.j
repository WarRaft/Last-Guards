trigger gg_trg_Strength_Fist = null

function Trig_Strength_Fist_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    player p = GetOwningPlayer(caster)
    real damage = LoadReal(udg_hash, h, 1)
    integer lvl = LoadInteger(udg_hash, h, 2)
    unit orb = LoadUnitHandle(udg_hash, h, 3)
    real xt = LoadReal(udg_hash, h, 4)
    real yt = LoadReal(udg_hash, h, 5)
    group g = CreateGroup()
    unit Picked
    unit dammi
    GroupEnumUnitsInRange(g, xt, yt, 250., null)
    DestroyEffect(AddSpecialEffect("Effects\\RedAftershock.mdx", xt, yt))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", xt, yt))
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            dammi = CreateUnit(p, 'h00U', xt, yt, .0)
            UnitApplyTimedLife(dammi, 'BTLF', .5)
            UnitAddAbility(dammi, 'A0P8')
            SetUnitAbilityLevel(dammi, 'A0P8', lvl)
            IssueTargetOrderById(dammi, $D006B, Picked)
            dammi = null
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    KillUnit(orb)
    GroupClear(g)
    DestroyGroup(g)
    KillUnit(orb)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Strength_Fist_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A0P7')
    real damage = 5. + 35. * lvl + GetHeroStr(caster, true) * .5 * lvl
    player p = GetOwningPlayer(caster)
    unit orb
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    orb = CreateUnit(p, 'h00K', xt, yt, 270.)
    UnitAddAbility(orb, 'Amrf')
    UnitRemoveAbility(orb, 'Amrf')
    SetUnitFlyHeight(orb, 800., .0)
    SetUnitFlyHeight(orb, 25., 1550.)
    SaveReal(udg_hash, h, 1, damage)
    SaveInteger(udg_hash, h, 2, lvl)
    SaveUnitHandle(udg_hash, h, 3, orb)
    SaveReal(udg_hash, h, 4, xt)
    SaveReal(udg_hash, h, 5, yt)
    SaveUnitHandle(udg_hash, h, 7, caster)
    TimerStart(t, .5, false, function Trig_Strength_Fist_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Strength_Fist_Conditions returns boolean
    return GetSpellAbilityId() == 'A0P7'
endfunction

function InitTrig_Strength_Fist
    integer index = 0
    gg_trg_Strength_Fist = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Strength_Fist, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Strength_Fist, Condition(function Trig_Strength_Fist_Conditions))
    TriggerAddAction(gg_trg_Strength_Fist, function Trig_Strength_Fist_Actions)
endfunction
