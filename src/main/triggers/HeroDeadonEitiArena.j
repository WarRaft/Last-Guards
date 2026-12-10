trigger gg_trg_HeroDeadonEitiArena = null

function Trig_Hero_Deadd_Timer2_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 4)
    DestroyEffect(ef)
    UnitRemoveAbility(u, 'Avul')
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Hero_Deadd_Timer_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\DivineShield\\DivineShieldTarget.mdl", u, "origin")
    SaveEffectHandle(udg_hash, h, 4, ef)
    TimerStart(t, 3., false, function Trig_Hero_Deadd_Timer2_Actions)
    ReviveHero(u, x, y, true)
    SetUnitState(u, UNIT_STATE_MANA, GetUnitState(u, UNIT_STATE_MAX_MANA))
    SetUnitState(u, UNIT_STATE_LIFE, GetUnitState(u, UNIT_STATE_MAX_LIFE))
    UnitAddAbility(u, 'Avul')
    if GetLocalPlayer() == GetOwningPlayer(u) then
        DisplayTextToPlayer(GetOwningPlayer(u), 0, 0, "|cFFFFFF00Ваш Герой Получил Второй Шанс!!!|r")
        PanCameraToTimed(x, y, .0)
        ClearSelection()
        SelectUnit(u, true)
    endif
endfunction

function Trig_HeroDeadonEitiArena_Actions
    unit u = GetDyingUnit()
    integer hhero = GetHandleId(u)
    player p = GetOwningPlayer(u)
    integer play = GetPlayerId(p) + 1
    integer array heroint
    unit killer = GetKillingUnit()
    player pk = GetOwningPlayer(killer)
    integer random = GetRandomInt(1, 3)
    integer o = GetHandleId(udg_Gruppa_HeroUnitov_Geroev)
    group g = LoadGroupHandle(udg_hash, o, 1)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real xu = GetUnitX(u)
    real yu = GetUnitY(u)
    string stext = ""
    integer ff = 0
    integer gold = 0
    integer xp = 0
    heroint[play] = 0
    heroint[play] = LoadInteger(udg_hash, hhero, 1)
    SaveUnitHandle(udg_hash, h, 1, u)
    SaveReal(udg_hash, h, 2, xu)
    SaveReal(udg_hash, h, 3, yu)
    heroint[play] = heroint[play] + 1
    SaveInteger(udg_hash, hhero, 1, heroint[play])
    if heroint[play] == 1 then
        TimerStart(t, 4., false, function Trig_Hero_Deadd_Timer_Actions)
        gold = 350
        xp = 500
    endif
    if heroint[play] == 2 then
        TimerStart(t, 4., false, function Trig_Hero_Deadd_Timer_Actions)
        gold = $FA
        xp = 300
    endif
    if heroint[play] == 3 then
        gold = $96
        xp = 'd'
    endif
    if GetPlayerId(pk) <= 8 and heroint[play] <= 3 then
        if random == 1 then
            stext = udg_ColorString[GetPlayerId(pk) + 1] + GetPlayerName(pk) + "|r убил " + udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r и получает за это " + udg_ColorString[23] + I2S(gold) + " золота|r и " + udg_ColorString[23] + I2S(xp) + " опыта|r!!!"
        endif
        if random == 2 then
            stext = udg_ColorString[GetPlayerId(pk) + 1] + GetPlayerName(pk) + "|r скукожил " + udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r и получает за это " + udg_ColorString[23] + I2S(gold) + " золота|r и " + udg_ColorString[23] + I2S(xp) + " опыта|r!!!"
        endif
        if random == 3 then
            stext = udg_ColorString[GetPlayerId(pk) + 1] + GetPlayerName(pk) + "|r распотрошил " + udg_ColorString[GetPlayerId(p) + 1] + GetPlayerName(p) + "|r и получает за это " + udg_ColorString[23] + I2S(gold) + " золота|r и " + udg_ColorString[23] + I2S(xp) + " опыта|r!!!"
        endif
        SetPlayerState(pk, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(pk, PLAYER_STATE_RESOURCE_GOLD) + gold)
        AddHeroXP(killer, xp, true)
    endif
    if stext != null and stext != "" then
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, 7., stext)
        endif
    endif
    if heroint[play] == 3 then
        GroupRemoveUnit(g, u)
    endif
    if CountUnitsInGroup(g) <= 0 then
        ff = 1
        SaveInteger(udg_hash, o, 2, ff)
    endif
    SaveGroupHandle(udg_hash, o, 1, g)
endfunction

function Trig_HeroDeadonEitiArena_Conditions returns boolean
    return (IsUnitType(GetDyingUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetDyingUnit()) == false and GetPlayerId(GetOwningPlayer(GetDyingUnit())) <= 8 and udg_Is_Eiti_Arena_Already_Go) != null
endfunction

function InitTrig_HeroDeadonEitiArena
    integer index = 0
    gg_trg_HeroDeadonEitiArena = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_HeroDeadonEitiArena, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_HeroDeadonEitiArena, Condition(function Trig_HeroDeadonEitiArena_Conditions))
    TriggerAddAction(gg_trg_HeroDeadonEitiArena, function Trig_HeroDeadonEitiArena_Actions)
endfunction
