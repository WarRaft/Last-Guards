trigger gg_trg_Fire_Meteor = null

function Trig_Fire_Meteor_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster
    real damage
    real stuntime
    integer wait = LoadInteger(udg_hash, h, 4)
    unit circle
    effect ef
    real xt
    real yt
    player p
    group g
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
        if wait == 24 then
            xt = LoadReal(udg_hash, h, $B)
            yt = LoadReal(udg_hash, h, $C)
            DestroyEffect(AddSpecialEffect("Effects\\MeteorStrike.mdl", xt, yt))
        endif
    else
        caster = LoadUnitHandle(udg_hash, h, 1)
        circle = LoadUnitHandle(udg_hash, h, 6)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        RemoveUnit(circle)
        damage = LoadReal(udg_hash, h, 2)
        stuntime = LoadReal(udg_hash, h, 3)
        xt = LoadReal(udg_hash, h, $B)
        yt = LoadReal(udg_hash, h, $C)
        p = GetOwningPlayer(caster)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 200., null)
        dammi = CreateUnit(p, 'h00U', xt, yt, .0)
        UnitApplyTimedLife(dammi, 'BTLF', 2.)
        UnitAddAbility(dammi, 'A0O5')
        IssuePointOrderById(dammi, $D0208, xt, yt)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                StunUnitTimed(Picked, stuntime)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\FireBall.mdl", Picked, "chest"))
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        ef = LoadEffectHandle(udg_hash, h, $E)
        DestroyEffect(ef)
        GroupClear(g)
        DestroyGroup(g)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Fire_Meteor_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real damage = 200. + 40. * CountPlayersInForceBJ(udg_IGRAET)
    real stuntime = 4.
    real time = 3.
    unit circle = CreateUnit(GetOwningPlayer(caster), 'h00U', xt, yt, 270.)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\CommandAura\\CommandAuraTarget.mdl", circle, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitScale(circle, 4., 4., 4.)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveReal(udg_hash, h, 3, stuntime)
    SaveInteger(udg_hash, h, 4, R2I(time / .03))
    SaveUnitHandle(udg_hash, h, 6, circle)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveReal(udg_hash, h, $B, xt)
    SaveReal(udg_hash, h, $C, yt)
    TimerStart(t, .03, true, function Trig_Fire_Meteor_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Fire_Meteor_Conditions returns boolean
    return GetSpellAbilityId() == 'A0O4'
endfunction

function InitTrig_Fire_Meteor
    integer index = 0
    gg_trg_Fire_Meteor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fire_Meteor, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fire_Meteor, Condition(function Trig_Fire_Meteor_Conditions))
    TriggerAddAction(gg_trg_Fire_Meteor, function Trig_Fire_Meteor_Actions)
endfunction
