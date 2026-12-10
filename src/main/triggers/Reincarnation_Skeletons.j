trigger gg_trg_Reincarnation_Skeletons = null

function Trig_Reincarnation_Skeletons_Conditions returns boolean
    integer id = GetUnitTypeId(GetDyingUnit())
    return IsUnitIllusion(GetDyingUnit()) == false and GetRandomInt(1, 7) == 1 and id == 'u001' or id == 'u002' or id == 'u003'
endfunction

function Trig_Reincarnation_Skeletons_2sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 6)
    PauseUnit(u, false)
    if GetUnitState(u, UNIT_STATE_LIFE) >= .405 then
        SetUnitAnimation(u, "stand")
        IssuePointOrderById(u, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    endif
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Reincarnation_Skeletons_3sec_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer id = LoadInteger(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    player p = LoadPlayerHandle(udg_hash, h, 4)
    real face = LoadReal(udg_hash, h, 5)
    unit u = CreateUnit(p, id, x, y, face)
    SaveUnitHandle(udg_hash, h, 6, u)
    PauseUnit(u, true)
    SetUnitAnimation(u, "Birth")
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl", GetUnitX(u), GetUnitY(u)))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\RaiseSkeletonWarrior\\RaiseSkeleton.mdl", GetUnitX(u), GetUnitY(u)))
    TimerStart(t, 2.33, false, function Trig_Reincarnation_Skeletons_2sec_Actions)
endfunction

function Trig_Reincarnation_Skeletons_Actions
    unit u = GetDyingUnit()
    integer id = GetUnitTypeId(u)
    real x = GetUnitX(u)
    real y = GetUnitY(u)
    player p = GetOwningPlayer(u)
    real face = GetUnitFacing(u)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveInteger(udg_hash, h, 1, id)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SavePlayerHandle(udg_hash, h, 4, p)
    SaveReal(udg_hash, h, 5, face)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl", x, y))
    TimerStart(t, 3., false, function Trig_Reincarnation_Skeletons_3sec_Actions)
endfunction

function InitTrig_Reincarnation_Skeletons
    integer index = 0
    gg_trg_Reincarnation_Skeletons = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Reincarnation_Skeletons, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Reincarnation_Skeletons, Condition(function Trig_Reincarnation_Skeletons_Conditions))
    TriggerAddAction(gg_trg_Reincarnation_Skeletons, function Trig_Reincarnation_Skeletons_Actions)
endfunction
