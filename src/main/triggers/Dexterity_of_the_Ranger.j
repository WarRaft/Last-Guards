trigger gg_trg_Dexterity_of_the_Ranger = null

function Trig_Dexterity_of_the_Ranger_Remove_Agility_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    integer agility = LoadInteger(udg_hash, GetHandleId(caster), 52)
    SetHeroAgi(caster, GetHeroAgi(caster, false) - agility, true)
    UnitRemoveAbility(caster, 'A0EO')
    DestroyEffect(ef)
    RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Dexterity_of_the_Ranger_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer lvl = GetUnitAbilityLevel(caster, 'A0EN')
    integer agility = 6 + 4 * lvl
    integer chetnost = lvl / 2 * 2 - lvl
    integer bonus
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Drain\\ManaDrainCaster.mdl", caster, "overhead")
    if chetnost == 0 then
        bonus = lvl / 2
    else
        bonus = lvl / 2 + 1
    endif
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveEffectHandle(udg_hash, h, 2, ef)
    SaveInteger(udg_hash, GetHandleId(caster), 52, agility)
    SaveInteger(udg_hash, GetHandleId(caster), 53, bonus)
    SetHeroAgi(caster, GetHeroAgi(caster, false) + agility, true)
    UnitAddAbility(caster, 'A0EO')
    TimerStart(t, 10., false, function Trig_Dexterity_of_the_Ranger_Remove_Agility_Actions)
    AddProgressBar(caster, 150. + 2. * lvl, .9 + .05 * lvl, 1., true, false, 'u', 20, 'n', $E6)
    ProgressBarAddPercentComplete(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'), agility * 100. / (30 * GetUnitAbilityLevel(caster, 'A0EN') - 5))
endfunction

function Trig_Dexterity_of_the_Ranger_Conditions returns boolean
    return GetSpellAbilityId() == 'A0EN'
endfunction

function InitTrig_Dexterity_of_the_Ranger
    integer index = 0
    gg_trg_Dexterity_of_the_Ranger = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Dexterity_of_the_Ranger, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Dexterity_of_the_Ranger, Condition(function Trig_Dexterity_of_the_Ranger_Conditions))
    TriggerAddAction(gg_trg_Dexterity_of_the_Ranger, function Trig_Dexterity_of_the_Ranger_Actions)
endfunction
