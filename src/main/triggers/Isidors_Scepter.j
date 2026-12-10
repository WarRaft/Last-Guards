trigger gg_trg_Isidors_Scepter = null

function Trig_Isidors_Scepter_Add_Mana_Caster_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + 175.)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Isidors_Scepter_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    real heal = 200. + GetHeroInt(caster, true) * 3.
    real mana = 175.
    group g = CreateGroup()
    unit Picked
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", x, y))
    GroupEnumUnitsInRange(g, x, y, 350., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + heal)
            if Picked != caster then
                SetUnitState(Picked, UNIT_STATE_MANA, GetUnitState(Picked, UNIT_STATE_MANA) + mana)
            endif
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", Picked, "origin"))
            DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", Picked, "origin"), 2.)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, .0, false, function Trig_Isidors_Scepter_Add_Mana_Caster_Actions)
    RemoveLocation(loc)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Isidors_Scepter_Conditions returns boolean
    return GetSpellAbilityId() == 'A0L0'
endfunction

function InitTrig_Isidors_Scepter
    integer index = 0
    gg_trg_Isidors_Scepter = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Isidors_Scepter, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Isidors_Scepter, Condition(function Trig_Isidors_Scepter_Conditions))
    TriggerAddAction(gg_trg_Isidors_Scepter, function Trig_Isidors_Scepter_Actions)
endfunction
