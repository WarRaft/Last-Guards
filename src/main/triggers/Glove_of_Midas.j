trigger gg_trg_Glove_of_Midas = null

function Trig_Glove_of_Midas_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    unit dammi = LoadUnitHandle(udg_hash, h, 3)
    integer wait2 = LoadInteger(udg_hash, h, 5)
    real height = LoadReal(udg_hash, h, 6)
    effect ef
    integer gold
    integer xp
    player p
    integer pnumber
    integer id
    real x = GetUnitX(dammi)
    real y = GetUnitY(dammi)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist
    boolean destroy = false
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 5, wait2)
        if wait2 == 0 then
            SetUnitFlyHeight(dammi, .0, height * 2.25)
        endif
        x = x + 20. * Cos(angle * bj_DEGTORAD)
        y = y + 20. * Sin(angle * bj_DEGTORAD)
        SetUnitPosition(dammi, x, y)
        dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
        if dist < 21. then
            destroy = true
            id = GetUnitTypeId(target)
            p = GetOwningPlayer(caster)
            pnumber = GetPlayerId(p) + 1
            gold = R2I(GetRandomInt(LoadInteger(udg_hash, id, 70), LoadInteger(udg_hash, id, 71)) * 6.) + 40
            xp = R2I(LoadInteger(udg_hash, id, 82) * 5.)
            SetUnitPosition(dammi, xt, yt)
            AddHeroXP(caster, R2I(xp + .5), true)
            SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + gold)
            CreateTexttag(udg_ColorString[23] + "+" + I2S(gold) + "|r", .025, $FF, xt - 15., y, .0, .0, .035, 3.5)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Transmute\\PileofGold.mdl", xt, yt))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Items\\AIlm\\AIlmTarget.mdl", xt, yt))
            if pnumber <= 9 then
                udg_MultiBoard_Player_Kills_Count[pnumber] = udg_MultiBoard_Player_Kills_Count[pnumber] + 1
                MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_PlayerNumberInMB[pnumber], udg_ColorString[20] + I2S(udg_MultiBoard_Player_Kills_Count[pnumber]) + "|r")
            endif
            SaveBoolean(udg_hash, GetHandleId(target), 85, true)
            SetUnitExploded(target, true)
            KillUnit(target)
            SetUnitVertexColor(target, 0, 0, 0, 0)
            PauseUnit(target, true)
        endif
    else
        destroy = true
    endif
    if destroy then
        KillUnit(dammi)
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Glove_of_Midas_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi
    effect ef
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    real height = dist / 3
    integer wait2 = R2I(dist / 40)
    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
    UnitAddAbility(dammi, 'Amrf')
    UnitRemoveAbility(dammi, 'Amrf')
    SetUnitFlyHeight(dammi, .0, .0)
    SetUnitFlyHeight(dammi, height, height * 2.25)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Transmute\\GoldBottleMissile.mdl", dammi, "chest")
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveUnitHandle(udg_hash, h, 3, dammi)
    SaveEffectHandle(udg_hash, h, 4, ef)
    SaveInteger(udg_hash, h, 5, wait2)
    SaveReal(udg_hash, h, 6, height)
    TimerStart(t, .03, true, function Trig_Glove_of_Midas_Periodic_Actions)
endfunction

function Trig_Glove_of_Midas_Conditions returns boolean
    return GetSpellAbilityId() == 'A0A2'
endfunction

function InitTrig_Glove_of_Midas
    integer index = 0
    gg_trg_Glove_of_Midas = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Glove_of_Midas, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Glove_of_Midas, Condition(function Trig_Glove_of_Midas_Conditions))
    TriggerAddAction(gg_trg_Glove_of_Midas, function Trig_Glove_of_Midas_Actions)
endfunction
