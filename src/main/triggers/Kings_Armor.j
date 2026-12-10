trigger gg_trg_Kings_Armor = null

function Trig_Kings_Armor_Remove_Buffs_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    group g = LoadGroupHandle(udg_hash, h, 2)
    integer count = LoadInteger(udg_hash, h, 3)
    effect ef
    unit Picked
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        SetArmorAbilityLevel(Picked, -$F)
        SetAttackSpeedAbilityLevel(Picked, -(20 + LoadInteger(udg_hash, GetHandleId(Picked), 97)))
        SetUnitLifeAndManaRegeneration(Picked, "life", -25)
        ef = LoadEffectHandle(udg_hash, h, count)
        DestroyEffect(ef)
        ef = null
        count = count - 1
        GroupRemoveUnit(g, Picked)
    endloop
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Kings_Armor_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    integer armor = $F
    integer hpregen = 25
    integer as = 20
    integer asbonus
    group g = CreateGroup()
    group g2 = CreateGroup()
    unit Picked
    effect ef
    unit dammi
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer count = $A
    DestroyEffect(AddSpecialEffectTarget("Effects\\BattleCryCaster.mdl", caster, "origin"))
    GroupEnumUnitsInRange(g, x, y, 750., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            dammi = CreateUnit(p, 'h00U', x, y, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A0LD')
            IssueTargetOrderById(dammi, $D0062, Picked)
            dammi = null
            SetArmorAbilityLevel(Picked, armor)
            asbonus = R2I(R2I((1. - GetUnitState(Picked, UNIT_STATE_LIFE) / GetUnitState(Picked, UNIT_STATE_MAX_LIFE)) / .1) * 8)
            SetAttackSpeedAbilityLevel(Picked, as + asbonus)
            SetUnitLifeAndManaRegeneration(Picked, "life", hpregen)
            count = count + 1
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\InnerFire\\InnerFireTarget.mdl", Picked, "overhead")
            SaveEffectHandle(udg_hash, h, count, ef)
            ef = null
            SaveInteger(udg_hash, GetHandleId(Picked), 97, asbonus)
            GroupAddUnit(g2, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, g2)
    SaveInteger(udg_hash, h, 3, count)
    TimerStart(t, 10., false, function Trig_Kings_Armor_Remove_Buffs_Actions)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Kings_Armor_Conditions returns boolean
    return GetSpellAbilityId() == 'A0LC'
endfunction

function InitTrig_Kings_Armor
    integer index = 0
    gg_trg_Kings_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Kings_Armor, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Kings_Armor, Condition(function Trig_Kings_Armor_Conditions))
    TriggerAddAction(gg_trg_Kings_Armor, function Trig_Kings_Armor_Actions)
endfunction
