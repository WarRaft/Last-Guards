trigger gg_trg_Glove_of_Andromat = null

function Trig_Glove_of_Andromat_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    player p = GetOwningPlayer(caster)
    integer pnumber = GetPlayerId(p) + 1
    integer id = GetUnitTypeId(target)
    integer gold = R2I(GetRandomInt(LoadInteger(udg_hash, id, 70), LoadInteger(udg_hash, id, 71)) * 10.) + 60
    integer xp = R2I(LoadInteger(udg_hash, id, 82) * 7.)
    real mana = 75. + GetUnitState(target, UNIT_STATE_MAX_LIFE) / 2
    SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + mana)
    AddHeroXP(caster, R2I(xp + .5), true)
    SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + gold)
    CreateTexttag(udg_ColorString[23] + "+" + I2S(gold) + "|r", .025, $FF, xt - 15., yt, .0, .0, .035, 3.5)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Transmute\\PileofGold.mdl", xt, yt))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Items\\AIlm\\AIlmTarget.mdl", xt, yt))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\DarkRitual\\DarkRitualTarget.mdl", xt, yt))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", caster, "origin"))
    if pnumber <= 9 then
        udg_MultiBoard_Player_Kills_Count[pnumber] = udg_MultiBoard_Player_Kills_Count[pnumber] + 1
        MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_PlayerNumberInMB[pnumber], udg_ColorString[20] + I2S(udg_MultiBoard_Player_Kills_Count[pnumber]) + "|r")
    endif
    SaveBoolean(udg_hash, GetHandleId(target), 85, true)
    SetUnitExploded(target, true)
    KillUnit(target)
    SetUnitVertexColor(target, 0, 0, 0, 0)
    PauseUnit(target, true)
endfunction

function Trig_Glove_of_Andromat_Conditions returns boolean
    return GetSpellAbilityId() == 'A0AN'
endfunction

function InitTrig_Glove_of_Andromat
    integer index = 0
    gg_trg_Glove_of_Andromat = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Glove_of_Andromat, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Glove_of_Andromat, Condition(function Trig_Glove_of_Andromat_Conditions))
    TriggerAddAction(gg_trg_Glove_of_Andromat, function Trig_Glove_of_Andromat_Actions)
endfunction
