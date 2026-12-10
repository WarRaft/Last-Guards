trigger gg_trg_Init_System_Receiving_Experience_for_Creeps = null

function Trig_Init_System_Receiving_Experience_for_Creeps_Actions
    real factor = .75
    real factorwave
    integer wavenumber
    integer array xpconst
    integer array xp
    xpconst[1] = 8
    xpconst[2] = 7
    xpconst[3] = $D
    xpconst[4] = $87
    SaveInteger(udg_hash, 'n01D', 82, 50)
    SaveInteger(udg_hash, 'u00F', 82, 35)
    SaveInteger(udg_hash, 'u00H', 82, 'h')
    SaveInteger(udg_hash, 'n011', 82, 30)
    SaveInteger(udg_hash, 'n00T', 82, 24)
    SaveInteger(udg_hash, 'n00X', 82, 8)
    SaveInteger(udg_hash, 'n00Z', 82, 40)
    SaveInteger(udg_hash, 'u00G', 82, 52)
    SaveInteger(udg_hash, 'n00A', 82, 70)
    wavenumber = 1
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[1], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[2], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[3], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[4], 82, xp[4])
    wavenumber = 2
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[5], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[6], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[7], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[8], 82, xp[4])
    wavenumber = 3
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[9], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$A], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$B], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$C], 82, xp[4])
    wavenumber = 4
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$D], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$E], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[$F], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[16], 82, xp[4])
    wavenumber = 5
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[17], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[18], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[19], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[20], 82, xp[4])
    wavenumber = 6
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[21], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[22], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[23], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[24], 82, xp[4])
    wavenumber = 7
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[25], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[26], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[27], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[28], 82, xp[4])
    wavenumber = 8
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[29], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[30], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[31], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[32], 82, xp[4])
    wavenumber = 9
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[33], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[34], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[35], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[36], 82, xp[4])
    wavenumber = $A
    factorwave = 1. + factor * (wavenumber - 1)
    xp[1] = R2I(xpconst[1] * factorwave + .5)
    xp[2] = R2I(xpconst[2] * factorwave + .5)
    xp[3] = R2I(xpconst[3] * factorwave + .5)
    xp[4] = R2I(xpconst[4] * factorwave + .5)
    SaveInteger(udg_hash, udg_Wave_Unit_tape[37], 82, xp[1])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[38], 82, xp[2])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[39], 82, xp[3])
    SaveInteger(udg_hash, udg_Wave_Unit_tape[40], 82, xp[4])
endfunction

function InitTrig_Init_System_Receiving_Experience_for_Creeps
    gg_trg_Init_System_Receiving_Experience_for_Creeps = CreateTrigger()
    TriggerAddAction(gg_trg_Init_System_Receiving_Experience_for_Creeps, function Trig_Init_System_Receiving_Experience_for_Creeps_Actions)
endfunction
