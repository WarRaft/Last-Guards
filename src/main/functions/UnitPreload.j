function UnitPreload takes integer id
    KillUnit(CreateUnit(Player($F), id, -3000., -3000., .0))
endfunction
