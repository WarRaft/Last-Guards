trigger gg_trg_Detached_Shield_Use = null

function Trig_Detached_Shield_Use_Remove_Agr_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group g = LoadGroupHandle(udg_hash, h, 2)
    integer damage = LoadInteger(udg_hash, h, 4)
    integer armor = LoadInteger(udg_hash, h, 5)
    effect ef
    unit Picked
    SetUnitLifeAndManaRegeneration(caster, "life", -35)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        SetAttackAbilityLevel(Picked, damage)
        SetArmorAbilityLevel(Picked, armor)
        ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), 89)
        DestroyEffect(ef)
        ef = null
        SaveEffectHandle(udg_hash, GetHandleId(Picked), 89, null)
        GroupRemoveUnit(g, Picked)
    endloop
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyGroup(g)
    GroupClear(g)
endfunction

function Trig_Detached_Shield_Use_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    group g = CreateGroup()
    group g2 = CreateGroup()
    unit Picked
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    integer damage = 20
    integer armor = 8
    SetUnitLifeAndManaRegeneration(caster, "life", 35)
    GroupEnumUnitsInRange(g, x, y, 450., null)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl", x, y))
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), 89)
        if ef == null and GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and IsUnitEnemy(Picked, p) and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(g2, Picked)
            IssueTargetOrderById(Picked, $D000F, caster)
            SetAttackAbilityLevel(Picked, -damage)
            SetArmorAbilityLevel(Picked, -armor)
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\TrollBerserk\\HeadhunterWEAPONSLeft.mdl", Picked, "overhead")
            SaveEffectHandle(udg_hash, GetHandleId(Picked), 89, ef)
            ef = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\HowlOfTerror\\HowlTarget.mdl", caster, "chest")
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, g2)
    SaveEffectHandle(udg_hash, h, 3, ef)
    SaveInteger(udg_hash, h, 4, damage)
    SaveInteger(udg_hash, h, 5, armor)
    TimerStart(t, 7., false, function Trig_Detached_Shield_Use_Remove_Agr_Actions)
    DestroyGroup(g)
    GroupClear(g)
endfunction

function Trig_Detached_Shield_Use_Conditions returns boolean
    return GetSpellAbilityId() == 'A0IV'
endfunction

function InitTrig_Detached_Shield_Use
    integer index = 0
    gg_trg_Detached_Shield_Use = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Detached_Shield_Use, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Detached_Shield_Use, Condition(function Trig_Detached_Shield_Use_Conditions))
    TriggerAddAction(gg_trg_Detached_Shield_Use, function Trig_Detached_Shield_Use_Actions)
endfunction
