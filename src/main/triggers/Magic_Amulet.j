trigger gg_trg_Magic_Amulet = null

function Trig_Magic_Amulet_Remove_Shield_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    SaveReal(udg_hash, GetHandleId(caster), 86, .0)
    SaveEffectHandle(udg_hash, GetHandleId(caster), 87, null)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    DestroyEffect(ef)
endfunction

function Trig_Magic_Amulet_Actions
    unit caster = GetSpellAbilityUnit()
    real shield = 200.
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\ManaShield\\ManaShieldCaster.mdl", caster, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveReal(udg_hash, GetHandleId(caster), 86, shield)
    SaveEffectHandle(udg_hash, GetHandleId(caster), 87, ef)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveEffectHandle(udg_hash, h, 2, ef)
    TimerStart(t, 20., false, function Trig_Magic_Amulet_Remove_Shield_Actions)
endfunction

function Trig_Magic_Amulet_Conditions returns boolean
    return GetSpellAbilityId() == 'A0IH'
endfunction

function InitTrig_Magic_Amulet
    integer index = 0
    gg_trg_Magic_Amulet = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Magic_Amulet, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Magic_Amulet, Condition(function Trig_Magic_Amulet_Conditions))
    TriggerAddAction(gg_trg_Magic_Amulet, function Trig_Magic_Amulet_Actions)
endfunction
