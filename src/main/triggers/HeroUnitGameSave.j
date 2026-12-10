trigger gg_trg_HeroUnitGameSave = null

function Trig_HeroUnitGameSave_Actions
    if IsUnitType(GetEnteringUnit(), UNIT_TYPE_HERO) != null then
        udg_herounit[1 + GetPlayerId(GetOwningPlayer(GetEnteringUnit()))] = GetEnteringUnit()
        GroupAddUnit(udg_Gruppa_HeroUnitov_Geroev, GetEnteringUnit())
    endif
endfunction

function InitTrig_HeroUnitGameSave
    gg_trg_HeroUnitGameSave = CreateTrigger()
    TriggerRegisterEnterRectSimple(gg_trg_HeroUnitGameSave, gg_rct_Oblstb_Tavern)
    TriggerAddAction(gg_trg_HeroUnitGameSave, function Trig_HeroUnitGameSave_Actions)
endfunction
