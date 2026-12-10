trigger gg_trg_Create_Tombstone = null

function Trig_Create_Tombstone_Wait_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit tomb = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    real angle = LoadReal(udg_hash, h, 3)
    real x = GetUnitX(tomb)
    real y = GetUnitY(tomb)
    unit zombie = CreateUnit(GetOwningPlayer(tomb), 'n00H', x, y, angle)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\RaiseSkeletonWarrior\\RaiseSkeleton.mdl", x, y))
    IssuePointOrderById(zombie, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    KillUnit(tomb)
    DestroyEffect(ef)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Create_Tombstone_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = GetRandomReal(-45., 45.) + 270.
    unit tomb = CreateUnit(p, 'h00E', xt, yt, angle)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\Graveyard\\GraveMarker.mdl", tomb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, tomb)
    SaveEffectHandle(udg_hash, h, 2, ef)
    SaveReal(udg_hash, h, 3, angle)
    TimerStart(t, 4., false, function Trig_Create_Tombstone_Wait_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Create_Tombstone_Conditions returns boolean
    return GetSpellAbilityId() == 'A0O3'
endfunction

function InitTrig_Create_Tombstone
    integer index = 0
    gg_trg_Create_Tombstone = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Create_Tombstone, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Create_Tombstone, Condition(function Trig_Create_Tombstone_Conditions))
    TriggerAddAction(gg_trg_Create_Tombstone, function Trig_Create_Tombstone_Actions)
endfunction
