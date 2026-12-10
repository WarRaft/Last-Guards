integer array udg_MultiBoard_Player_Assist_Count
trigger gg_trg_Add_Gold_System_Receiving_Gold_for_Creeps = null

function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_AddGoldAssists_Actions
    player p = GetEnumPlayer()
    integer pnumber = GetPlayerId(p) + 1
    integer goldassist = udg_Temp_Integer[1]
    real x = udg_Temp_Real[1]
    real y = udg_Temp_Real[2]
    texttag txt = CreateTextTag()
    if CountItemOfTypeOnUnit(udg_herounit[pnumber], 'I00V') > 0 then
        goldassist = goldassist * 2
    endif
    SetTextTagText(txt, udg_ColorString[23] + "+" + I2S(goldassist) + "|r", .023)
    SetTextTagColor(txt, $FF, $FF, $FF, $FF)
    SetTextTagPos(txt, x - 15., y, .0)
    SetTextTagVelocity(txt, .0, .035)
    SetTextTagPermanent(txt, false)
    SetTextTagLifespan(txt, 2.75)
    SetTextTagFadepoint(txt, 2.75)
    if GetLocalPlayer() == p then
        SetTextTagVisibility(txt, true)
    else
        SetTextTagVisibility(txt, false)
    endif
    SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + goldassist)
    if pnumber <= 9 then
        udg_MultiBoard_Player_Assist_Count[pnumber] = udg_MultiBoard_Player_Assist_Count[pnumber] + 1
        MultiboardSetItemValueBJ(udg_MultiBoard, 5, udg_PlayerNumberInMB[pnumber], udg_ColorString[24] + I2S(udg_MultiBoard_Player_Assist_Count[pnumber]) + "|r")
    endif
endfunction

function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_Actions
    unit creep = GetDyingUnit()
    unit killer = GetKillingUnit()
    player p = GetOwningPlayer(killer)
    integer pnumber = GetPlayerId(p) + 1
    integer mingold = LoadInteger(udg_hash, GetUnitTypeId(creep), 70)
    integer maxgold = LoadInteger(udg_hash, GetUnitTypeId(creep), 71)
    integer gold = GetRandomInt(mingold, maxgold)
    force players = LoadForceHandle(udg_hash, GetHandleId(creep), 72)
    real angle = .0
    integer countplayers = 0
    integer assistgold = 0
    real x = GetUnitX(creep)
    real y = GetUnitY(creep)
    boolean normalmob = LoadBoolean(udg_hash, GetHandleId(creep), 83)
    texttag txt = CreateTextTag()
    if gold > 0 and LoadBoolean(udg_hash, GetHandleId(creep), 85) == false then
        if normalmob == false then
            gold = R2I(gold / 2 + .5)
        endif
        ForceRemovePlayer(players, p)
        countplayers = CountPlayersInForceBJ(players)
        if countplayers != 0 then
            assistgold = R2I((.2 + .05 * countplayers) * gold + .5)
            angle = 360. / countplayers
        endif
        gold = gold - assistgold
        if countplayers != 0 then
            assistgold = R2I(assistgold / countplayers)
        endif
        if assistgold <= 0 then
            assistgold = 1
        endif
        SetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(p, PLAYER_STATE_RESOURCE_GOLD) + gold)
        SetTextTagText(txt, udg_ColorString[23] + "+" + I2S(gold) + "|r", .025)
        SetTextTagColor(txt, $FF, $FF, $FF, $FF)
        SetTextTagPos(txt, x - 15., y, .0)
        SetTextTagVelocity(txt, .0, .035)
        SetTextTagPermanent(txt, false)
        SetTextTagLifespan(txt, 3.5)
        SetTextTagFadepoint(txt, 3.5 / 2)
        if GetLocalPlayer() == p then
            SetTextTagVisibility(txt, true)
        else
            SetTextTagVisibility(txt, false)
        endif
        if pnumber <= 9 then
            udg_MultiBoard_Player_Kills_Count[pnumber] = udg_MultiBoard_Player_Kills_Count[pnumber] + 1
            MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_PlayerNumberInMB[pnumber], udg_ColorString[20] + I2S(udg_MultiBoard_Player_Kills_Count[pnumber]) + "|r")
        endif
        udg_Temp_Integer[1] = assistgold
        udg_Temp_Real[1] = x
        udg_Temp_Real[2] = y
        udg_Temp_Real[3] = angle
        udg_Temp_Real[4] = angle
        ForForce(players, function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_AddGoldAssists_Actions)
    endif
    ForceClear(players)
    DestroyForce(players)
endfunction

function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_Conditions returns boolean
    return IsUnitIllusion(GetDyingUnit()) == false and GetUnitAbilityLevel(GetDyingUnit(), 'Aloc') <= 0 and GetUnitTypeId(GetDyingUnit()) != 'h00U' and GetOwningPlayer(GetDyingUnit()) == Player(9) or GetOwningPlayer(GetDyingUnit()) == Player($A) or GetOwningPlayer(GetDyingUnit()) == Player($B)
endfunction

function InitTrig_Add_Gold_System_Receiving_Gold_for_Creeps
    integer index = 0
    gg_trg_Add_Gold_System_Receiving_Gold_for_Creeps = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Add_Gold_System_Receiving_Gold_for_Creeps, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Add_Gold_System_Receiving_Gold_for_Creeps, Condition(function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_Conditions))
    TriggerAddAction(gg_trg_Add_Gold_System_Receiving_Gold_for_Creeps, function Trig_Add_Gold_System_Receiving_Gold_for_Creeps_Actions)
endfunction
