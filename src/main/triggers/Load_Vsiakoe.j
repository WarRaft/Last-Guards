trigger gg_trg_Load_Vsiakoe = null

function Trig_Load_Vsiakoe_Func004A
    if GetUnitTypeId(GetEnumUnit()) == 'e002' or GetUnitTypeId(GetEnumUnit()) == 'h01K' or GetUnitTypeId(GetEnumUnit()) == 'n00Y' or GetUnitTypeId(GetEnumUnit()) == 'o003' then
        UnitAddType(GetEnumUnit(), UNIT_TYPE_PEON)
        GroupAddUnit(udg_PortalCastersMagi, GetEnumUnit())
    endif
endfunction

function Trig_Load_Vsiakoe_Func007A
    SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD, 500)
    SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_LUMBER, 8)
    SetPlayerAbilityAvailableBJ(false, 'A04F', GetEnumPlayer())
    SetPlayerAbilityAvailableBJ(false, 'A0EF', GetEnumPlayer())
endfunction

function Trig_Load_Vsiakoe_Actions
    CreateNUnitsAtLoc(1, 'h00U', Player($F), GetRectCenter(bj_mapInitialPlayableArea), bj_UNIT_FACING)
    udg_preloader = bj_lastCreatedUnit
    ForGroupBJ(GetUnitsInRectAll(gg_rct_cast_magi), function Trig_Load_Vsiakoe_Func004A)
    CreateQuestBJ(0, "Авторы", "Создатели Карты (|Cfffed312Последние Стражи|r/|Cfffed312Last Guards|r)|n|cff99ccfflluo_OHEP (Derarius/Sladkoegka)|nCosonic5|r", "CommandButton\\Map_Autor's.blp")
    CreateQuestBJ(2, "Игровые Команды", "TRIGSTR_5336", "CommandButton\\Game_Commands.blp")
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_Load_Vsiakoe_Func007A)
endfunction

function InitTrig_Load_Vsiakoe
    gg_trg_Load_Vsiakoe = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Load_Vsiakoe, 2.)
    TriggerAddAction(gg_trg_Load_Vsiakoe, function Trig_Load_Vsiakoe_Actions)
endfunction
