trigger gg_trg_fiery_explosions = null

function Trig_fiery_explosions_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HK'
endfunction

function timeout18
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer wait = LoadInteger(udg_hash, h, 50)
    unit u = LoadUnitHandle(udg_hash, h, 48)
    unit j = LoadUnitHandle(udg_hash, h, 49)
    real x = GetUnitX(j)
    real y = GetUnitY(j)
    group g = CreateGroup()
    unit Picked
    if GetUnitState(j, UNIT_STATE_LIFE) > .0 then
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl", x, y))
    endif
    GroupEnumUnitsInRange(g, x, y, 300, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, GetOwningPlayer(u)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
            UnitDamageTargetBJ(u, Picked, 80, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    DestroyGroup(g)
    if wait < 0 then
        DestroyTimer(t)
        UnitRemoveAbility(j, 'B03J')
        FlushChildHashtable(udg_hash, h)
    else
        wait = wait - 1
        SaveInteger(udg_hash, h, 50, wait)
    endif
endfunction

function Trig_fiery_explosions_Actions
    unit u = GetSpellAbilityUnit()
    unit j = GetSpellTargetUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = GetRandomInt(3, 8)
    TimerStart(t, 1., true, function timeout18)
    SaveUnitHandle(udg_hash, h, 48, u)
    SaveUnitHandle(udg_hash, h, 49, j)
    SaveInteger(udg_hash, h, 50, wait)
endfunction

function InitTrig_fiery_explosions
    gg_trg_fiery_explosions = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_fiery_explosions, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_fiery_explosions, Condition(function Trig_fiery_explosions_Conditions))
    TriggerAddAction(gg_trg_fiery_explosions, function Trig_fiery_explosions_Actions)
endfunction
