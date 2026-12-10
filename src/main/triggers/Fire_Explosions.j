trigger gg_trg_Fire_Explosions = null

function Trig_Fire_Explosions_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real xt = LoadReal(udg_hash, h, 2)
    real yt = LoadReal(udg_hash, h, 3)
    real damage = LoadReal(udg_hash, h, 4)
    integer order = GetUnitCurrentOrder(caster)
    player p = GetOwningPlayer(caster)
    real xnew
    real ynew
    unit dammi
    integer orderId
    group g
    unit Picked
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId then
        xnew = xt + GetRandomReal(-400., 400.)
        ynew = yt + GetRandomReal(-400., 400.)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", xnew, ynew))
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xnew, ynew, 200., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                StunUnitTimed(Picked, 1.5)
                dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', xnew, ynew, 270.)
                UnitAddAbility(dammi, 'A0HR')
                UnitApplyTimedLife(dammi, 'BTLF', 1.5)
                IssueTargetOrderById(dammi, $D02B6, Picked)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosDone.mdl ", Picked, "chest"))
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Fire_Explosions_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real damage = 225.
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, xt)
    SaveReal(udg_hash, h, 3, yt)
    SaveReal(udg_hash, h, 4, damage)
    TimerStart(t, .2, true, function Trig_Fire_Explosions_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Fire_Explosions_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HQ'
endfunction

function InitTrig_Fire_Explosions
    integer index = 0
    gg_trg_Fire_Explosions = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fire_Explosions, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fire_Explosions, Condition(function Trig_Fire_Explosions_Conditions))
    TriggerAddAction(gg_trg_Fire_Explosions, function Trig_Fire_Explosions_Actions)
endfunction
