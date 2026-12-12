function InitGlobals
    integer i = 0
    udg_CameraDistance = 0
    udg_TeleportDialog = DialogCreate()
    udg_UDex = 0
    i = 0
    loop
        exitwhen i > 1
        udg_UnitIndexLock[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_UDexPrev[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_UDexNext[i] = 0
        i = i + 1
    endloop
    udg_UnitIndexEvent = 0
    udg_UDexRecycle = 0
    udg_UnitIndexerEnabled = false
    udg_UDexWasted = 0
    udg_UDexGen = 0
    udg_DamageTypeSpell = 0
    udg_DamageTypeDOT = 0
    udg_DamageTypeRanged = 0
    udg_DmgEvN = 0
    udg_DamageEventAmount = 0
    udg_DamageEventPrevAmt = 0
    udg_DamageEventExplodesUnit = false
    udg_DamageEventOverride = false
    udg_DamageModifierEvent = 0
    udg_DamageEvent = 0
    udg_DmgEvLife = 0
    udg_DamageEventTrigger = CreateTrigger()
    udg_DmgTypPrev = 0
    udg_DamageEventType = 0
    i = 0
    loop
        exitwhen i > 1
        udg_UnitDamageRegistered[i] = false
        i = i + 1
    endloop
    udg_DamageEventsWasted = 0
    udg_DmgEvTimer = CreateTimer()
    udg_ChanceCrit = 0
    udg_ChanceBlock = 0
    udg_CameraMax = 0
    udg_CameraMin = 0
    udg_ItemInt = 0
    udg_AbilityPower = 0
    udg_RandomNumber = 0
    udg_UnitGroup = CreateGroup()
    udg_AbilityEnergyRegen = 0
    udg_D_CreepsTotal = 0
    udg_LeaveDialog = DialogCreate()
    udg_Dead = false
    udg_FadeSystemGroup = CreateGroup()
    udg_TempBool = false
    udg_FadeUnitKey = 0
    udg_CameraAngle = 0
    i = 0
    loop
        exitwhen i > 1
        udg_ER_Creeps[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AbilityLogic[i] = false
        i = i + 1
    endloop
    udg_ChestDust = 0
    i = 0
    loop
        exitwhen i > 1
        udg_BackpackScrolls[i] = 0
        i = i + 1
    endloop
    udg_RewardDustReal = 0
    i = 0
    loop
        exitwhen i > 1
        udg_Offset[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BackpackPotions[i] = 0
        i = i + 1
    endloop
    udg_Difficulty = 1
    udg_DifficultyDialog = DialogCreate()
    udg_Transparent = 0
    udg_UnitGroupPlayer = CreateGroup()
    udg_PauseTimer = CreateTimer()
    i = 0
    loop
        exitwhen i > 1
        udg_AugmentCost[i] = 0
        i = i + 1
    endloop
    udg_AttributesBoard = CreateMultiboard()
    udg_ChanceCritBase = 8.00
    udg_ChanceBlockBase = 8.00
    udg_TimerPilgrim = CreateTimer()
    udg_TimerLead = CreateTimer()
    udg_D_Pick = CreateGroup()
    udg_D_Rooms = 0
    udg_D_Portals = 0
    i = 0
    loop
        exitwhen i > 1
        udg_D_PortalLogic[i] = false
        i = i + 1
    endloop
    udg_D_Pick2 = CreateGroup()
    udg_D_Timer = CreateTimer()
    udg_D_WallType = 0
    udg_D_Walls = 0
    udg_D_TimerPortals = CreateTimer()
    udg_CameraTurn = 0
    udg_Region1 = CreateRegion()
    udg_Region2 = CreateRegion()
    udg_Region3 = CreateRegion()
    udg_Region4 = CreateRegion()
    udg_Region5 = CreateRegion()
    udg_CO_UnitGroup = CreateGroup()
    udg_CO_UnitGroup2 = CreateGroup()
    udg_CO_Combo = 0
    i = 0
    loop
        exitwhen i > 1
        udg_CO_ComboSeries[i] = 0
        i = i + 1
    endloop
    udg_CO_CombatTimer = CreateTimer()
    udg_CO_CustomValue = 0
    udg_CO_CombatTimer2 = CreateTimer()
    udg_D_Torches = 0
    udg_CO_Power = 0
    udg_MeditationPower = 0
    udg_CO_Time = 2.00
    udg_D_Chests = 0
    udg_D_ChestsMax = 0
    i = 0
    loop
        exitwhen i > 1
        udg_AS_Logic[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AS_Value[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AS_Effect[i] = 0
        i = i + 1
    endloop
    udg_AS_SeriesNumber = 0
    udg_CO_Damage = false
    i = 0
    loop
        exitwhen i > 24
        udg_AS_AbilityLVL[i] = 1
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AS_AbilityEXP[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 24
        udg_AS_AbilityLVL_Base[i] = 1
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AS_AbilityEXP_Base[i] = 0
        i = i + 1
    endloop
    udg_CO_Timer = CreateTimer()
    udg_SprintLogic = false
    udg_AS_EffectNumber = 0
    udg_AS_AbilityCountLVL = 0
    udg_AS_AbilityCountLVL_Base = 0
    udg_AS_Points_Base = 0
    udg_AS_TimerEffect1 = CreateTimer()
    udg_ChestDialog = DialogCreate()
    udg_ChestEnergy = 0
    i = 0
    loop
        exitwhen i > 24
        udg_AS_Name[i] = ""
        i = i + 1
    endloop
    udg_IG_RandomNumber = 0
    i = 0
    loop
        exitwhen i > 1
        udg_IG_ItemAtt[i] = ""
        i = i + 1
    endloop
    udg_IG_ItemCode = ""
    i = 0
    loop
        exitwhen i > 1
        udg_IG_ItemValue[i] = 0
        i = i + 1
    endloop
    udg_IG_ItemQuality = 0
    udg_SprintTimer = CreateTimer()
    udg_Region6 = CreateRegion()
    udg_Region7 = CreateRegion()
    udg_EM_Bool = false
    udg_EM_Cost = 0
    udg_EM_Generate = 1
    i = 0
    loop
        exitwhen i > 1
        udg_ART[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_AugmentLevel[i] = 0
        i = i + 1
    endloop
    udg_AugmentPrice = 0
    udg_AugmentValue = 0
    udg_EM_EncounterChance = -4
    udg_EnchantingRoom = false
    udg_AS_TimerEffect4 = CreateTimer()
    udg_AS_Effect8Group = CreateGroup()
    udg_AS_TimerEffect8 = CreateTimer()
    udg_AS_Effect9Count = 0
    udg_AS_Effect9Count2 = 0
    udg_AS_Effect10 = false
    udg_AS_Effect2 = false
    udg_AS_TimerEffect2 = CreateTimer()
    udg_AS_Effect11 = false
    udg_AS_TimerEffect11 = CreateTimer()
    udg_OnkieRoom = false
    udg_ER_Logic = false
    udg_ER_Reward = 0
    udg_ER_Count = 0
    udg_ER_RewardReal = 0
    i = 0
    loop
        exitwhen i > 1
        udg_Tutorial[i] = false
        i = i + 1
    endloop
    udg_Training = false
    udg_IG_InfoBool = false
    udg_EndingDialog = DialogCreate()
    udg_DamageEventAmountINT = 0
    i = 0
    loop
        exitwhen i > 1
        udg_EM_BossDead[i] = false
        i = i + 1
    endloop
    udg_CO_LeftWeapon = false
    udg_TrapTimer = CreateTimer()
    udg_CO_Effect6Power = 0
    udg_AbilityPowerEnergy = 0
    i = 0
    loop
        exitwhen i > 1
        udg_EM_Boss[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_TutorialHint[i] = false
        i = i + 1
    endloop
    udg_TutorialHintsOn = true
    i = 0
    loop
        exitwhen i > 1
        udg_Difficulty_Unlocked[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_IG_ItemEnchantName[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_IG_ItemEnchantInt[i] = 0
        i = i + 1
    endloop
    udg_LoadTimer = CreateTimer()
    udg_PoisonGroup = CreateGroup()
    udg_PoisonTimer = CreateTimer()
    udg_EnchantCritBool = false
    udg_EnchantCritTimer = CreateTimer()
    udg_Region8 = CreateRegion()
    udg_Region9 = CreateRegion()
    udg_Region10 = CreateRegion()
    udg_Region11 = CreateRegion()
    i = 0
    loop
        exitwhen i > 1
        udg_CC_Ingredient[i] = 0
        i = i + 1
    endloop
    udg_CC_ItemLevel = 0
    i = 0
    loop
        exitwhen i > 1
        udg_CC_IngredientAdded[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_CC_IngredientName[i] = ""
        i = i + 1
    endloop
    udg_CC_Timer = CreateTimer()
    udg_Artefactorium = false
    udg_D_Timer2 = CreateTimer()
    udg_D_Pick3 = CreateGroup()
    udg_D_Timer3 = CreateTimer()
    udg_D_TimerFinal = CreateTimer()
    udg_CC_IngredientDrop = 2
    udg_AS_TimerEffect9 = CreateTimer()
    udg_AS_Effect9Group = CreateGroup()
    udg_EM_EventGroup = CreateGroup()
    udg_EventAttribute = 0
    udg_EventLux = 0
    i = 0
    loop
        exitwhen i > 1
        udg_CC_SecretUnlocked[i] = false
        i = i + 1
    endloop
    udg_CC_SecretNumber = 0
    udg_MeditationLogic = false
    udg_LightIterations = 0
    udg_ItemPickup__Radius = 0
    udg_ItemPickup__AddUnit = false
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Integers[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Distances[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_ReachedDistance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_SpeedUnits[i] = 0
        i = i + 1
    endloop
    udg_JDA_Speed = 0
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Animations[i] = ""
        i = i + 1
    endloop
    udg_JDA_Animation = ""
    udg_JDA_DestroyTrees_Dash = false
    i = 0
    loop
        exitwhen i > 1
        udg_JD_HighSettings[i] = 0
        i = i + 1
    endloop
    udg_JDA_JumpHigh_Distance = 0
    udg_JDA_AnimationSpeed = 0
    udg_JD_Group = CreateGroup()
    i = 0
    loop
        exitwhen i > 1
        udg_JD_RealTimer[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Effect[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_JumpHigh[i] = 0
        i = i + 1
    endloop
    udg_JDA_Collusion = false
    udg_ItemPickup_Index = 0
    udg_ItemPickup_Max = 0
    udg_ItemPickup_Timer = CreateTimer()
    udg_EventDialog = DialogCreate()
    udg_EdemEventDialog = DialogCreate()
    udg_EdemEventType = 0
    udg_CreepSpellType = 0
    udg_BL_Skip = 0
    udg_BL_Times = 0
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Off[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Distance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Speed[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Dmg[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_AoE[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BL_Collision[i] = 0
        i = i + 1
    endloop
    udg_BL_Scale = 0
    udg_BL_Group = CreateGroup()
    udg_BL_Idol = false
    udg_BE_Model = ""
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Bounces[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_SearchAoE[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_CDamage[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_CHeal[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_DamageAddition[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_HealAddition[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Speed[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Height[i] = 0
        i = i + 1
    endloop
    udg_BE_CSizeIncrement = 0
    udg_BE_PosSpecialEffect = ""
    udg_BE_NegSpecialEffect = ""
    udg_BE_MaxIndex = 0
    i = 0
    loop
        exitwhen i > 1
        udg_BE_AbilityIndex[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_DistanceTravelled[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Damage[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Heal[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_SizeIncrement[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_CurrentBounces[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_BE_Distance[i] = 0
        i = i + 1
    endloop
    udg_BE_TotalDistance = 0
    udg_BE_Group = CreateGroup()
    udg_FallenGroup = CreateGroup()
    udg_Combat = false
    i = 0
    loop
        exitwhen i > 1
        udg_ARTInteger[i] = 0
        i = i + 1
    endloop
    udg_SecretGroup = CreateGroup()
    udg_FollowersGroup = CreateGroup()
    udg_DifficultyRate = 1.00
    udg_CustomValues = 0
    udg_Boss2Timer = CreateTimer()
    udg_EM_BossRoom = false
    udg_D_DungeonTier = 0
    udg_SaveLoad_SaveToDisk = false
    udg_SaveLoad_Directory = ""
    udg_SaveLoad_Alphabet = ""
    udg_SaveLoad_CheckName = false
    udg_SaveLoad_Security = false
    udg_SaveLoad_HyphenSpace = 0
    udg_SaveLoad_SeperationChar = ""
    udg_SaveLoad_Lower = ""
    udg_SaveLoad_Number = ""
    udg_SaveLoad_Upper = ""
    udg_SaveLoad_MaxValue = 0
    udg_SaveLoad_HeroCount = 0
    udg_SaveLoad_AbilityCount = 0
    udg_SaveLoad_ItemCount = 0
    udg_SaveLoad_Full = ""
    udg_SaveLoad_Error = ""
    udg_SaveLoad_Base = 0
    i = 0
    loop
        exitwhen i > 1
        udg_SaveLoad_Char[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Load[i] = 0
        i = i + 1
    endloop
    udg_LoadCount = 0
    udg_SaveCount = 0
    i = 0
    loop
        exitwhen i > 1
        udg_Save[i] = 0
        i = i + 1
    endloop
    udg_SaveLoad_Filename = ""
    udg_Code = ""
    udg_SaveLoad_Valid = false
    i = 0
    loop
        exitwhen i > 1
        udg_AS_AbilityStudied[i] = 0
        i = i + 1
    endloop
    udg_TierUnlocked = 0
    i = 0
    loop
        exitwhen i > 1
        udg_SecretUnlocked[i] = 0
        i = i + 1
    endloop
    udg_InitDialog = DialogCreate()
    i = 0
    loop
        exitwhen i > 1
        udg_EM_BossCreate[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_LightOrbs[i] = 0
        i = i + 1
    endloop
    udg_Boss3Timer = CreateTimer()
    udg_Boss3PortalCounter = 0
    udg_Boss3TimerOrder = CreateTimer()
    udg_IG_ItemLVL_Max = 4
    udg_Boss3Pukes = 0
    udg_ImportCode1 = ""
    udg_ImportCode2 = ""
    udg_LoadingTimer = CreateTimer()
    udg_LoadSucces = false
    udg_EM_Encounter = false
    i = 0
    loop
        exitwhen i > 1
        udg_D_RoomDecorScale[i] = 0
        i = i + 1
    endloop
    udg_CS_Bool = false
    udg_CS_Timer = CreateTimer()
    udg_CS_KeeperBool = false
    udg_CS_Reward = 0
    udg_CS_TargetPower = 0
    udg_CS_Round = 0
    udg_ScrollTimer = CreateTimer()
    udg_CinematicTimer = CreateTimer()
    i = 0
    loop
        exitwhen i > 1
        udg_EM_LevelCV[i] = 0
        i = i + 1
    endloop
    udg_ImportCode3 = ""
    i = 0
    loop
        exitwhen i > 1
        udg_EM_LevelDiscovered[i] = 0
        i = i + 1
    endloop
    udg_ImportCode4 = ""
    udg_MapBossDialog = DialogCreate()
    udg_EM_BossEnterDialog = 0
    udg_EM_TargetCV = 0
    udg_AS_Points = 0
    udg_SaveTimer2 = CreateTimer()
    udg_SaveTimer = CreateTimer()
    udg_SaveTimer3 = CreateTimer()
    udg_SaveTimer4 = CreateTimer()
    udg_SaveTimer5 = CreateTimer()
    udg_ComboSpawnTimer = CreateTimer()
    udg_ComboSpawnAllowed = false
    i = 0
    loop
        exitwhen i > 1
        udg_EdemEventBool[i] = false
        i = i + 1
    endloop
    udg_DungeonColdTimer = CreateTimer()
    udg_DungeonColdLevel = 0
    udg_DungeonDarkTimer = CreateTimer()
    udg_Autosave = 0
    udg_AutosaveBool = false
    i = 0
    loop
        exitwhen i > 1
        udg_QG_Count[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_QG_ObjectiveStateMax[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_QG_ObjectiveState[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_QG_CountMax[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_QG_ObjectiveName[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_QG_Objective[i] = ""
        i = i + 1
    endloop
    udg_EventSucces = false
    udg_EX_Level_Base = 0
    udg_EX_Exp_Base = 0
    udg_EX_LevelUp = 0
    udg_EX_Rate = 1.00
    udg_QG_QuestCompleted = 0
    udg_CS_RewardReal = 0
    udg_DungeonDeadlyCleansing = 0
    i = 0
    loop
        exitwhen i > 1
        udg_IG_ItemEnchant[i] = 0
        i = i + 1
    endloop
    udg_SB_Skip = 0
    udg_SB_Times = 0
    i = 0
    loop
        exitwhen i > 1
        udg_SB_On[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Level[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Distance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Speed[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Damage[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Spam[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_SB_Group[i] = CreateGroup()
        i = i + 1
    endloop
    udg_KB_Skip = 0
    udg_KB_Times = 0
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Off[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Distance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Speed[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Spam[i] = 0
        i = i + 1
    endloop
    udg_KB_Bool = false
    udg_IG_ItemRandom = 0
endfunction

function InitCustomTriggers
    InitTrig_Initialisation()
    InitTrig_Initialisation_Elapsed()
    InitTrig_Initialisation_Dialog()
    InitTrig_Variables()
    InitTrig_Game_Save()
    InitTrig_Game_Save_Timer()
    InitTrig_CodeGen_Init()
    InitTrig_CodeGen_Save()
    InitTrig_CodeGen_Save_2()
    InitTrig_CodeGen_Save_3()
    InitTrig_CodeGen_Save_4()
    InitTrig_CodeGen_Load()
    InitTrig_CodeGen_Load_2()
    InitTrig_CodeGen_Load_3()
    InitTrig_CodeGen_Load_4()
    InitTrig_CodeGen_Other()
    InitTrig_CodeGen_Abilities()
    InitTrig_CodeGen_Dungeon()
    InitTrig_Loading_Succes()
    InitTrig_Map_Enter()
    InitTrig_Map_Generate()
    InitTrig_Map_Buttons()
    InitTrig_Map_Boss_Button()
    InitTrig_Map_Move()
    InitTrig_Map_Choose()
    InitTrig_Map_Events()
    InitTrig_Map_Events_Buttons()
    InitTrig_Edemor_Start()
    InitTrig_Edemor_Process()
    InitTrig_Edemor_Periodic()
    InitTrig_Edemor_Transparent()
    InitTrig_Edemor_Check()
    InitTrig_Edemor_Exit()
    InitTrig_Coliseum_Start()
    InitTrig_Keeper_Appear()
    InitTrig_Keeper_Transparent()
    InitTrig_Keeper_Look()
    InitTrig_Coliseum_Spawn()
    InitTrig_Coliseum_Target_Kill()
    InitTrig_Coliseum_Exit()
    InitTrig_Gen_Start()
    InitTrig_Gen_Cells()
    InitTrig_Gen_Rooms_Timer()
    InitTrig_Gen_Rooms()
    InitTrig_Gen_Rooms_Walls()
    InitTrig_Gen_Rooms_Doors()
    InitTrig_Gen_Walls()
    InitTrig_Gen_Hall_Walls()
    InitTrig_Gen_Tiles()
    InitTrig_Gen_Decor_Tiles()
    InitTrig_Gen_Decor_Walls()
    InitTrig_Gen_Decor_Rooms()
    InitTrig_Gen_Creeps_List()
    InitTrig_Gen_Creeps()
    InitTrig_Gen_Creeps_Skills()
    InitTrig_Gen_Final()
    InitTrig_Gen_Events()
    InitTrig_Gen_Unpause()
    InitTrig_Gen_Exit()
    InitTrig_Gen_Boss()
    InitTrig_Pause_Off()
    InitTrig_Events_Elapsed()
    InitTrig_Events_Buttons()
    InitTrig_Dungeon_Cold()
    InitTrig_Dungeon_Cold_Hearth()
    InitTrig_Dungeon_Cold_Text()
    InitTrig_Dungeon_Dark()
    InitTrig_Dungeon_Dark_Periodic()
    InitTrig_Dungeon_Battle_Portal()
    InitTrig_Dungeon_Deadly()
    InitTrig_IG_Generate()
    InitTrig_IG_Take()
    InitTrig_IG_Drop()
    InitTrig_IG_Text()
    InitTrig_Core_Select()
    InitTrig_Core_Secret_Select()
    InitTrig_Core_Put_Ingredient()
    InitTrig_Core_Recycle()
    InitTrig_Core_Create()
    InitTrig_Core_Start_Timer()
    InitTrig_Core_Timer()
    InitTrig_Core_Item_Pickup()
    InitTrig_Talent_Kill()
    InitTrig_Talent_Periodic()
    InitTrig_Combo_Ability_Use()
    InitTrig_Combo_Spawn_Creeps()
    InitTrig_Combo_Spawn_Hero()
    InitTrig_Combo_Spawn_Timer()
    InitTrig_Combo_Spawn_Timer_Expires()
    InitTrig_Combo_Spawn_Hero_Timer()
    InitTrig_Combo_Disappear()
    InitTrig_Combat_Start()
    InitTrig_Combat_Damage()
    InitTrig_Combat_Timer()
    InitTrig_Combat_Timer_2()
    InitTrig_Secret_Search()
    InitTrig_Secret_Found()
    InitTrig_Enter_Dialog()
    InitTrig_Escape_Initiate()
    InitTrig_Escape_Guardian_Kill()
    InitTrig_Escape_Dialog_Dummy()
    InitTrig_Escape_Dialog()
    InitTrig_Dungeon_Room_Leave()
    InitTrig_Edemium_Portals()
    InitTrig_Edemium_Portals_Cooldown()
    InitTrig_Edemium_Difficulty_Dialog()
    InitTrig_Edemium_Difficulty_Buttons()
    InitTrig_Edemium_Hero_Dies()
    InitTrig_Creep_Lead_Timer()
    InitTrig_Trap_Periodic_Explosion()
    InitTrig_Trap_Periodic()
    InitTrig_Decorations_Click()
    InitTrig_Chest_Unlock()
    InitTrig_Chest_Unlock_Button()
    InitTrig_Chest_Reward()
    InitTrig_Trap_Effect()
    InitTrig_QG_Generate()
    InitTrig_QG_Completion_Check()
    InitTrig_QG_Change_Text()
    InitTrig_Creep_Kill()
    InitTrig_Creep_Exp()
    InitTrig_Creep_Kill_Reward()
    InitTrig_Creep_Kill_Recipes()
    InitTrig_Creep_Skills_Cast()
    InitTrig_Creep_Skills()
    InitTrig_Creep_Attacked()
    InitTrig_Creep_Attacking()
    InitTrig_Creep_Fallen_End_Cast()
    InitTrig_Creep_Fallen_Spawn()
    InitTrig_Izurods_Damage()
    InitTrig_Flying_Missile_Setings()
    InitTrig_Flying_Missile_Loop()
    InitTrig_Boss_Creep_Spawn()
    InitTrig_Boss_Kill_Check()
    InitTrig_Boss_Units_Remove()
    InitTrig_Boss_Casts()
    InitTrig_Boss_I_Throw()
    InitTrig_Boss_II_Throw()
    InitTrig_Boss_II_Phase_2_Init()
    InitTrig_Boss_II_Channel_Init()
    InitTrig_Boss_II_Channel_Periodic()
    InitTrig_Boss_II_Channel_Timer()
    InitTrig_Boss_III_Creep_Spawn()
    InitTrig_Boss_III_Portal_Spawn()
    InitTrig_Boss_III_Portal_Use()
    InitTrig_Boss_III_Portal_Abort()
    InitTrig_Boss_III_Portal_Timer()
    InitTrig_Boss_III_Portal_Damage()
    InitTrig_Boss_III_Attacks()
    InitTrig_Boss_III_Puke_Rain_Init()
    InitTrig_Boss_III_Phase_2_Init()
    InitTrig_Boss_III_Phase_3_Init()
    InitTrig_Boss_III_Puke_Rain()
    InitTrig_Boss_III_Explode_Damage()
    InitTrig_Boss_III_Portal_Timer_Order()
    InitTrig_Meditation_Cast()
    InitTrig_Meditation_Turn_Off()
    InitTrig_Meditation_Heal()
    InitTrig_Sprint_Cast()
    InitTrig_Sprint_Timer()
    InitTrig_Sprint_Energy()
    InitTrig_Abilities_Info()
    InitTrig_Abilities_Study()
    InitTrig_Abilities_Activate()
    InitTrig_Abilities_Deactivate()
    InitTrig_Abilities_Remove()
    InitTrig_Abilities_Effect()
    InitTrig_Abilities_Effects()
    InitTrig_Effect_1_Heal()
    InitTrig_Effect_1_Timer()
    InitTrig_Effect_2_Timer()
    InitTrig_Effect_3_Use()
    InitTrig_Effect_4_Vampirism()
    InitTrig_Effect_4_Timer()
    InitTrig_Effect_6_Periodic()
    InitTrig_Effect_8_Config()
    InitTrig_Effect_8_Cast()
    InitTrig_Effect_8_Loop()
    InitTrig_Effect_9_Periodic()
    InitTrig_Effect_9_Stop()
    InitTrig_Effect_11_Timer()
    InitTrig_Effect_12_Periodic()
    InitTrig_Damage_Effects()
    InitTrig_Unit_Indexer()
    InitTrig_Damage_Engine()
    InitTrig_Crit_Specialeffect()
    InitTrig_Augment_Info()
    InitTrig_Augment_Buy()
    InitTrig_WhosYourDaddy()
    InitTrig_GreedIsGood()
    InitTrig_Camera_Hero()
    InitTrig_Camera_Tree()
    InitTrig_Camera_Fix()
    InitTrig_Camera_Boss()
    InitTrig_Camera_Angle_Increase()
    InitTrig_Camera_Angle_Decrease()
    InitTrig_Camera_Increase()
    InitTrig_Camera_Decrease()
    InitTrig_Trees_Camera_Off()
    InitTrig_Trees_Choose_ESC()
    InitTrig_Enter_Regions()
    InitTrig_Leave_Hero_Regions()
    InitTrig_Leave_Core()
    InitTrig_Core_Autosave()
    InitTrig_Attributes_Multiboard()
    InitTrig_Hero_Levelup()
    InitTrig_Dummy_Remove()
    InitTrig_Music_Edemium()
    InitTrig_Music_Castle()
    InitTrig_Trees_Specialeffects()
    InitTrig_Tile_Damage()
    InitTrig_Fade_Loop()
    InitTrig_Edemium_Transparent()
    InitTrig_Follower_Movement()
    InitTrig_Follower_Dies()
    InitTrig_Item_Disperse()
    InitTrig_Item_Pickup()
    InitTrig_Item_Type_System()
    InitTrig_Onkie_Sells()
    InitTrig_Onkie_List()
    InitTrig_Poison_Damage()
    InitTrig_Poison_Timer()
    InitTrig_Magic_Timer()
    InitTrig_Scroll_Pickup()
    InitTrig_Scroll_Timer()
    InitTrig_Scroll_Periodic()
    InitTrig_Scroll_Use()
    InitTrig_Armor_Use()
    InitTrig_Talisman_Use()
    InitTrig_Lightspeed_Loop()
    InitTrig_Knockback_System()
    InitTrig_Tutorial01()
    InitTrig_Tutorial02()
    InitTrig_Tutorial_Initialisation()
    InitTrig_Artefactorium_Damage()
    InitTrig_Artefactorium_Creep_Kill()
    InitTrig_Artefactorium_Spawn()
    InitTrig_Tutorial_Cinematic()
    InitTrig_Cinematic_Transparent()
    InitTrig_Orbs_Spawn()
    InitTrig_Orb_Arc()
    InitTrig_Orbs_System_1()
    InitTrig_Orbs_System_2()
    InitTrig_Item_Pickup_JASS()
    InitTrig_Quest_Progress()
    InitTrig_Exp()
    InitTrig_Check_Lvl()
    InitTrig_Level()
    InitTrig_Scrolls()
    InitTrig_Suicide()
    InitTrig_Unlock_Difficulties()
    InitTrig_Talent_Level()
    InitTrig_Camera_Disable()
    InitTrig_Set_Ingredients()
    InitTrig_Add_Ingredients()
    InitTrig_Unhide_Recipes()
    InitTrig_God_Mode()
    InitTrig_Boss()
    InitTrig_Attributes()
    InitTrig_Item_Generate()
    InitTrig_Item_Clear()
    InitTrig_Ability_Points()
    InitTrig_Item_Max_Lvl()
    InitTrig_Heal()
    InitTrig_Damage()
    InitTrig_ChanceCrit()
    InitTrig_ChanceBlock()
    InitTrig_Ending_Init()
    InitTrig_Ending_Dialogue_1()
    InitTrig_Ending_Dialogue_2()
    InitTrig_Ending_Dialogue_3()
    InitTrig_Bad_Ending_Good_Job()
    InitTrig_Edemor_Transparent_2()
endfunction

function main
    InitGlobals()
    InitCustomTriggers()

    gg_unit_n006_0028 = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), 0x6E303036, -1350.2, -22409.8, 271.072)
    ExecuteFunc("GUI__Init")
    ConditionalTriggerExecute(gg_trg_Initialisation)
    ConditionalTriggerExecute(gg_trg_Variables)
    ConditionalTriggerExecute(gg_trg_CodeGen_Init)
    ConditionalTriggerExecute(gg_trg_Effect_8_Config)
    ConditionalTriggerExecute(gg_trg_Unit_Indexer)
endfunction

function config
    SetGamePlacement(MAP_PLACEMENT_USE_MAP_SETTINGS)
endfunction
