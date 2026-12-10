trigger gg_trg_Ice_Storm = null

function Trig_Ice_Storm_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 4)
    real damage = LoadReal(udg_hash, h, 5)
    real angle = LoadReal(udg_hash, h, 6)
    group gdamage = CreateGroup()
    unit Picked
    player p = GetOwningPlayer(caster)
    unit dammi
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    real dist
    real xt
    real yt
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId and wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
        dist = GetRandomReal(250., 600.)
        angle = angle + GetRandomReal(-60., 60.)
        xt = x + dist * Cos(angle * bj_DEGTORAD)
        yt = y + dist * Sin(angle * bj_DEGTORAD)
        angle = angle + 120.
        SaveReal(udg_hash, h, 6, angle)
        GroupEnumUnitsInRange(gdamage, xt, yt, 200., null)
        DestroyEffect(AddSpecialEffect("war3mapImported\\Shiva'sWrath.mdl", xt, yt))
        dammi = CreateUnit(p, 'n00A', xt, yt, GetRandomReal(.0, 360.))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", dammi, "origin"))
        dammi = null
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                UnitApplyTimedLife(dammi, 'BTLF', 2.)
                UnitAddAbility(dammi, 'A039')
                SetUnitAbilityLevel(dammi, 'A039', 1)
                IssueTargetOrderById(dammi, $D00CB, Picked)
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIob\\AIobSpecialArt.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", Picked, "chest"))
            endif
            GroupRemoveUnit(gdamage, Picked)
        endloop
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(gdamage)
    DestroyGroup(gdamage)
endfunction

function Trig_Ice_Storm_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 6
    real damage = 350
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SaveInteger(udg_hash, h, 4, wait)
    SaveReal(udg_hash, h, 5, damage)
    SaveReal(udg_hash, h, 6, GetUnitFacing(caster))
    TimerStart(t, .5, true, function Trig_Ice_Storm_Periodic_Actions)
endfunction

function Trig_Ice_Storm_Conditions returns boolean
    return GetSpellAbilityId() == 'A03P'
endfunction

function InitTrig_Ice_Storm
    integer index = 0
    gg_trg_Ice_Storm = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ice_Storm, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ice_Storm, Condition(function Trig_Ice_Storm_Conditions))
    TriggerAddAction(gg_trg_Ice_Storm, function Trig_Ice_Storm_Actions)
endfunction
