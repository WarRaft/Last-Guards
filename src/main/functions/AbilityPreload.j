function AbilityPreload takes integer id, integer level
    UnitAddAbility(udg_preloader, id)
    SetUnitAbilityLevel(udg_preloader, id, level)
    UnitRemoveAbility(udg_preloader, id)
endfunction
