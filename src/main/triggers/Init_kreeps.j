integer udg_Integer_spirits_of_water = 0
trigger gg_trg_Init_kreeps = null

function Trig_Init_kreeps_Actions
    udg_spirits_of_water[1] = 'h017'
    udg_spirits_of_water[2] = 'h01D'
    udg_spirits_of_water[3] = 'h01E'
    udg_spirits_of_water[4] = 'h01F'
    udg_spirits_of_water[5] = 'h01G'
    udg_spirits_of_water[6] = 'h01H'
    udg_Integer_spirits_of_water = 0
endfunction

function InitTrig_Init_kreeps
    gg_trg_Init_kreeps = CreateTrigger()
    TriggerAddAction(gg_trg_Init_kreeps, function Trig_Init_kreeps_Actions)
endfunction
