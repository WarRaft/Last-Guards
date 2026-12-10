trigger gg_trg_Damned_Ents_Reincarnation = null

function Trig_Damned_Ents_Reincarnation_End_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damnedent = LoadUnitHandle(udg_hash, h, 4)
    SetUnitTimeScale(damnedent, 1.)
    PauseUnit(damnedent, false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Damned_Ents_Reincarnation_Recovery_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit ent = LoadUnitHandle(udg_hash, h, 1)
    unit damnedent = LoadUnitHandle(udg_hash, h, 4)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    group g = CreateGroup()
    unit Picked
    SetUnitVertexColor(damnedent, $FF, $FF, $FF, $FF)
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\NightElf\\NECancelDeath\\NECancelDeath.mdl", x, y))
    SetUnitTimeScale(damnedent, -.1)
    SetUnitAnimation(damnedent, "Death")
    GroupEnumUnitsInRange(g, x, y, 250., null)
    UnitRemoveAbility(damnedent, 'Avul')
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, GetOwningPlayer(damnedent)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + 125.)
        endif
        if IsUnitEnemy(Picked, GetOwningPlayer(damnedent)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(damnedent, Picked, 80., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    TimerStart(t, 1.5, false, function Trig_Damned_Ents_Reincarnation_End_Actions)
    RemoveUnit(ent)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Damned_Ents_Reincarnation_Actions
    unit ent = GetDyingUnit()
    real x = GetUnitX(ent)
    real y = GetUnitY(ent)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit damnedent = CreateUnit(GetOwningPlayer(ent), GetUnitTypeId(ent), x, y, GetUnitFacing(ent))
    PauseUnit(damnedent, true)
    SetUnitAnimation(damnedent, "Death")
    UnitAddAbility(damnedent, 'Avul')
    SaveUnitHandle(udg_hash, h, 1, ent)
    SaveUnitHandle(udg_hash, h, 4, damnedent)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SetUnitVertexColor(damnedent, $FF, $FF, $FF, 0)
    TimerStart(t, 1.75, false, function Trig_Damned_Ents_Reincarnation_Recovery_Actions)
endfunction

function Trig_Damned_Ents_Reincarnation_Conditions returns boolean
    return GetUnitAbilityLevel(GetDyingUnit(), 'A0E1') > 0 and GetRandomInt(1, 4) == 1
endfunction

function InitTrig_Damned_Ents_Reincarnation
    integer index = 0
    gg_trg_Damned_Ents_Reincarnation = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Damned_Ents_Reincarnation, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Damned_Ents_Reincarnation, Condition(function Trig_Damned_Ents_Reincarnation_Conditions))
    TriggerAddAction(gg_trg_Damned_Ents_Reincarnation, function Trig_Damned_Ents_Reincarnation_Actions)
endfunction
