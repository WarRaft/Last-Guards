integer udg_Random_Hero_Count = 0
trigger gg_trg_INIT = null

function Trig_INIT_Func001A
    if (IsUnitType(GetEnumUnit(), UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(GetEnumUnit()) != 'h00A') != null then
        udg_herounit[1 + GetPlayerId(GetOwningPlayer(GetEnumUnit()))] = GetEnumUnit()
        GroupAddUnit(udg_Gruppa_HeroUnitov_Geroev, GetEnumUnit())
        ForceAddPlayer(udg_IGRAET, GetOwningPlayer(GetEnumUnit()))
    endif
endfunction

function Trig_INIT_Func002A
    ForceAddPlayer(udg_Gruppa_Igrokov_Vibor_Heroev, GetEnumPlayer())
    CameraSetupApplyForPlayer(true, gg_cam_Kamera_na_taverni, GetEnumPlayer(), 0)
    CreateNUnitsAtLoc(1, 'h00A', GetEnumPlayer(), PolarProjectionBJ(GetRectCenter(gg_rct_Oblstb_Tavern), 50., I2R(1 + GetPlayerId(GetEnumPlayer())) * 40.), bj_UNIT_FACING)
    udg_DummyHeroPick[1 + GetPlayerId(GetEnumPlayer())] = bj_lastCreatedUnit
    udg_System_ShowAbil_And_Items_Hint[1 + GetPlayerId(GetEnumPlayer())] = true
endfunction

function Trig_INIT_Actions
    ForGroupBJ(GetUnitsInRectAll(gg_rct_Oblstb_Tavern), function Trig_INIT_Func001A)
    ForForce(udg_IGRAET, function Trig_INIT_Func002A)
    udg_Heroes_Types[1] = 'H01M'
    udg_MutliBoardHeroIcon[1] = "ReplaceableTextures\\CommandButtons\\BTNGuardsman.blp"
    SaveInteger(udg_hash, 'H01M', 84, 1)
    udg_Heroes_Types[2] = 'O005'
    udg_MutliBoardHeroIcon[2] = "ReplaceableTextures\\CommandButtons\\BTNChaosGrunt.blp"
    SaveInteger(udg_hash, 'O005', 84, 2)
    udg_Heroes_Types[3] = 'N012'
    udg_MutliBoardHeroIcon[3] = "ReplaceableTextures\\CommandButtons\\BTNChaosBlademaster.blp"
    SaveInteger(udg_hash, 'N012', 84, 3)
    udg_Heroes_Types[4] = 'E004'
    udg_MutliBoardHeroIcon[4] = "ReplaceableTextures\\CommandButtons\\BTNEvilIllidan.blp"
    SaveInteger(udg_hash, 'E004', 84, 4)
    udg_Heroes_Types[5] = 'H01L'
    udg_MutliBoardHeroIcon[5] = "ReplaceableTextures\\CommandButtons\\BTNSylvanusWindrunner.blp"
    SaveInteger(udg_hash, 'H01L', 84, 5)
    udg_Heroes_Types[6] = 'E001'
    udg_MutliBoardHeroIcon[6] = "ReplaceableTextures\\CommandButtons\\BTNPriest.blp"
    SaveInteger(udg_hash, 'E001', 84, 6)
    udg_Heroes_Types[7] = 'H01I'
    udg_MutliBoardHeroIcon[7] = "ReplaceableTextures\\CommandButtons\\BTNSeaElemental.blp"
    SaveInteger(udg_hash, 'H01I', 84, 7)
    udg_Heroes_Types[8] = 'N00W'
    udg_MutliBoardHeroIcon[8] = "ReplaceableTextures\\CommandButtons\\BTNRevenant.blp"
    SaveInteger(udg_hash, 'N00W', 84, 8)
    udg_Heroes_Types[9] = 'O000'
    udg_MutliBoardHeroIcon[9] = "ReplaceableTextures\\CommandButtons\\BTNArthas.blp"
    SaveInteger(udg_hash, 'O000', 84, 9)
    udg_Heroes_Types[$A] = 'E005'
    udg_MutliBoardHeroIcon[$A] = "ReplaceableTextures\\CommandButtons\\BTNAncientOfWonders.blp"
    SaveInteger(udg_hash, 'E005', 84, $A)
    udg_Heroes_Types[$B] = 'E003'
    udg_MutliBoardHeroIcon[$B] = "ReplaceableTextures\\CommandButtons\\BTNFurion.blp"
    SaveInteger(udg_hash, 'E003', 84, $B)
    udg_Heroes_Types[$C] = 'E007'
    udg_MutliBoardHeroIcon[$C] = "ReplaceableTextures\\CommandButtons\\BTNHuntress.blp"
    SaveInteger(udg_hash, 'E007', 84, $C)
    udg_Heroes_Types[$D] = 'O001'
    udg_MutliBoardHeroIcon[$D] = "ReplaceableTextures\\CommandButtons\\BTNSpiritWalker.blp"
    SaveInteger(udg_hash, 'O001', 84, $D)
    udg_Heroes_Types[$E] = 'E008'
    udg_MutliBoardHeroIcon[$E] = "ReplaceableTextures\\CommandButtons\\BTNHeroWarden.blp"
    SaveInteger(udg_hash, 'E008', 84, $E)
    udg_Heroes_Types[$F] = 'H00O'
    udg_MutliBoardHeroIcon[$F] = "ReplaceableTextures\\CommandButtons\\BTNGarithos.blp"
    SaveInteger(udg_hash, 'H00O', 84, $F)
    udg_Heroes_Types[16] = 'H00Q'
    udg_MutliBoardHeroIcon[16] = "ReplaceableTextures\\CommandButtons\\BTNHeroArchMage.blp"
    SaveInteger(udg_hash, 'H00Q', 84, 16)
    udg_Heroes_Types[17] = 'N01T'
    udg_MutliBoardHeroIcon[17] = "ReplaceableTextures\\CommandButtons\\BTNHeroAlchemist.blp"
    SaveInteger(udg_hash, 'N01T', 84, 17)
    udg_Heroes_Types[18] = 'H00R'
    udg_MutliBoardHeroIcon[18] = "ReplaceableTextures\\CommandButtons\\BTNRifleman.blp"
    SaveInteger(udg_hash, 'H00R', 84, 18)
    udg_Total_Heroes_Count = 18
    udg_Random_Hero_Count = 18
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_Total_Heroes_Count
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes_Random_Data[bj_forLoopAIndex] = bj_forLoopAIndex
        udg_Is_Player_Got_Randomed[bj_forLoopAIndex] = false
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_INIT
    gg_trg_INIT = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_INIT, 1.)
    TriggerAddAction(gg_trg_INIT, function Trig_INIT_Actions)
endfunction
