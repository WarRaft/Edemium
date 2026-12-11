// The UI's frames (Reforged's natives; UjAPI's origin frames past
// Reforged's): wc3-run's jvm gives them on 1.26a.
type framehandle extends handle
type originframetype extends handle
type framepointtype extends handle
native ConvertOriginFrameType takes integer i returns originframetype
native ConvertFramePointType takes integer i returns framepointtype
native BlzGetOriginFrame takes originframetype frameType, integer index returns framehandle
native BlzGetFrameByName takes string name, integer createContext returns framehandle
native BlzFrameSetPoint takes framehandle frame, framepointtype point, framehandle relative, framepointtype relativePoint, real x, real y returns nothing
native BlzFrameSetAbsPoint takes framehandle frame, framepointtype point, real x, real y returns nothing
native BlzFrameClearAllPoints takes framehandle frame returns nothing
native BlzFrameSetAllPoints takes framehandle frame, framehandle relative returns nothing
native BlzFrameSetSize takes framehandle frame, real width, real height returns nothing
native BlzFrameGetWidth takes framehandle frame returns real
native BlzFrameGetHeight takes framehandle frame returns real
native BlzFrameSetVisible takes framehandle frame, boolean visible returns nothing
native BlzGetLocalClientWidth takes nothing returns integer
native BlzGetLocalClientHeight takes nothing returns integer
native BlzEnableCursor takes boolean enable returns nothing
constant originframetype ORIGIN_FRAME_GAME_UI = ConvertOriginFrameType(0)
constant originframetype ORIGIN_FRAME_COMMAND_BUTTON = ConvertOriginFrameType(1)
constant originframetype ORIGIN_FRAME_HERO_BAR = ConvertOriginFrameType(2)
constant originframetype ORIGIN_FRAME_HERO_BUTTON = ConvertOriginFrameType(3)
constant originframetype ORIGIN_FRAME_HERO_HP_BAR = ConvertOriginFrameType(4)
constant originframetype ORIGIN_FRAME_HERO_MANA_BAR = ConvertOriginFrameType(5)
constant originframetype ORIGIN_FRAME_ITEM_BUTTON = ConvertOriginFrameType(7)
constant originframetype ORIGIN_FRAME_MINIMAP = ConvertOriginFrameType(8)
constant originframetype ORIGIN_FRAME_MINIMAP_BUTTON = ConvertOriginFrameType(9)
constant originframetype ORIGIN_FRAME_SYSTEM_BUTTON = ConvertOriginFrameType(10)
constant originframetype ORIGIN_FRAME_PORTRAIT = ConvertOriginFrameType(16)
constant originframetype ORIGIN_FRAME_WORLD_FRAME = ConvertOriginFrameType(17)
constant originframetype ORIGIN_FRAME_TIME_OF_DAY_INDICATOR = ConvertOriginFrameType(23)
constant originframetype ORIGIN_FRAME_INFO_BAR = ConvertOriginFrameType(26)
constant originframetype ORIGIN_FRAME_RESOURCE_BAR = ConvertOriginFrameType(28)
constant originframetype ORIGIN_FRAME_UPPERBUTTON_BAR = ConvertOriginFrameType(31)
constant originframetype ORIGIN_FRAME_PEON_BAR = ConvertOriginFrameType(33)
constant framepointtype FRAMEPOINT_TOPLEFT = ConvertFramePointType(0)
constant framepointtype FRAMEPOINT_TOP = ConvertFramePointType(1)
constant framepointtype FRAMEPOINT_TOPRIGHT = ConvertFramePointType(2)
constant framepointtype FRAMEPOINT_LEFT = ConvertFramePointType(3)
constant framepointtype FRAMEPOINT_CENTER = ConvertFramePointType(4)
constant framepointtype FRAMEPOINT_RIGHT = ConvertFramePointType(5)
constant framepointtype FRAMEPOINT_BOTTOMLEFT = ConvertFramePointType(6)
constant framepointtype FRAMEPOINT_BOTTOM = ConvertFramePointType(7)
constant framepointtype FRAMEPOINT_BOTTOMRIGHT = ConvertFramePointType(8)
integer udg_CameraDistance = 0
dialog udg_TeleportDialog = null
button array udg_DialogButton
integer udg_UDex = 0
integer array udg_UnitIndexLock
integer array udg_UDexPrev
integer array udg_UDexNext
real udg_UnitIndexEvent = 0
unit array udg_UDexUnits
integer udg_UDexRecycle = 0
boolean udg_UnitIndexerEnabled = false
integer udg_UDexWasted = 0
integer udg_UDexGen = 0
integer udg_DamageBlockingAbility = 0
integer udg_DamageTypeSpell = 0
integer udg_DamageTypeDOT = 0
integer udg_DamageTypeRanged = 0
unit udg_TempUnit = null
integer udg_DmgEvN = 0
unit array udg_DmgEvStack
real udg_DamageEventAmount = 0
unit udg_DamageEventSource = null
unit udg_DamageEventTarget = null
real udg_DamageEventPrevAmt = 0
boolean udg_DamageEventExplodesUnit = false
boolean udg_DamageEventOverride = false
real udg_DamageModifierEvent = 0
real udg_DamageEvent = 0
real udg_DmgEvLife = 0
trigger udg_DamageEventTrigger = null
integer udg_DmgTypPrev = 0
integer udg_DamageEventType = 0
boolean array udg_UnitDamageRegistered
integer udg_DamageEventsWasted = 0
timer udg_DmgEvTimer = null
real udg_ChanceCrit = 0
real udg_ChanceBlock = 0
integer udg_CameraMax = 0
integer udg_CameraMin = 0
integer udg_ItemInt = 0
integer udg_Slot_Integer = 0
real udg_AbilityPower = 0
integer udg_RandomNumber = 0
location udg_Point = null
unit udg_Target = null
group udg_UnitGroup = null
integer udg_AbilityEnergyRegen = 0
integer udg_D_CreepsTotal = 0
dialog udg_LeaveDialog = null
button udg_LeaveButton = null
boolean udg_Dead = false
group udg_FadeSystemGroup = null
boolean udg_TempBool = false
integer udg_FadeUnitKey = 0
hashtable udg_FadeSystemHash = null
integer udg_CameraAngle = 0
camerasetup udg_Camera = null
destructable array udg_MagneticField
integer array udg_ER_Creeps
boolean array udg_AbilityLogic
unit array udg_ChestKeyOwner
effect array udg_ChestKeyEffect
integer udg_ChestDust = 0
integer array udg_BackpackScrolls
real udg_RewardDustReal = 0
real array udg_Offset
integer array udg_BackpackPotions
location udg_Point2 = null
integer udg_Difficulty = 0
dialog udg_DifficultyDialog = null
integer array udg_DifficultyDamage
real udg_Transparent = 0
group udg_UnitGroupPlayer = null
timer udg_PauseTimer = null
unit udg_Arct = null
integer array udg_AugmentCost
multiboard udg_AttributesBoard = null
real udg_ChanceCritBase = 0
real udg_ChanceBlockBase = 0
timer udg_TimerPilgrim = null
lightning udg_Lead = null
timer udg_TimerLead = null
texttag array udg_GiftText
location udg_D_Point1 = null
group udg_D_Pick = null
unit udg_D_Cell = null
integer udg_D_Rooms = 0
integer udg_D_Portals = 0
boolean array udg_D_PortalLogic
group udg_D_Pick2 = null
unit udg_D_CellPrevious = null
unit array udg_D_CellNumber
location udg_D_Point2 = null
location udg_D_PointOffset = null
timer udg_D_Timer = null
integer udg_D_WallType = 0
integer array udg_D_CreepType
integer udg_D_Walls = 0
timer udg_D_TimerPortals = null
unit udg_D_Exit = null
real udg_CameraTurn = 0
effect udg_Starfall = null
region udg_Region1 = null
region udg_Region2 = null
region udg_Region3 = null
region udg_Region4 = null
region udg_Region5 = null
location udg_CO_Point = null
location udg_CO_Point2 = null
unit array udg_CO_AttackingUnit
unit array udg_CO_OpportunityUnit
group udg_CO_UnitGroup = null
integer udg_CO_Ability = 0
group udg_CO_UnitGroup2 = null
integer udg_CO_Combo = 0
integer array udg_CO_ComboSeries
timer udg_CO_CombatTimer = null
integer udg_CO_CustomValue = 0
timer udg_CO_CombatTimer2 = null
integer udg_D_Torches = 0
integer udg_CO_Power = 0
integer udg_D_ChestType = 0
unit array udg_AntiCheatUnit
integer udg_MeditationPower = 0
effect udg_MeditationEffect = null
real udg_CO_Time = 0
integer array udg_DifficultySpeed
integer udg_D_Chests = 0
location udg_D_PointChest = null
integer udg_D_ChestsMax = 0
texttag array udg_AS_TextNumber
boolean array udg_AS_Logic
integer array udg_AS_Value
integer array udg_AS_Effect
integer udg_AS_SeriesNumber = 0
unit udg_AS_EnemyTarget = null
boolean udg_CO_Damage = false
integer array udg_AS_AbilityLVL
integer array udg_AS_AbilityEXP
integer array udg_AS_AbilityLVL_Base
integer array udg_AS_AbilityEXP_Base
timer udg_CO_Timer = null
boolean udg_SprintLogic = false
integer udg_AS_EffectNumber = 0
integer udg_AS_AbilityCountLVL = 0
integer udg_AS_AbilityCountLVL_Base = 0
integer udg_AS_Points_Base = 0
timer udg_AS_TimerEffect1 = null
dialog udg_ChestDialog = null
button udg_ChestButtonEnergy = null
unit udg_Chest = null
integer udg_ChestEnergy = 0
string array udg_AS_Name
unit udg_D_Guardian = null
integer array udg_IG_ItemType
integer array udg_IG_ItemAT_ATK_L
integer array udg_IG_ItemAT_ATK_R
integer array udg_IG_ItemAT_DEF
integer udg_IG_RandomNumber = 0
location udg_IG_Point = null
string array udg_IG_ItemAtt
string udg_IG_ItemCode
integer array udg_IG_ItemValue
integer array udg_IG_ItemAT_HP_A
integer array udg_IG_ItemAT_HP_T
integer array udg_IG_ItemAT_MP
integer array udg_IG_ItemAT_REG
integer array udg_IG_ItemAT_SPD
integer udg_IG_ItemQuality = 0
timer udg_SprintTimer = null
integer array udg_IG_ItemModelW_R
integer array udg_IG_ItemModelW_L
integer array udg_IG_ItemModelA
region udg_Region6 = null
region udg_Region7 = null
effect udg_AR_SealEffect = null
unit udg_D_CellLast = null
unit udg_EM_Target = null
destructable udg_EM_Effect = null
boolean udg_EM_Bool = false
integer udg_EM_Cost = 0
integer udg_EM_Generate = 0
unit udg_EM_BossLevel = null
integer array udg_ART
integer array udg_AugmentLevel
integer udg_AugmentPrice = 0
integer udg_AugmentValue = 0
unit udg_IG_Monster = null
integer udg_EM_EncounterChance = 0
button udg_LeaveButton2 = null
boolean udg_EnchantingRoom = false
timer udg_AS_TimerEffect4 = null
group udg_AS_Effect8Group = null
timer udg_AS_TimerEffect8 = null
integer udg_AS_Effect9Count = 0
integer udg_AS_Effect9Count2 = 0
boolean udg_AS_Effect10 = false
unit udg_AS_Effect10Unit = null
boolean udg_AS_Effect2 = false
timer udg_AS_TimerEffect2 = null
boolean udg_AS_Effect11 = false
effect udg_AS_Effect11SE = null
timer udg_AS_TimerEffect11 = null
boolean udg_OnkieRoom = false
boolean udg_ER_Logic = false
integer udg_ER_Reward = 0
integer udg_ER_Count = 0
real udg_ER_RewardReal = 0
boolean array udg_Tutorial
unit udg_TutorialCreep = null
boolean udg_Training = false
item udg_IG_InfoItem = null
boolean udg_IG_InfoBool = false
dialog udg_EndingDialog = null
integer udg_DamageEventAmountINT = 0
boolean array udg_EM_BossDead
unit udg_EM_BossUnit = null
location udg_CinematicPosition = null
location udg_Boss_Ability_Point = null
effect array udg_CO_SweapEffect
boolean udg_CO_LeftWeapon = false
timer udg_TrapTimer = null
integer udg_CO_Effect6Power = 0
effect array udg_CO_Effect6Sweep
real udg_AbilityPowerEnergy = 0
effect array udg_CreepCastEffect
integer udg_IG_ItemEffect_Helmet = 0
integer udg_IG_ItemEffect_Pauldrons = 0
boolean array udg_EM_Boss
leaderboard udg_HandleBoard = null
boolean array udg_TutorialHint
boolean udg_TutorialHintsOn = false
boolean array udg_Difficulty_Unlocked
unit array udg_Secrets_Rune
string array udg_IG_ItemEnchantName
effect array udg_IG_ItemEnchantEffect
integer array udg_IG_ItemEnchantInt
timer udg_LoadTimer = null
button udg_ChestButtonKey = null
group udg_PoisonGroup = null
timer udg_PoisonTimer = null
boolean udg_EnchantCritBool = false
timer udg_EnchantCritTimer = null
region udg_Region8 = null
region udg_Region9 = null
region udg_Region10 = null
region udg_Region11 = null
integer array udg_CC_Ingredient
integer array udg_CC_IngredientItem
integer udg_CC_ItemLevel = 0
integer array udg_CC_IngredientAdded
string array udg_CC_IngredientName
timer udg_CC_Timer = null
effect udg_CC_Effect = null
leaderboard udg_CO_ComboBoard = null
boolean udg_Artefactorium = false
timer udg_D_Timer2 = null
group udg_D_Pick3 = null
timer udg_D_Timer3 = null
location udg_D_PointOffsetDoors = null
timer udg_D_TimerFinal = null
integer udg_CC_IngredientDrop = 0
timer udg_AS_TimerEffect9 = null
group udg_AS_Effect9Group = null
button array udg_EventButton
location udg_TargetPoint = null
group udg_EM_EventGroup = null
integer udg_EventAttribute = 0
integer udg_EventLux = 0
boolean array udg_CC_SecretUnlocked
integer array udg_SecretsList
integer udg_CC_SecretNumber = 0
boolean udg_MeditationLogic = false
integer udg_LightIterations = 0
unit udg_ItemPickup__Unit = null
real udg_ItemPickup__Radius = 0
boolean udg_ItemPickup__AddUnit = false
integer array udg_JD_Integers
location array udg_JD_TempPoint
unit udg_JDA_Unit = null
real array udg_JD_Distances
location udg_JDA_TargetPoint = null
real array udg_JD_ReachedDistance
real array udg_JD_SpeedUnits
real udg_JDA_Speed = 0
unit array udg_JD_Unit
real array udg_JD_Angle
string array udg_JD_Animations
string udg_JDA_Animation
boolean udg_JDA_DestroyTrees_Dash = false
real array udg_JD_HighSettings
real udg_JDA_JumpHigh_Distance = 0
real udg_JDA_AnimationSpeed = 0
group udg_JD_Group = null
real array udg_JD_RealTimer
string array udg_JD_Effect
real array udg_JD_JumpHigh
boolean udg_JDA_Collusion = false
integer udg_ItemPickup_Index = 0
integer udg_ItemPickup_Max = 0
rect array udg_ItemPickup_Rect
unit array udg_ItemPickup_Unit
timer udg_ItemPickup_Timer = null
dialog udg_EventDialog = null
dialog udg_EdemEventDialog = null
button array udg_EdemEventButton
integer udg_EdemEventType = 0
integer udg_CreepSpellType = 0
integer array udg_CreepSkillGiant
location array udg_Creep_Cast_Point
location array udg_Creep_Strike_Point
integer udg_BL_Skip = 0
integer udg_BL_Times = 0
boolean array udg_BL_Off
unit array udg_BL_Hero
location array udg_BL_Point
real array udg_BL_Angle
real array udg_BL_Distance
real array udg_BL_Speed
real array udg_BL_Dmg
real array udg_BL_AoE
real array udg_BL_Collision
real udg_BL_Scale = 0
unit array udg_BL_Missile
effect array udg_BL_Effect1
effect array udg_BL_Effect2
integer udg_BL = 0
group udg_BL_Group = null
boolean udg_BL_Idol = false
integer udg_BE_DummyType = 0
string udg_BE_Model
integer array udg_BE_Bounces
real array udg_BE_SearchAoE
real array udg_BE_CDamage
real array udg_BE_CHeal
real array udg_BE_DamageAddition
real array udg_BE_HealAddition
real array udg_BE_Speed
real array udg_BE_Height
real udg_BE_CSizeIncrement = 0
string udg_BE_PosSpecialEffect
string udg_BE_NegSpecialEffect
damagetype udg_BE_DamageType = null
attacktype udg_BE_AttackType = null
location udg_BE_TempPoint = null
unit udg_BE_PreloadUnit = null
integer udg_BE_MaxIndex = 0
unit array udg_BE_Caster
unit array udg_BE_Target
integer array udg_BE_AbilityIndex
real array udg_BE_DistanceTravelled
real array udg_BE_Damage
real array udg_BE_Heal
real array udg_BE_SizeIncrement
integer array udg_BE_CurrentBounces
player array udg_BE_Player
location udg_BE_TempPoint2 = null
location udg_BE_TempPoint3 = null
real array udg_BE_Angle
unit array udg_BE_Dummy
effect array udg_BE_FX
integer udg_BE_TempIndex = 0
real array udg_BE_Distance
real udg_BE_TotalDistance = 0
group udg_BE_Group = null
unit udg_BE_PickedUnits = null
group udg_FallenGroup = null
boolean udg_Combat = false
texttag array udg_CC_SecretLevel
unit array udg_CC_SecretUnit
integer array udg_ARTInteger
group udg_SecretGroup = null
group udg_FollowersGroup = null
real udg_DifficultyRate = 0
integer udg_CustomValues = 0
timer udg_Boss2Timer = null
boolean udg_EM_BossRoom = false
integer udg_D_DungeonTier = 0
integer array udg_D_WallTierType
integer array udg_D_WallTierTypeRoom
integer udg_D_TextureType = 0
boolean udg_SaveLoad_SaveToDisk = false
string udg_SaveLoad_Directory
string udg_SaveLoad_Alphabet
boolean udg_SaveLoad_CheckName = false
boolean udg_SaveLoad_Security = false
integer udg_SaveLoad_HyphenSpace = 0
string udg_SaveLoad_SeperationChar
string udg_SaveLoad_Lower
string udg_SaveLoad_Number
string udg_SaveLoad_Upper
integer udg_SaveLoad_MaxValue = 0
integer array udg_SaveLoad_Hero
integer udg_SaveLoad_HeroCount = 0
integer udg_SaveLoad_AbilityCount = 0
integer array udg_SaveLoad_Item
integer udg_SaveLoad_ItemCount = 0
string udg_SaveLoad_Full
string udg_SaveLoad_Error
integer udg_SaveLoad_Base = 0
string array udg_SaveLoad_Char
integer array udg_Load
integer udg_LoadCount = 0
integer udg_SaveCount = 0
unit udg_Hero = null
integer array udg_Save
string udg_SaveLoad_Filename
string udg_Code
boolean udg_SaveLoad_Valid = false
item udg_Item = null
item array udg_LoadedItem
integer array udg_AS_AbilityStudied
integer udg_TierUnlocked = 0
integer array udg_SecretUnlocked
integer array udg_D_WallTierTypeDoor
dialog udg_InitDialog = null
boolean array udg_EM_BossCreate
integer array udg_LightOrbs
timer udg_Boss3Timer = null
unit udg_Boss3Portal = null
lightning udg_Boss3PortalEffect = null
integer udg_Boss3PortalCounter = 0
timer udg_Boss3TimerOrder = null
integer udg_IG_ItemLVL_Max = 0
integer udg_Boss3Pukes = 0
string udg_ImportCode1
string udg_ImportCode2
timer udg_LoadingTimer = null
boolean udg_LoadSucces = false
boolean udg_EM_Encounter = false
integer array udg_D_RoomDecorType
real array udg_D_RoomDecorScale
boolean udg_CS_Bool = false
timer udg_CS_Timer = null
boolean udg_CS_KeeperBool = false
unit udg_CS_TargetUnit = null
integer array udg_CS_TargetUnitType
integer udg_CS_Reward = 0
integer udg_CS_TargetPower = 0
integer udg_CS_Round = 0
timer udg_ScrollTimer = null
timer udg_CinematicTimer = null
integer array udg_EM_LevelCV
string udg_ImportCode3
integer array udg_EM_LevelDiscovered
string udg_ImportCode4
dialog udg_MapBossDialog = null
button array udg_MapBossButton
integer udg_EM_BossEnterDialog = 0
integer udg_EM_TargetCV = 0
integer udg_AS_Points = 0
timer udg_SaveTimer2 = null
timer udg_SaveTimer = null
timer udg_SaveTimer3 = null
timer udg_SaveTimer4 = null
timer udg_SaveTimer5 = null
timer udg_ComboSpawnTimer = null
boolean udg_ComboSpawnAllowed = false
boolean array udg_EdemEventBool
timer udg_DungeonColdTimer = null
integer udg_DungeonColdLevel = 0
texttag udg_DungeonColdText = null
timer udg_DungeonDarkTimer = null
timerdialog udg_DungeonDarkTimerWindow = null
integer udg_Autosave = 0
boolean udg_AutosaveBool = false
integer array udg_QG_Count
integer array udg_QG_ObjectiveStateMax
integer array udg_QG_ObjectiveState
integer array udg_QG_CountMax
string array udg_QG_ObjectiveName
string array udg_QG_Objective
boolean udg_EventSucces = false
integer udg_EX_Level_Base = 0
integer udg_EX_Exp_Base = 0
integer udg_EX_LevelUp = 0
questitem array udg_QG_Requirement
real udg_EX_Rate = 0
integer udg_QG_QuestCompleted = 0
real udg_CS_RewardReal = 0
location udg_PointCleansing = null
integer udg_DungeonDeadlyCleansing = 0
integer array udg_IG_ItemEnchant
integer udg_SB_Skip = 0
integer udg_SB_Times = 0
boolean array udg_SB_On
unit array udg_SB_Hero
integer array udg_SB_Level
location array udg_SB_Point
real array udg_SB_Distance
real array udg_SB_Angle
real array udg_SB_Speed
real array udg_SB_Damage
integer array udg_SB_Spam
integer udg_SB = 0
group array udg_SB_Group
location array udg_KB_Point
integer udg_KB_Skip = 0
integer udg_KB_Times = 0
boolean array udg_KB_Off
unit array udg_KB_Target
real array udg_KB_Angle
real array udg_KB_Distance
real array udg_KB_Speed
integer array udg_KB_Spam
integer udg_KB = 0
effect udg_SB_Effect = null
boolean udg_KB_Bool = false
integer udg_IG_ItemRandom = 0
location udg_PointTalisman = null
trigger gg_trg_Initialisation = null
trigger gg_trg_Initialisation_Elapsed = null
trigger gg_trg_Initialisation_Dialog = null
trigger gg_trg_Variables = null
trigger gg_trg_Game_Save = null
trigger gg_trg_Game_Save_Timer = null
trigger gg_trg_CodeGen_Init = null
trigger gg_trg_CodeGen_Save = null
trigger gg_trg_CodeGen_Save_2 = null
trigger gg_trg_CodeGen_Save_3 = null
trigger gg_trg_CodeGen_Save_4 = null
trigger gg_trg_CodeGen_Load = null
trigger gg_trg_CodeGen_Load_2 = null
trigger gg_trg_CodeGen_Load_3 = null
trigger gg_trg_CodeGen_Load_4 = null
trigger gg_trg_CodeGen_Other = null
trigger gg_trg_CodeGen_Abilities = null
trigger gg_trg_CodeGen_Dungeon = null
trigger gg_trg_Loading_Succes = null
trigger gg_trg_Map_Enter = null
trigger gg_trg_Map_Generate = null
trigger gg_trg_Map_Buttons = null
trigger gg_trg_Map_Boss_Button = null
trigger gg_trg_Map_Move = null
trigger gg_trg_Map_Choose = null
trigger gg_trg_Map_Events = null
trigger gg_trg_Map_Events_Buttons = null
trigger gg_trg_Edemor_Start = null
trigger gg_trg_Edemor_Process = null
trigger gg_trg_Edemor_Periodic = null
trigger gg_trg_Edemor_Transparent = null
trigger gg_trg_Edemor_Check = null
trigger gg_trg_Edemor_Exit = null
trigger gg_trg_Coliseum_Start = null
trigger gg_trg_Keeper_Appear = null
trigger gg_trg_Keeper_Transparent = null
trigger gg_trg_Keeper_Look = null
trigger gg_trg_Coliseum_Spawn = null
trigger gg_trg_Coliseum_Target_Kill = null
trigger gg_trg_Coliseum_Exit = null
trigger gg_trg_Gen_Start = null
trigger gg_trg_Gen_Cells = null
trigger gg_trg_Gen_Rooms_Timer = null
trigger gg_trg_Gen_Rooms = null
trigger gg_trg_Gen_Rooms_Walls = null
trigger gg_trg_Gen_Rooms_Doors = null
trigger gg_trg_Gen_Walls = null
trigger gg_trg_Gen_Hall_Walls = null
trigger gg_trg_Gen_Tiles = null
trigger gg_trg_Gen_Decor_Tiles = null
trigger gg_trg_Gen_Decor_Walls = null
trigger gg_trg_Gen_Decor_Rooms = null
trigger gg_trg_Gen_Creeps_List = null
trigger gg_trg_Gen_Creeps = null
trigger gg_trg_Gen_Creeps_Skills = null
trigger gg_trg_Gen_Final = null
trigger gg_trg_Gen_Events = null
trigger gg_trg_Gen_Unpause = null
trigger gg_trg_Gen_Exit = null
trigger gg_trg_Gen_Boss = null
trigger gg_trg_Pause_Off = null
trigger gg_trg_Events_Elapsed = null
trigger gg_trg_Events_Buttons = null
trigger gg_trg_Dungeon_Cold = null
trigger gg_trg_Dungeon_Cold_Hearth = null
trigger gg_trg_Dungeon_Cold_Text = null
trigger gg_trg_Dungeon_Dark = null
trigger gg_trg_Dungeon_Dark_Periodic = null
trigger gg_trg_Dungeon_Battle_Portal = null
trigger gg_trg_Dungeon_Deadly = null
trigger gg_trg_IG_Generate = null
trigger gg_trg_IG_Take = null
trigger gg_trg_IG_Drop = null
trigger gg_trg_IG_Text = null
trigger gg_trg_Core_Select = null
trigger gg_trg_Core_Secret_Select = null
trigger gg_trg_Core_Put_Ingredient = null
trigger gg_trg_Core_Recycle = null
trigger gg_trg_Core_Create = null
trigger gg_trg_Core_Start_Timer = null
trigger gg_trg_Core_Timer = null
trigger gg_trg_Core_Item_Pickup = null
trigger gg_trg_Talent_Kill = null
trigger gg_trg_Talent_Periodic = null
trigger gg_trg_Combo_Ability_Use = null
trigger gg_trg_Combo_Spawn_Creeps = null
trigger gg_trg_Combo_Spawn_Hero = null
trigger gg_trg_Combo_Spawn_Timer = null
trigger gg_trg_Combo_Spawn_Timer_Expires = null
trigger gg_trg_Combo_Spawn_Hero_Timer = null
trigger gg_trg_Combo_Disappear = null
trigger gg_trg_Combat_Start = null
trigger gg_trg_Combat_Damage = null
trigger gg_trg_Combat_Timer = null
trigger gg_trg_Combat_Timer_2 = null
trigger gg_trg_Secret_Search = null
trigger gg_trg_Secret_Found = null
trigger gg_trg_Enter_Dialog = null
trigger gg_trg_Escape_Initiate = null
trigger gg_trg_Escape_Guardian_Kill = null
trigger gg_trg_Escape_Dialog_Dummy = null
trigger gg_trg_Escape_Dialog = null
trigger gg_trg_Dungeon_Room_Leave = null
trigger gg_trg_Edemium_Portals = null
trigger gg_trg_Edemium_Portals_Cooldown = null
trigger gg_trg_Edemium_Difficulty_Dialog = null
trigger gg_trg_Edemium_Difficulty_Buttons = null
trigger gg_trg_Edemium_Hero_Dies = null
trigger gg_trg_Creep_Lead_Timer = null
trigger gg_trg_Trap_Periodic_Explosion = null
trigger gg_trg_Trap_Periodic = null
trigger gg_trg_Decorations_Click = null
trigger gg_trg_Chest_Unlock = null
trigger gg_trg_Chest_Unlock_Button = null
trigger gg_trg_Chest_Reward = null
trigger gg_trg_Trap_Effect = null
trigger gg_trg_QG_Generate = null
trigger gg_trg_QG_Completion_Check = null
trigger gg_trg_QG_Change_Text = null
trigger gg_trg_Creep_Kill = null
trigger gg_trg_Creep_Exp = null
trigger gg_trg_Creep_Kill_Reward = null
trigger gg_trg_Creep_Kill_Recipes = null
trigger gg_trg_Creep_Skills_Cast = null
trigger gg_trg_Creep_Skills = null
trigger gg_trg_Creep_Attacked = null
trigger gg_trg_Creep_Attacking = null
trigger gg_trg_Creep_Fallen_End_Cast = null
trigger gg_trg_Creep_Fallen_Spawn = null
trigger gg_trg_Izurods_Damage = null
trigger gg_trg_Flying_Missile_Setings = null
trigger gg_trg_Flying_Missile_Loop = null
trigger gg_trg_Boss_Creep_Spawn = null
trigger gg_trg_Boss_Kill_Check = null
trigger gg_trg_Boss_Units_Remove = null
trigger gg_trg_Boss_Casts = null
trigger gg_trg_Boss_I_Throw = null
trigger gg_trg_Boss_II_Throw = null
trigger gg_trg_Boss_II_Phase_2_Init = null
trigger gg_trg_Boss_II_Channel_Init = null
trigger gg_trg_Boss_II_Channel_Periodic = null
trigger gg_trg_Boss_II_Channel_Timer = null
trigger gg_trg_Boss_III_Creep_Spawn = null
trigger gg_trg_Boss_III_Portal_Spawn = null
trigger gg_trg_Boss_III_Portal_Use = null
trigger gg_trg_Boss_III_Portal_Abort = null
trigger gg_trg_Boss_III_Portal_Timer = null
trigger gg_trg_Boss_III_Portal_Damage = null
trigger gg_trg_Boss_III_Attacks = null
trigger gg_trg_Boss_III_Puke_Rain_Init = null
trigger gg_trg_Boss_III_Phase_2_Init = null
trigger gg_trg_Boss_III_Phase_3_Init = null
trigger gg_trg_Boss_III_Puke_Rain = null
trigger gg_trg_Boss_III_Explode_Damage = null
trigger gg_trg_Boss_III_Portal_Timer_Order = null
trigger gg_trg_Meditation_Cast = null
trigger gg_trg_Meditation_Turn_Off = null
trigger gg_trg_Meditation_Heal = null
trigger gg_trg_Sprint_Cast = null
trigger gg_trg_Sprint_Timer = null
trigger gg_trg_Sprint_Energy = null
trigger gg_trg_Abilities_Info = null
trigger gg_trg_Abilities_Study = null
trigger gg_trg_Abilities_Activate = null
trigger gg_trg_Abilities_Deactivate = null
trigger gg_trg_Abilities_Remove = null
trigger gg_trg_Abilities_Effect = null
trigger gg_trg_Abilities_Effects = null
trigger gg_trg_Effect_1_Heal = null
trigger gg_trg_Effect_1_Timer = null
trigger gg_trg_Effect_2_Timer = null
trigger gg_trg_Effect_3_Use = null
trigger gg_trg_Effect_4_Vampirism = null
trigger gg_trg_Effect_4_Timer = null
trigger gg_trg_Effect_6_Periodic = null
trigger gg_trg_Effect_8_Config = null
trigger gg_trg_Effect_8_Cast = null
trigger gg_trg_Effect_8_Loop = null
trigger gg_trg_Effect_9_Periodic = null
trigger gg_trg_Effect_9_Stop = null
trigger gg_trg_Effect_11_Timer = null
trigger gg_trg_Effect_12_Periodic = null
trigger gg_trg_Damage_Effects = null
trigger gg_trg_Unit_Indexer = null
trigger gg_trg_Damage_Engine = null
trigger gg_trg_Crit_Specialeffect = null
trigger gg_trg_Augment_Info = null
trigger gg_trg_Augment_Buy = null
trigger gg_trg_WhosYourDaddy = null
trigger gg_trg_GreedIsGood = null
trigger gg_trg_ISeeDeadPeople = null
trigger gg_trg_Camera_Hero = null
trigger gg_trg_Camera_Tree = null
trigger gg_trg_Camera_Fix = null
trigger gg_trg_Camera_Boss = null
trigger gg_trg_Camera_Angle_Increase = null
trigger gg_trg_Camera_Angle_Decrease = null
trigger gg_trg_Camera_Increase = null
trigger gg_trg_Camera_Decrease = null
trigger gg_trg_Trees_Camera_Off = null
trigger gg_trg_Trees_Choose_ESC = null
trigger gg_trg_Enter_Regions = null
trigger gg_trg_Leave_Hero_Regions = null
trigger gg_trg_Leave_Core = null
trigger gg_trg_Core_Autosave = null
trigger gg_trg_Attributes_Multiboard = null
trigger gg_trg_Hero_Levelup = null
trigger gg_trg_Dummy_Remove = null
trigger gg_trg_Music_Edemium = null
trigger gg_trg_Music_Castle = null
trigger gg_trg_Trees_Specialeffects = null
trigger gg_trg_Tile_Damage = null
trigger gg_trg_Fade_Loop = null
trigger gg_trg_Edemium_Transparent = null
trigger gg_trg_Follower_Movement = null
trigger gg_trg_Follower_Dies = null
trigger gg_trg_Item_Disperse = null
trigger gg_trg_Item_Pickup = null
trigger gg_trg_Item_Type_System = null
trigger gg_trg_Onkie_Sells = null
trigger gg_trg_Onkie_List = null
trigger gg_trg_Poison_Damage = null
trigger gg_trg_Poison_Timer = null
trigger gg_trg_Magic_Timer = null
trigger gg_trg_Scroll_Pickup = null
trigger gg_trg_Scroll_Timer = null
trigger gg_trg_Scroll_Periodic = null
trigger gg_trg_Scroll_Use = null
trigger gg_trg_Armor_Use = null
trigger gg_trg_Talisman_Use = null
trigger gg_trg_Lightspeed_Loop = null
trigger gg_trg_Knockback_System = null
trigger gg_trg_Tutorial01 = null
trigger gg_trg_Tutorial02 = null
trigger gg_trg_Tutorial_Initialisation = null
trigger gg_trg_Artefactorium_Damage = null
trigger gg_trg_Artefactorium_Creep_Kill = null
trigger gg_trg_Artefactorium_Spawn = null
trigger gg_trg_Tutorial_Cinematic = null
trigger gg_trg_Cinematic_Transparent = null
trigger gg_trg_Orbs_Spawn = null
trigger gg_trg_Orb_Arc = null
trigger gg_trg_Orbs_System_1 = null
trigger gg_trg_Orbs_System_2 = null
trigger gg_trg_Item_Pickup_JASS = null
trigger gg_trg_Quest_Progress = null
trigger gg_trg_Exp = null
trigger gg_trg_Check_Lvl = null
trigger gg_trg_Level = null
trigger gg_trg_Scrolls = null
trigger gg_trg_Suicide = null
trigger gg_trg_Unlock_Difficulties = null
trigger gg_trg_Talent_Level = null
trigger gg_trg_Camera_Disable = null
trigger gg_trg_Set_Ingredients = null
trigger gg_trg_Add_Ingredients = null
trigger gg_trg_Unhide_Recipes = null
trigger gg_trg_God_Mode = null
trigger gg_trg_Boss = null
trigger gg_trg_Attributes = null
trigger gg_trg_Item_Generate = null
trigger gg_trg_Item_Clear = null
trigger gg_trg_Ability_Points = null
trigger gg_trg_Item_Max_Lvl = null
trigger gg_trg_Heal = null
trigger gg_trg_Damage = null
trigger gg_trg_ChanceCrit = null
trigger gg_trg_ChanceBlock = null
trigger gg_trg_Ending_Init = null
trigger gg_trg_Ending_Dialogue_1 = null
trigger gg_trg_Ending_Dialogue_2 = null
trigger gg_trg_Ending_Dialogue_3 = null
trigger gg_trg_Bad_Ending_Good_Job = null
trigger gg_trg_Edemor_Transparent_2 = null
function Root returns framehandle
    return BlzGetOriginFrame(ORIGIN_FRAME_GAME_UI, 0)
endfunction
// Places a frame's point by the screen's (the root's) anchor.
function Place takes framehandle f, framepointtype point, framepointtype anchor, real x, real y
    BlzFrameSetPoint(f, point, Root(), anchor, x, y)
endfunction
// A frame's size; a negative one kept as it is.
function Resize takes framehandle f, real width, real height
    if width < 0 then
        width = BlzFrameGetWidth(f)
    endif
    if height < 0 then
        height = BlzFrameGetHeight(f)
    endif
    BlzFrameSetSize(f, width, height)
endfunction
function HideInterface
    Place(BlzGetOriginFrame(ORIGIN_FRAME_UPPERBUTTON_BAR, 0), FRAMEPOINT_TOPLEFT, FRAMEPOINT_TOPLEFT, 0.0, 1.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_RESOURCE_BAR, 0), FRAMEPOINT_TOPRIGHT, FRAMEPOINT_TOPRIGHT, -0.418, -0.579)
    Place(BlzGetFrameByName("ConsoleUI", 0), FRAMEPOINT_TOPLEFT, FRAMEPOINT_TOPLEFT, 0.3, 0.0)
    Place(BlzGetFrameByName("ConsoleUI", 0), FRAMEPOINT_TOPRIGHT, FRAMEPOINT_TOPRIGHT, 0.0, 0.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_PORTRAIT, 0), FRAMEPOINT_BOTTOMLEFT, FRAMEPOINT_BOTTOMLEFT, 1.0, 1.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_MINIMAP, 0), FRAMEPOINT_BOTTOMLEFT, FRAMEPOINT_BOTTOMLEFT, 1.0, 1.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_PEON_BAR, 0), FRAMEPOINT_BOTTOMLEFT, FRAMEPOINT_BOTTOMLEFT, 1.0, 1.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_HERO_BAR, 0), FRAMEPOINT_TOPLEFT, FRAMEPOINT_TOPLEFT, 1.0, 0.0)
    Place(BlzGetOriginFrame(ORIGIN_FRAME_TIME_OF_DAY_INDICATOR, 0), FRAMEPOINT_BOTTOMLEFT, FRAMEPOINT_BOTTOMLEFT, 1.0, 1.0)
    // The unit's (the hero's) details: above the screen.
    BlzFrameClearAllPoints(BlzGetFrameByName("SimpleInfoPanelUnitDetail", 0))
    Place(BlzGetFrameByName("SimpleInfoPanelUnitDetail", 0), FRAMEPOINT_BOTTOMRIGHT, FRAMEPOINT_TOPLEFT, 1.0, 0.0)
endfunction
function EditBlackBorders takes real upperHeight, real bottomHeight
    framehandle world = BlzGetOriginFrame(ORIGIN_FRAME_WORLD_FRAME, 0)
    Place(world, FRAMEPOINT_TOPRIGHT, FRAMEPOINT_TOPRIGHT, 0.0, -upperHeight)
    Place(world, FRAMEPOINT_BOTTOMLEFT, FRAMEPOINT_BOTTOMLEFT, 0.0, bottomHeight)
endfunction
// A frame put by its top left corner (its size first).
function EditFrame takes framehandle f, framepointtype anchor, real offsetX, real offsetY, real width, real height
    Resize(f, width, height)
    Place(f, FRAMEPOINT_TOPLEFT, anchor, offsetX, -offsetY)
endfunction
function EditPortrait takes framepointtype anchor, real offsetX, real offsetY, real width, real height
    framehandle f = BlzGetOriginFrame(ORIGIN_FRAME_PORTRAIT, 0)
    Resize(f, width, height)
    Place(f, FRAMEPOINT_BOTTOMLEFT, anchor, offsetX, -(offsetY + BlzFrameGetHeight(f)))
endfunction
function EditMinimap takes framepointtype anchor, real offsetX, real offsetY, real width, real height
    framehandle f = BlzGetOriginFrame(ORIGIN_FRAME_MINIMAP, 0)
    Place(f, FRAMEPOINT_BOTTOMLEFT, anchor, offsetX, -(offsetY + height))
    Place(f, FRAMEPOINT_TOPRIGHT, anchor, offsetX + width, -offsetY)
endfunction
function EditSystemButton takes integer i, framepointtype anchor, real offsetX, real offsetY, real width, real height
    framehandle f = BlzGetOriginFrame(ORIGIN_FRAME_SYSTEM_BUTTON, i)
    Resize(f, width, height)
    if i == 0 then
        Place(f, FRAMEPOINT_TOPLEFT, anchor, offsetX, -offsetY)
    else
        Place(f, FRAMEPOINT_LEFT, anchor, offsetX, -(offsetY + BlzFrameGetHeight(f) / 2))
    endif
endfunction
function EditHeroBar takes originframetype bar, framepointtype anchor, real offsetX, real offsetY, real width, real height
    framehandle f = BlzGetOriginFrame(bar, 0)
    Resize(f, width, height)
    Place(f, FRAMEPOINT_TOP, anchor, offsetX + BlzFrameGetWidth(f) / 2, -offsetY)
endfunction
function FromPixelX takes integer i returns real
    return i * 0.8 / BlzGetLocalClientWidth()
endfunction
function FromPixelY takes integer i returns real
    return i * 0.6 / BlzGetLocalClientHeight()
endfunction
// A frame by pixels: its top left corner from the anchor, its size.
function EditFramePixel takes framehandle f, framepointtype anchor, integer offsetX, integer offsetY, integer width, integer height
    EditFrame(f, anchor, FromPixelX(offsetX), FromPixelY(offsetY), FromPixelX(width), FromPixelY(height))
endfunction
function EditCommandButtonPixel takes integer row, integer column, framepointtype anchor, integer offsetX, integer offsetY, integer size
    EditFramePixel(BlzGetOriginFrame(ORIGIN_FRAME_COMMAND_BUTTON, row * 4 + column), anchor, offsetX, offsetY, size, size)
endfunction
function EditItemButtonPixel takes integer i, framepointtype anchor, integer offsetX, integer offsetY, integer size
    EditFramePixel(BlzGetOriginFrame(ORIGIN_FRAME_ITEM_BUTTON, i), anchor, offsetX, offsetY, size, size)
endfunction
function EditSystemButtonPixel takes integer i, framepointtype anchor, integer offsetX, integer offsetY, integer width, integer height
    EditSystemButton(i, anchor, FromPixelX(offsetX), FromPixelY(offsetY), FromPixelX(width), FromPixelY(height))
endfunction
function EditHeroBarPixel takes originframetype bar, framepointtype anchor, integer offsetX, integer offsetY, integer width, integer height
    EditHeroBar(bar, anchor, FromPixelX(offsetX), FromPixelY(offsetY), FromPixelX(width), FromPixelY(height))
endfunction
function EditStandardInterface
    integer i = 0
    integer upperButtonWidth = 60
    integer upperButtonHeight = -1
    integer upperBarStartX = -60
    integer upperBarStartY = -23
    integer commandButtonSize = 50
    integer commandBarStartX = -180
    integer commandBarStartY = -155
    integer commandBarDelta = commandButtonSize + 10
    integer spellButtonSize = 50
    integer spellBarStartX = -180
    integer spellBarStartY = -100
    integer spellBarDelta = spellButtonSize + 10
    integer itemButtonSize = 44
    integer itemBarStartX = 230
    integer itemBarStartY = -144
    integer itemBarDelta = itemButtonSize
    integer healthBarWidth = 400
    integer healthBarHeight = 16
    integer healthBarStartX = -healthBarWidth / 2 + 20
    integer healthBarStartY = -40
    EditBlackBorders(0.0, 0.0)
    EditPortrait(FRAMEPOINT_TOPLEFT, 0.0, 0.0, FromPixelX(1), FromPixelY(1))
    EditMinimap(FRAMEPOINT_TOPRIGHT, 0.0, 0.0, FromPixelX(1), FromPixelY(1))
    loop
        exitwhen i > 4
        EditFramePixel(BlzGetOriginFrame(ORIGIN_FRAME_MINIMAP_BUTTON, i), FRAMEPOINT_TOPRIGHT, 0, 0, 1, 1)
        i = i + 1
    endloop
    EditSystemButtonPixel(0, FRAMEPOINT_BOTTOMRIGHT, upperBarStartX - 120, upperBarStartY, upperButtonWidth, upperButtonHeight)
    EditSystemButtonPixel(1, FRAMEPOINT_BOTTOMRIGHT, upperBarStartX - 60, upperBarStartY, upperButtonWidth, upperButtonHeight)
    EditSystemButtonPixel(2, FRAMEPOINT_BOTTOMRIGHT, 0, 0, 0, 0)
    EditSystemButtonPixel(3, FRAMEPOINT_BOTTOMRIGHT, upperBarStartX, upperBarStartY, upperButtonWidth, upperButtonHeight)
    EditCommandButtonPixel(1, 2, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 0, commandBarStartY, commandButtonSize)
    EditCommandButtonPixel(0, 1, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 1, commandBarStartY, commandButtonSize)
    EditCommandButtonPixel(0, 2, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 2, commandBarStartY, commandButtonSize)
    EditCommandButtonPixel(0, 3, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 3 + 50, commandBarStartY, commandButtonSize)
    EditCommandButtonPixel(1, 0, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 4 + 50, commandBarStartY, commandButtonSize)
    EditCommandButtonPixel(0, 0, FRAMEPOINT_BOTTOM, commandBarStartX + commandBarDelta * 5 + 50, commandBarStartY + 55, commandButtonSize)
    EditCommandButtonPixel(1, 1, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 0, spellBarStartY, spellButtonSize)
    EditCommandButtonPixel(2, 0, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 1, spellBarStartY, spellButtonSize)
    EditCommandButtonPixel(2, 1, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 2, spellBarStartY, spellButtonSize)
    EditCommandButtonPixel(2, 2, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 3 + 50, spellBarStartY, spellButtonSize)
    EditCommandButtonPixel(2, 3, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 4 + 50, spellBarStartY, spellButtonSize)
    EditCommandButtonPixel(1, 3, FRAMEPOINT_BOTTOM, spellBarStartX + spellBarDelta * 6 + 147, -122, 44)
    EditItemButtonPixel(0, FRAMEPOINT_BOTTOM, itemBarStartX, itemBarStartY, itemButtonSize)
    EditItemButtonPixel(1, FRAMEPOINT_BOTTOM, itemBarStartX + itemBarDelta, itemBarStartY, itemButtonSize)
    EditItemButtonPixel(2, FRAMEPOINT_BOTTOM, itemBarStartX, itemBarStartY + 44, itemButtonSize)
    EditItemButtonPixel(3, FRAMEPOINT_BOTTOM, itemBarStartX + itemBarDelta, itemBarStartY + 44, itemButtonSize)
    EditItemButtonPixel(4, FRAMEPOINT_BOTTOM, 0, 100, itemButtonSize)
    EditItemButtonPixel(5, FRAMEPOINT_BOTTOM, 0, 100, itemButtonSize)
    EditHeroBarPixel(ORIGIN_FRAME_HERO_HP_BAR, FRAMEPOINT_BOTTOM, healthBarStartX, healthBarStartY, healthBarWidth, healthBarHeight)
    EditHeroBarPixel(ORIGIN_FRAME_HERO_MANA_BAR, FRAMEPOINT_BOTTOM, healthBarStartX, healthBarStartY + healthBarHeight + 4, healthBarWidth, healthBarHeight)
endfunction
function GUI__Init
    trigger temp = CreateTrigger()
    HideInterface()
    TriggerRegisterTimerEvent(temp, 0.001, false)
    TriggerAddAction(temp, function EditStandardInterface)
endfunction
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
function HandleCounter_Update
    integer i = 0
    integer id
    location array P
    real result = 0
    loop
        exitwhen i >= 50
        i = i + 1
        P[i] = Location(0, 0)
        id = GetHandleId(P[i])
        result = result + (id - 0x100000)
    endloop
    result = result / i - i / 2
    loop
        RemoveLocation(P[i])
        P[i] = null
        exitwhen i <= 1
        i = i - 1
    endloop
    LeaderboardSetItemValue(udg_HandleBoard, 0, R2I(result))
endfunction
function Autosave
    TriggerExecute(gg_trg_CodeGen_Save)
endfunction
function CodeGen_SaveToDisk takes string loadcode, string filename
    PreloadGenClear()
    PreloadGenStart()
    Preload(loadcode)
    PreloadGenEnd(filename)
    ClearSelection()
endfunction
function CodeGen_Init
    integer i = 1
    integer b = udg_SaveLoad_Base
    integer m = udg_SaveLoad_MaxValue
    loop
        exitwhen i >= udg_SaveLoad_MaxValue
        udg_SaveLoad_Char[i] = SubString(udg_SaveLoad_Alphabet, i, i + 1)
        i = i + 1
    endloop
    udg_SaveLoad_Alphabet = SubString(udg_SaveLoad_Alphabet, 0, 1) + SubString(udg_SaveLoad_Alphabet, m + 1, b)
    udg_SaveLoad_Base = b - m
endfunction
function CodeGen_ConvertItem takes integer id returns integer
    integer i = 1
    loop
        exitwhen i > udg_SaveLoad_ItemCount
        if id == udg_SaveLoad_Item[i] then
            return i
        endif
        i = i + 1
    endloop
    return 0
endfunction
function CodeGen_ConvertUnit takes integer id returns integer
    integer i = 1
    loop
        exitwhen i > udg_SaveLoad_HeroCount
        if id == udg_SaveLoad_Hero[i] then
            return i
        endif
        i = i + 1
    endloop
    return 0
endfunction
function CodeGen_Encode takes integer i returns string
    integer b
    string s = ""
    if i <= udg_SaveLoad_Base then
        return SubString(udg_SaveLoad_Alphabet, i, i + 1)
    endif
    loop
        exitwhen i <= 0
        b = i - i / udg_SaveLoad_Base * udg_SaveLoad_Base
        s = SubString(udg_SaveLoad_Alphabet, b, b + 1) + s
        i = i / udg_SaveLoad_Base
    endloop
    return s
endfunction
function CodeGen_StrPos takes string s returns integer
    integer i = 0
    loop
        exitwhen i > udg_SaveLoad_Base
        if s == SubString(udg_SaveLoad_Alphabet, i, i + 1) then
            return i
        endif
        i = i + 1
    endloop
    return-1
endfunction
function CodeGen_Decode takes string s returns integer
    integer a = 0
    loop
        exitwhen StringLength(s) == 1
        a = a * udg_SaveLoad_Base + udg_SaveLoad_Base * CodeGen_StrPos(SubString(s, 0, 1))
        s = SubString(s, 1, 99)
    endloop
    return a + CodeGen_StrPos(s)
endfunction
function CodeGen_StringChecksum takes string in returns integer
    integer i = 0
    integer l = StringLength(in)
    integer t = 0
    integer o = 0
    loop
        exitwhen i >= l
        t = CodeGen_Decode(SubString(in, i, i + 1))
        o = o + t
        i = i + 1
    endloop
    return o
endfunction
function CodeGen_Color takes string char returns string
    integer i = 0
    integer l = StringLength(udg_SaveLoad_Full)
    string x = ""
    loop
        exitwhen i >= l
        x = SubString(udg_SaveLoad_Full, i, i + 1)
        if char == x then
            if x == "0"or S2I(x) > 0 then
                return udg_SaveLoad_Number + char
            elseif StringCase(x, false) == x then
                return udg_SaveLoad_Lower + char
            elseif StringCase(x, true) == x then
                return udg_SaveLoad_Upper + char
            endif
        endif
        i = i + 1
    endloop
    return char
endfunction
function CodeGen_Format takes string s returns string
    integer i = 0
    integer x = StringLength(s)
    integer j = 1
    string s2 = ""
    loop
        exitwhen i >= x
        s2 = s2 + CodeGen_Color(SubString(s, i, i + 1))
        if j >= udg_SaveLoad_HyphenSpace and i != x - 1 then
            j = 0
            s2 = s2 + udg_SaveLoad_SeperationChar
        endif
        j = j + 1
        i = i + 1
    endloop
    return s2
endfunction
function CodeGen_Strip takes string s returns string
    integer i = 0
    integer x = StringLength(s)
    string out = ""
    string a = ""
    loop
        exitwhen i >= x
        a = SubString(s, i, i + 1)
        if a != udg_SaveLoad_SeperationChar then
            out = out + a
        endif
        i = i + 1
    endloop
    return out
endfunction
function CodeGen_Load takes string s
    string str = CodeGen_Strip(s)
    string tmp = ""
    string c = ""
    integer x = 0
    integer i = 1
    integer l = 0
    integer j = 1
    integer f = 0
    boolean b = true
    udg_SaveLoad_Valid = false
    if udg_SaveLoad_Security then
        loop
            exitwhen i > 3
            if CodeGen_Decode(SubString(str, 0, i)) == CodeGen_StringChecksum(SubString(str, i, 999)) then
                udg_SaveLoad_Valid = true
                str = SubString(str, i, 999)
                i = 4
            endif
            i = i + 1
        endloop
    endif
    if not udg_SaveLoad_Valid then
        udg_SaveLoad_Error = "Invalid Code"
        return
    endif
    i = 0
    l = StringLength(str)
    if udg_SaveLoad_CheckName then
        c = CodeGen_Encode(CodeGen_StringChecksum(GetPlayerName(GetTriggerPlayer())))
        i = StringLength(c)
        if c != SubString(str, l - i, i) then
            udg_SaveLoad_Valid = false
            udg_SaveLoad_Error = "Wrong username"
            return
        endif
        l = l - i
    endif
    i = 0
    loop
        exitwhen i >= l
        tmp = SubString(str, i, i + 1)
        b = true
        f = 0
        j = 1
        loop
            exitwhen f >= udg_SaveLoad_MaxValue
            if tmp == udg_SaveLoad_Char[f] then
                j = f + 2
                udg_Load[x] = CodeGen_Decode(SubString(str, i + 1, i + j))
                b = false
                f = udg_SaveLoad_MaxValue
            endif
            f = f + 1
        endloop
        if b then
            udg_Load[x] = CodeGen_Decode(tmp)
        endif
        i = i + j
        x = x + 1
    endloop
    udg_SaveLoad_Valid = true
endfunction
function CodeGen_Compile returns string
    integer i = 0
    integer j = 0
    string out = ""
    string x = ""
    loop
        exitwhen i > udg_SaveCount
        x = CodeGen_Encode(udg_Save[i])
        j = StringLength(x)
        if j > 1 then
            out = out + udg_SaveLoad_Char[j - 1]
        endif
        out = out + x
        i = i + 1
    endloop
    if udg_SaveLoad_CheckName then
        out = out + CodeGen_Encode(CodeGen_StringChecksum(GetPlayerName(GetTriggerPlayer())))
    endif
    if udg_SaveLoad_Security then
        out = CodeGen_Encode(CodeGen_StringChecksum(out)) + out
    endif
    if udg_SaveLoad_SaveToDisk and GetLocalPlayer() == GetTriggerPlayer() then
        CodeGen_SaveToDisk(out, udg_SaveLoad_Directory + "\\" + udg_SaveLoad_Filename)
    endif
    return CodeGen_Format(out)
endfunction
function Trig_Initialisation_Actions
    CinematicModeBJ(true, GetPlayersAll())
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    udg_CinematicPosition = GetUnitLoc(gg_unit_H000_0004)
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    DoNotSaveReplay()
    StopSound(bj_nightAmbientSound, true, true)
    udg_Arct = gg_unit_H000_0004
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    SetSkyModel("war3mapImported\\skyLight.mdx")
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    UnitAddAbilityBJ(0x41303138, udg_Arct)
    UnitAddAbilityBJ(0x41303537, udg_Arct)
    UnitAddAbilityBJ(0x41303530, udg_Arct)
    UnitAddAbilityBJ(0x41303147, udg_Arct)
    UnitAddAbilityBJ(0x41303555, udg_Arct)
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    SetPlayerFlagBJ(PLAYER_STATE_GIVES_BOUNTY, false, Player(11))
    UseTimeOfDayBJ(false)
    AddWeatherEffectSaveLast(gg_rct_Dungeon, 0x4C526D61)
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6310", "TRIGSTR_6311", "ReplaceableTextures\\CommandButtons\\BTNCombo4.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6308", "TRIGSTR_6309", "ReplaceableTextures\\CommandButtons\\BTNBeltEnhance.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6303", "TRIGSTR_6304", "ReplaceableTextures\\CommandButtons\\BTNSkullFusion.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6314", "TRIGSTR_6315", "ReplaceableTextures\\CommandButtons\\BTNMove.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_3827", "TRIGSTR_3828", "ReplaceableTextures\\CommandButtons\\BTNMeditate.blp")
    SetPlayerFlagBJ(PLAYER_STATE_GIVES_BOUNTY, false, Player(11))
    SetPlayerAllianceStateBJ(Player(10), Player(0), bj_ALLIANCE_UNALLIED)
    RegionAddRect(udg_Region1, gg_rct_Training)
    RegionAddRect(udg_Region2, gg_rct_Vault_Machinery)
    RegionAddRect(udg_Region3, gg_rct_Vault_Leave)
    RegionAddRect(udg_Region4, gg_rct_Room_Portal_Leave)
    RegionAddRect(udg_Region5, gg_rct_Portal)
    RegionAddRect(udg_Region6, gg_rct_Artefatorium_Leave_2)
    RegionAddRect(udg_Region7, gg_rct_Artefatorium_Leave)
    RegionAddRect(udg_Region8, gg_rct_Vault_Machinery_Leave)
    RegionAddRect(udg_Region9, gg_rct_Room_Workshop_Leave)
    RegionAddRect(udg_Region10, gg_rct_Workshop_Machinery)
    RegionAddRect(udg_Region11, gg_rct_Workshop_Core)
    FogEnableOff()
    FogMaskEnableOff()
    CreateFogModifierRectBJ(true, Player(0), FOG_OF_WAR_VISIBLE, GetPlayableMapRect())
    EnableDawnDusk(false)
    StopMusicBJ(false)
    ClearMapMusicBJ()
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Initialisation
    gg_trg_Initialisation = CreateTrigger()
    TriggerAddAction(gg_trg_Initialisation, function Trig_Initialisation_Actions)
endfunction
function Trig_Initialisation_Elapsed_Func006Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x68303036) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Elapsed_Func006Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x68303132) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Elapsed_Func006Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6830304B) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Elapsed_Func006A
    if Trig_Initialisation_Elapsed_Func006Func001C() then
        SetUnitUserData(GetEnumUnit(), 10)
        SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
    else
        if Trig_Initialisation_Elapsed_Func006Func001Func001C() then
            AddItemToStockBJ(0x49303047, GetEnumUnit(), 1, 1)
            SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
            UnitAddAbilityBJ(0x416E6575, GetEnumUnit())
        else
            if Trig_Initialisation_Elapsed_Func006Func001Func001Func001C() then
                SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
                UnitAddAbilityBJ(0x416E6575, GetEnumUnit())
                UnitAddAbilityBJ(0x41303241, GetEnumUnit())
            endif
        endif
    endif
endfunction
function Trig_Initialisation_Elapsed_Func140A
    ShowUnitHide(GetEnumUnit())
    GroupAddUnitSimple(GetEnumUnit(), udg_SecretGroup)
endfunction
function Trig_Initialisation_Elapsed_Func144Func001C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303042) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Elapsed_Func144A
    if Trig_Initialisation_Elapsed_Func144Func001C() then
        ShowDestructableBJ(false, GetEnumDestructable())
    endif
endfunction
function Trig_Initialisation_Elapsed_Actions
    CreateLeaderboardBJ(bj_FORCE_PLAYER[0], "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    udg_CO_ComboBoard = GetLastCreatedLeaderboard()
    LeaderboardDisplayBJ(false, GetLastCreatedLeaderboard())
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(PLAYER_NEUTRAL_PASSIVE))
    GroupRemoveUnitSimple(gg_unit_h006_0035, udg_UnitGroup)
    ForGroupBJ(udg_UnitGroup, function Trig_Initialisation_Elapsed_Func006A)
    DestroyGroup(udg_UnitGroup)
    SetUnitUserData(gg_unit_h006_0081, 1)
    SetUnitUserData(gg_unit_h006_0075, 2)
    SetUnitUserData(gg_unit_h006_0077, 3)
    SetUnitUserData(gg_unit_h006_0079, 4)
    SetUnitUserData(gg_unit_h006_0082, 5)
    SetUnitUserData(gg_unit_h006_0076, 6)
    SetUnitUserData(gg_unit_h006_0078, 7)
    SetUnitUserData(gg_unit_h006_0080, 8)
    SetUnitUserData(gg_unit_h006_0071, 9)
    SetUnitUserData(gg_unit_h006_0069, 10)
    SetUnitUserData(gg_unit_h006_0073, 11)
    SetUnitUserData(gg_unit_h006_0067, 12)
    SetUnitLifeBJ(gg_unit_h00K_0095, 1.00)
    SetUnitLifeBJ(gg_unit_h00K_0097, 2.00)
    SetUnitLifeBJ(gg_unit_h00K_0096, 3.00)
    SetUnitLifeBJ(gg_unit_h00K_0098, 4.00)
    SetUnitLifeBJ(gg_unit_h00K_0101, 5.00)
    SetUnitLifeBJ(gg_unit_h00K_0099, 6.00)
    SetUnitLifeBJ(gg_unit_h00K_0103, 7.00)
    SetUnitLifeBJ(gg_unit_h00K_0152, 8.00)
    SetUnitLifeBJ(gg_unit_h00K_0154, 9.00)
    SetUnitLifeBJ(gg_unit_h00K_0149, 10.00)
    SetUnitLifeBJ(gg_unit_h00K_0105, 11.00)
    SetUnitLifeBJ(gg_unit_h00K_0148, 12.00)
    SetUnitLifeBJ(gg_unit_h00K_0151, 13.00)
    SetUnitLifeBJ(gg_unit_h00K_0107, 14.00)
    SetUnitLifeBJ(gg_unit_h00K_0102, 15.00)
    SetUnitLifeBJ(gg_unit_h00K_0108, 16.00)
    SetUnitLifeBJ(gg_unit_h00K_0109, 17.00)
    SetUnitLifeBJ(gg_unit_h00K_0112, 18.00)
    SetUnitLifeBJ(gg_unit_h00K_0115, 19.00)
    SetUnitLifeBJ(gg_unit_h00K_0114, 20.00)
    SetUnitLifeBJ(gg_unit_h00K_0111, 21.00)
    SetUnitLifeBJ(gg_unit_h00K_0110, 22.00)
    SetUnitLifeBJ(gg_unit_h00K_0116, 23.00)
    SetUnitLifeBJ(gg_unit_h00K_0121, 24.00)
    SetUnitLifeBJ(gg_unit_h00K_0126, 25.00)
    SetUnitLifeBJ(gg_unit_h00K_0118, 26.00)
    SetUnitLifeBJ(gg_unit_h00K_0122, 27.00)
    SetUnitLifeBJ(gg_unit_h00K_0147, 28.00)
    SetUnitLifeBJ(gg_unit_h00K_0113, 29.00)
    SetUnitLifeBJ(gg_unit_h00K_0120, 30.00)
    SetUnitLifeBJ(gg_unit_h00K_0125, 31.00)
    SetUnitLifeBJ(gg_unit_h00K_0124, 32.00)
    SetUnitLifeBJ(gg_unit_h00K_0127, 33.00)
    SetUnitLifeBJ(gg_unit_h00K_0150, 34.00)
    SetUnitLifeBJ(gg_unit_h00K_0123, 35.00)
    SetUnitLifeBJ(gg_unit_h00K_0129, 36.00)
    SetUnitLifeBJ(gg_unit_h00K_0128, 37.00)
    SetUnitLifeBJ(gg_unit_h00K_0130, 38.00)
    SetUnitLifeBJ(gg_unit_h00K_0133, 39.00)
    SetUnitLifeBJ(gg_unit_h00K_0132, 40.00)
    SetUnitLifeBJ(gg_unit_h00K_0134, 41.00)
    SetUnitLifeBJ(gg_unit_h00K_0131, 42.00)
    SetUnitLifeBJ(gg_unit_h00K_0135, 43.00)
    SetUnitLifeBJ(gg_unit_h00K_0104, 44.00)
    SetUnitLifeBJ(gg_unit_h00K_0117, 45.00)
    SetUnitLifeBJ(gg_unit_h00K_0119, 46.00)
    SetUnitLifeBJ(gg_unit_h00K_0136, 47.00)
    SetUnitLifeBJ(gg_unit_h00K_0139, 48.00)
    SetUnitLifeBJ(gg_unit_h00K_0138, 49.00)
    SetUnitLifeBJ(gg_unit_h00K_0140, 50.00)
    SetUnitLifeBJ(gg_unit_h00K_0144, 51.00)
    SetUnitLifeBJ(gg_unit_h00K_0145, 52.00)
    SetUnitLifeBJ(gg_unit_h00K_0146, 53.00)
    SetUnitLifeBJ(gg_unit_h00K_0141, 54.00)
    SetUnitLifeBJ(gg_unit_h00K_0143, 55.00)
    SetUnitLifeBJ(gg_unit_h00K_0106, 56.00)
    SetUnitLifeBJ(gg_unit_h00K_0155, 58.00)
    SetUnitLifeBJ(gg_unit_h00K_0153, 59.00)
    SetUnitLifeBJ(gg_unit_h00K_0142, 60.00)
    SetUnitUserData(gg_unit_h012_0012, 1)
    SetUnitUserData(gg_unit_h012_0011, 2)
    SetUnitUserData(gg_unit_h012_0013, 3)
    SetUnitUserData(gg_unit_h00Y_0005, 1)
    udg_CC_SecretUnit[1] = gg_unit_h00Y_0005
    SetUnitUserData(gg_unit_h00H_0002, 2)
    udg_CC_SecretUnit[2] = gg_unit_h00H_0002
    SetUnitUserData(gg_unit_h00Z_0007, 3)
    udg_CC_SecretUnit[3] = gg_unit_h00Z_0007
    SetUnitUserData(gg_unit_h011_0009, 4)
    udg_CC_SecretUnit[4] = gg_unit_h011_0009
    SetUnitUserData(gg_unit_h010_0008, 5)
    udg_CC_SecretUnit[5] = gg_unit_h010_0008
    SetUnitUserData(gg_unit_h002_0010, 6)
    udg_CC_SecretUnit[6] = gg_unit_h002_0010
    SetUnitUserData(gg_unit_h003_0014, 7)
    udg_CC_SecretUnit[7] = gg_unit_h003_0014
    SetUnitUserData(gg_unit_h00U_0015, 8)
    udg_CC_SecretUnit[8] = gg_unit_h00U_0015
    SetUnitUserData(gg_unit_h015_0016, 9)
    udg_CC_SecretUnit[9] = gg_unit_h015_0016
    SetUnitUserData(gg_unit_h016_0017, 10)
    udg_CC_SecretUnit[10] = gg_unit_h016_0017
    SetUnitUserData(gg_unit_h017_0018, 11)
    udg_CC_SecretUnit[11] = gg_unit_h017_0018
    SetUnitUserData(gg_unit_h018_0019, 12)
    udg_CC_SecretUnit[12] = gg_unit_h018_0019
    SetUnitUserData(gg_unit_h019_0020, 13)
    udg_CC_SecretUnit[13] = gg_unit_h019_0020
    SetUnitUserData(gg_unit_h01A_0021, 14)
    udg_CC_SecretUnit[14] = gg_unit_h01A_0021
    SetUnitUserData(gg_unit_h01B_0022, 15)
    udg_CC_SecretUnit[15] = gg_unit_h01B_0022
    SetUnitUserData(gg_unit_h01C_0023, 16)
    udg_CC_SecretUnit[16] = gg_unit_h01C_0023
    SetUnitUserData(gg_unit_h01D_0024, 17)
    udg_CC_SecretUnit[17] = gg_unit_h01D_0024
    SetUnitUserData(gg_unit_h01E_0025, 18)
    udg_CC_SecretUnit[18] = gg_unit_h01E_0025
    SetUnitUserData(gg_unit_h01F_0026, 19)
    udg_CC_SecretUnit[19] = gg_unit_h01F_0026
    SetUnitUserData(gg_unit_h01G_0027, 20)
    udg_CC_SecretUnit[20] = gg_unit_h01G_0027
    SetUnitVertexColorBJ(gg_unit_h001_0037, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h006_0035, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h00F_0003, 100, 100, 100, 100.00)
    ShowUnitHide(gg_unit_h00V_0029)
    udg_RandomNumber = 0
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Secrets, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_UnitGroup, function Trig_Initialisation_Elapsed_Func140A)
    DestroyGroup(udg_UnitGroup)
    SetUnitVertexColorBJ(gg_unit_h007_0065, 100, 100, 100, 100.00)
    EnumDestructablesInRectAll(gg_rct_Abilities, function Trig_Initialisation_Elapsed_Func144A)
    EnableSelect(true, false)
    EnableMinimapFilterButtons(false, false)
    SetMusicVolumeBJ(100.00)
    VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_MUSIC, 100)
    CreateTextTagUnitBJ("TRIGSTR_6666", udg_Arct, 0.00, 11.00, 100, 100, 100, 0)
    udg_DungeonColdText = GetLastCreatedTextTag()
    ShowTextTagForceBJ(false, udg_DungeonColdText, bj_FORCE_PLAYER[0])
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    DialogClearBJ(udg_InitDialog)
    DialogSetMessageBJ(udg_InitDialog, "TRIGSTR_6212")
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6213")
    udg_DialogButton[1] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6214")
    udg_DialogButton[2] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6215")
    udg_DialogButton[3] = GetLastCreatedButtonBJ()
    // A dialog in cinematic mode: the game draws no cursor.
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_InitDialog, Player(0))
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Initialisation_Elapsed
    gg_trg_Initialisation_Elapsed = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Initialisation_Elapsed, 0.00)
    TriggerAddAction(gg_trg_Initialisation_Elapsed, function Trig_Initialisation_Elapsed_Actions)
endfunction
function Trig_Initialisation_Dialog_Func001Func020Func040C returns boolean
    if not (not udg_CC_SecretUnlocked[udg_RandomNumber]) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Dialog_Func001Func020C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[2]) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Dialog_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Initialisation_Dialog_Actions
    if Trig_Initialisation_Dialog_Func001C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Artefactorium)
        UnitAddItemByIdSwapped(0x4930304C, gg_unit_H000_0004)
        ConditionalTriggerExecute(gg_trg_Tutorial_Initialisation)
        EnableTrigger(gg_trg_Tutorial01)
        udg_EM_Generate = 1
        ConditionalTriggerExecute(gg_trg_Map_Generate)
        udg_TargetPoint = GetUnitLoc(gg_unit_h00K_0095)
        CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
        udg_EM_Effect = GetLastCreatedDestructable()
        RemoveLocation(udg_TargetPoint)
        DestroyTrigger(GetTriggeringTrigger())
    else
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
        DestroyTrigger(gg_trg_Tutorial01)
        DestroyTrigger(gg_trg_Tutorial_Initialisation)
        DestroyTrigger(gg_trg_Tutorial_Cinematic)
        DisableTrigger(gg_trg_Artefactorium_Damage)
        DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
        EnableTrigger(gg_trg_Escape_Dialog)
        EnableTrigger(gg_trg_Enter_Dialog)
        EnableTrigger(gg_trg_Creep_Kill)
        EnableTrigger(gg_trg_Camera_Fix)
        EnableTrigger(gg_trg_Enter_Regions)
        EnableTrigger(gg_trg_Item_Pickup)
        udg_TutorialHintsOn = false
        EnablePreSelect(false, false)
        if Trig_Initialisation_Dialog_Func001Func020C() then
            CinematicModeExBJ(false, GetPlayersAll(), 2.00)
            CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
            UnitAddItemByIdSwapped(0x4930304C, gg_unit_H000_0004)
            udg_Target = gg_unit_h006_0081
            RemoveDestructable(gg_dest_B003_2936)
            ShowDestructableBJ(true, gg_dest_B00B_1355)
            udg_Point = GetUnitLoc(gg_unit_h006_0081)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[2] = GetLastCreatedDestructable()
            udg_AS_Logic[2] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 2
            udg_AS_SeriesNumber = 2
            udg_AS_Effect[udg_AS_SeriesNumber] = 1
            udg_AS_AbilityStudied[1] = 1
            CreateTextTagUnitBJ("TRIGSTR_6331", gg_unit_h006_0081, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[2] = GetLastCreatedTextTag()
            UnitRemoveAbilityBJ(0x41303241, gg_unit_h006_0081)
            UnitAddAbilityBJ(0x41303649, gg_unit_h006_0081)
            udg_AS_Points = 300
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
            ShowUnitShow(udg_CC_SecretUnit[2])
            udg_CC_SecretUnlocked[2] = true
            udg_ART[2] = udg_ART[2] + 1
            udg_Point = GetUnitLoc(udg_CC_SecretUnit[2])
            CreateTextTagLocBJ(I2S(udg_ART[2]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[2]) + 40.00, 10, 100, 100, 100, 0)
            udg_CC_SecretLevel[2] = GetLastCreatedTextTag()
            RemoveLocation(udg_Point)
            CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
            udg_RandomNumber = GetRandomInt(1, 20)
            if Trig_Initialisation_Dialog_Func001Func020Func040C() then
                AddItemToStockBJ(udg_SecretsList[udg_RandomNumber], gg_unit_n009_0061, 1, 1)
            endif
            udg_EM_Generate = 1
            ConditionalTriggerExecute(gg_trg_Map_Generate)
            udg_TargetPoint = GetUnitLoc(gg_unit_h00K_0095)
            CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
            udg_EM_Effect = GetLastCreatedDestructable()
            RemoveLocation(udg_TargetPoint)
            DestroyTrigger(GetTriggeringTrigger())
        else
            udg_LoadSucces = false
            Preloader("Edemium\\Save1.txt")
            Preloader("Edemium\\Save2.txt")
            Preloader("Edemium\\Save3.txt")
            Preloader("Edemium\\Save4.txt")
            StartTimerBJ(udg_LoadingTimer, false, 2.00)
        endif
    endif
endfunction
function InitTrig_Initialisation_Dialog
    gg_trg_Initialisation_Dialog = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Initialisation_Dialog, udg_InitDialog)
    TriggerAddAction(gg_trg_Initialisation_Dialog, function Trig_Initialisation_Dialog_Actions)
endfunction
function Trig_Variables_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AugmentCost[GetForLoopIndexA()] = 50
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_DifficultyDamage[2] = 0x41303453
    udg_DifficultyDamage[3] = 0x41303454
    udg_DifficultyDamage[4] = 0x41303533
    udg_DifficultyDamage[5] = 0x41303534
    udg_DifficultySpeed[2] = 0x41303154
    udg_DifficultySpeed[3] = 0x41303531
    udg_DifficultySpeed[4] = 0x41303538
    udg_DifficultySpeed[5] = 0x4130324A
    udg_AS_Name[1] = "Обьятие Жизни"
    udg_AS_Name[2] = "Вихрь"
    udg_AS_Name[3] = "Привидение"
    udg_AS_Name[4] = "Ярь Пилигрима"
    udg_AS_Name[5] = "Отголоски Света"
    udg_AS_Name[6] = "Венец Молний"
    udg_AS_Name[7] = "Сверхновая"
    udg_AS_Name[8] = "Ассиза"
    udg_AS_Name[9] = "Отлучение"
    udg_AS_Name[10] = "Собрат"
    udg_AS_Name[11] = "Ледяная Эгида"
    udg_AS_Name[12] = "Святая Земля"
    udg_CreepSkillGiant[1] = 0x41303535
    udg_CreepSkillGiant[2] = 0x41303536
    udg_CreepSkillGiant[3] = 0x41303539
    udg_D_CreepType[1] = 0x6E303032
    udg_D_CreepType[2] = 0x6E303032
    udg_D_CreepType[3] = 0x6E303033
    udg_D_CreepType[4] = 0x6E30304A
    udg_D_CreepType[5] = 0x6E30304A
    udg_CS_TargetUnitType[1] = 0x4E303131
    udg_CS_TargetUnitType[2] = 0x4E303132
    udg_CS_TargetUnitType[3] = 0x55303030
    udg_CS_TargetUnitType[4] = 0x4E303133
    udg_CS_TargetUnitType[5] = 0x55303031
    udg_IG_ItemType[1] = 0x49303338
    udg_IG_ItemType[2] = 0x49303342
    udg_IG_ItemType[3] = 0x49303348
    udg_IG_ItemType[4] = 0x49303345
    udg_IG_ItemType[5] = 0x49303339
    udg_IG_ItemType[6] = 0x49303343
    udg_IG_ItemType[7] = 0x49303349
    udg_IG_ItemType[8] = 0x49303346
    udg_IG_ItemType[9] = 0x49303341
    udg_IG_ItemType[10] = 0x49303344
    udg_IG_ItemType[11] = 0x4930334A
    udg_IG_ItemType[12] = 0x49303347
    udg_IG_ItemModelW_R[2] = 0x41303156
    udg_IG_ItemModelW_R[3] = 0x41303259
    udg_IG_ItemModelW_R[4] = 0x41303330
    udg_IG_ItemModelW_R[5] = 0x41303037
    udg_IG_ItemModelW_R[6] = 0x41303039
    udg_IG_ItemModelW_R[7] = 0x41303042
    udg_IG_ItemModelW_R[8] = 0x4130304A
    udg_IG_ItemModelW_R[9] = 0x41303044
    udg_IG_ItemModelW_L[2] = 0x41303258
    udg_IG_ItemModelW_L[3] = 0x4130325A
    udg_IG_ItemModelW_L[4] = 0x41303336
    udg_IG_ItemModelW_L[5] = 0x41303038
    udg_IG_ItemModelW_L[6] = 0x41303041
    udg_IG_ItemModelW_L[7] = 0x41303043
    udg_IG_ItemModelW_L[8] = 0x4130304B
    udg_IG_ItemModelW_L[9] = 0x41303045
    udg_IG_ItemModelA[2] = 0x41303144
    udg_IG_ItemModelA[3] = 0x4130314D
    udg_IG_ItemModelA[4] = 0x41303235
    udg_IG_ItemModelA[5] = 0x4130304C
    udg_IG_ItemModelA[6] = 0x4130304D
    udg_IG_ItemModelA[7] = 0x4130304E
    udg_IG_ItemModelA[8] = 0x4130304F
    udg_IG_ItemModelA[9] = 0x41303050
    udg_IG_ItemEnchantName[2] = "war3mapImported\\Sweep_Acid_Large.mdx"
    udg_IG_ItemEnchantName[3] = "war3mapImported\\Sweep_True_Ice_Large.mdx"
    udg_IG_ItemEnchantName[4] = "war3mapImported\\Sweep_Blight_Large.mdx"
    udg_IG_ItemEnchantName[5] = "war3mapImported\\Sweep_Astral_Large.mdx"
    udg_IG_ItemEnchantName[6] = "war3mapImported\\Sweep_Soul_Large.mdx"
    udg_IG_ItemAT_ATK_L[1] = 0x4130355A
    udg_IG_ItemAT_ATK_L[2] = 0x41303630
    udg_IG_ItemAT_ATK_L[3] = 0x41303036
    udg_IG_ItemAT_ATK_L[4] = 0x41303046
    udg_IG_ItemAT_ATK_L[5] = 0x41303047
    udg_IG_ItemAT_ATK_L[6] = 0x41303048
    udg_IG_ItemAT_ATK_L[7] = 0x41303054
    udg_IG_ItemAT_ATK_L[8] = 0x41303055
    udg_IG_ItemAT_ATK_L[9] = 0x41303357
    udg_IG_ItemAT_ATK_R[1] = 0x41303556
    udg_IG_ItemAT_ATK_R[2] = 0x41303557
    udg_IG_ItemAT_ATK_R[3] = 0x41303558
    udg_IG_ItemAT_ATK_R[4] = 0x41303049
    udg_IG_ItemAT_ATK_R[5] = 0x41303247
    udg_IG_ItemAT_ATK_R[6] = 0x41303248
    udg_IG_ItemAT_ATK_R[7] = 0x41303249
    udg_IG_ItemAT_ATK_R[8] = 0x41303035
    udg_IG_ItemAT_ATK_R[9] = 0x41303358
    udg_IG_ItemAT_DEF[1] = 0x4130324E
    udg_IG_ItemAT_DEF[2] = 0x4130324F
    udg_IG_ItemAT_DEF[3] = 0x41303250
    udg_IG_ItemAT_DEF[4] = 0x41303632
    udg_IG_ItemAT_DEF[5] = 0x41303331
    udg_IG_ItemAT_DEF[6] = 0x41303332
    udg_IG_ItemAT_DEF[7] = 0x41303333
    udg_IG_ItemAT_DEF[8] = 0x41303031
    udg_IG_ItemAT_DEF[9] = 0x41303346
    udg_IG_ItemAT_HP_A[1] = 0x41303251
    udg_IG_ItemAT_HP_A[2] = 0x41303155
    udg_IG_ItemAT_HP_A[3] = 0x41303157
    udg_IG_ItemAT_HP_A[4] = 0x41303158
    udg_IG_ItemAT_HP_A[5] = 0x41303233
    udg_IG_ItemAT_HP_A[6] = 0x41303236
    udg_IG_ItemAT_HP_A[7] = 0x41303245
    udg_IG_ItemAT_HP_A[8] = 0x41303246
    udg_IG_ItemAT_HP_A[9] = 0x4130324B
    udg_IG_ItemAT_HP_T[1] = 0x41303153
    udg_IG_ItemAT_HP_T[2] = 0x41303335
    udg_IG_ItemAT_HP_T[3] = 0x41303344
    udg_IG_ItemAT_HP_T[4] = 0x41303350
    udg_IG_ItemAT_HP_T[5] = 0x41303433
    udg_IG_ItemAT_HP_T[6] = 0x41303033
    udg_IG_ItemAT_HP_T[7] = 0x41303034
    udg_IG_ItemAT_HP_T[8] = 0x4130324C
    udg_IG_ItemAT_HP_T[9] = 0x4130324D
    udg_IG_ItemAT_MP[1] = 0x41303334
    udg_IG_ItemAT_MP[2] = 0x41303056
    udg_IG_ItemAT_MP[3] = 0x41303057
    udg_IG_ItemAT_MP[4] = 0x41303058
    udg_IG_ItemAT_MP[5] = 0x41303059
    udg_IG_ItemAT_MP[6] = 0x41303133
    udg_IG_ItemAT_MP[7] = 0x41303134
    udg_IG_ItemAT_MP[8] = 0x41303135
    udg_IG_ItemAT_MP[9] = 0x41303136
    udg_IG_ItemAT_REG[1] = 0x41303137
    udg_IG_ItemAT_REG[2] = 0x41303149
    udg_IG_ItemAT_REG[3] = 0x4130314A
    udg_IG_ItemAT_REG[4] = 0x4130314B
    udg_IG_ItemAT_REG[5] = 0x4130314C
    udg_IG_ItemAT_REG[6] = 0x4130314E
    udg_IG_ItemAT_REG[7] = 0x41303150
    udg_IG_ItemAT_REG[8] = 0x41303151
    udg_IG_ItemAT_REG[9] = 0x41303152
    udg_IG_ItemAT_SPD[1] = 0x41303253
    udg_IG_ItemAT_SPD[2] = 0x41303342
    udg_IG_ItemAT_SPD[3] = 0x41303254
    udg_IG_ItemAT_SPD[4] = 0x41303352
    udg_IG_ItemAT_SPD[5] = 0x41303255
    udg_IG_ItemAT_SPD[6] = 0x41303435
    udg_IG_ItemAT_SPD[7] = 0x41303256
    udg_IG_ItemAT_SPD[8] = 0x41303252
    udg_IG_ItemAT_SPD[9] = 0x41303257
    udg_CC_IngredientItem[1] = 0x4930305A
    udg_CC_IngredientItem[2] = 0x49303130
    udg_CC_IngredientItem[3] = 0x49303133
    udg_CC_IngredientItem[4] = 0x49303138
    udg_CC_IngredientItem[5] = 0x49303139
    udg_CC_IngredientItem[6] = 0x49303141
    udg_CC_IngredientItem[7] = 0x49303142
    udg_CC_IngredientItem[8] = 0x49303030
    udg_CC_IngredientItem[9] = 0x49303036
    udg_CC_IngredientName[1] = "Субстанция смерти"
    udg_CC_IngredientName[2] = "Душа превратности"
    udg_CC_IngredientName[3] = "Экстракт гниения"
    udg_CC_IngredientName[4] = "Сущность невежества"
    udg_CC_IngredientName[5] = "Сердце ненависти"
    udg_CC_IngredientName[6] = "Эссенция жадности"
    udg_CC_IngredientName[7] = "Сердцевина лжи"
    udg_CC_IngredientName[8] = "Природа падения"
    udg_CC_IngredientName[9] = "Ядро тьмы"
    udg_SecretsList[1] = 0x49303137
    udg_SecretsList[2] = 0x49303132
    udg_SecretsList[3] = 0x49303134
    udg_SecretsList[4] = 0x49303136
    udg_SecretsList[5] = 0x49303135
    udg_SecretsList[6] = 0x49303037
    udg_SecretsList[7] = 0x49303038
    udg_SecretsList[8] = 0x49303039
    udg_SecretsList[9] = 0x49303041
    udg_SecretsList[10] = 0x49303042
    udg_SecretsList[11] = 0x49303043
    udg_SecretsList[12] = 0x49303044
    udg_SecretsList[13] = 0x49303046
    udg_SecretsList[14] = 0x49303048
    udg_SecretsList[15] = 0x49303049
    udg_SecretsList[16] = 0x4930304A
    udg_SecretsList[17] = 0x4930304B
    udg_SecretsList[18] = 0x4930304E
    udg_SecretsList[19] = 0x4930304F
    udg_SecretsList[20] = 0x49303050
    udg_Camera = gg_cam_Camera_Portal_Room
    udg_Difficulty = 1
    udg_Offset[1] = -250.00
    udg_Offset[2] = -125.00
    udg_Offset[3] = 0.00
    udg_Offset[4] = 125.00
    udg_Offset[5] = 250.00
    InitHashtableBJ()
    udg_FadeSystemHash = GetLastCreatedHashtableBJ()
    udg_ChanceBlock = 6.00
    udg_ChanceCrit = 6.00
    udg_Target = udg_Arct
    udg_CameraDistance = 1600
    udg_CameraAngle = 300
    udg_CameraMax = 1800
    udg_CameraMin = 1200
    udg_CameraTurn = 135.00
    udg_D_Exit = gg_unit_h00N_0045
    udg_EM_Target = gg_unit_h00K_0095
    udg_ItemPickup__Unit = gg_unit_H000_0004
    udg_ItemPickup__Radius = 100.00
    udg_ItemPickup__AddUnit = true
    ConditionalTriggerExecute(gg_trg_Item_Pickup_JASS)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Variables
    gg_trg_Variables = CreateTrigger()
    TriggerAddAction(gg_trg_Variables, function Trig_Variables_Actions)
endfunction
function Trig_Game_Save_Actions
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
    StartTimerBJ(udg_SaveTimer, false, 0.00)
endfunction
function InitTrig_Game_Save
    gg_trg_Game_Save = CreateTrigger()
    TriggerRegisterGameSavedEventBJ(gg_trg_Game_Save)
    TriggerAddAction(gg_trg_Game_Save, function Trig_Game_Save_Actions)
endfunction
function Trig_Game_Save_Timer_Actions
    DialogDisplayBJ(false, udg_TeleportDialog, Player(0))
    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_3857")
endfunction
function InitTrig_Game_Save_Timer
    gg_trg_Game_Save_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Game_Save_Timer, udg_SaveTimer)
    TriggerAddAction(gg_trg_Game_Save_Timer, function Trig_Game_Save_Timer_Actions)
endfunction
function Trig_CodeGen_Init_Actions
    udg_SaveLoad_SaveToDisk = true
    udg_SaveLoad_Directory = "Edemium"
    udg_SaveLoad_Filename = ""
    udg_SaveLoad_Alphabet = "abcdefghkmnopqrstuvwxyzABCDEFGHJKLMNOPQRSTUVWXYZ0123456789"
    udg_SaveLoad_CheckName = true
    udg_SaveLoad_Security = true
    udg_SaveLoad_HyphenSpace = 4
    udg_SaveLoad_SeperationChar = ""
    udg_SaveLoad_Lower = ""
    udg_SaveLoad_Number = ""
    udg_SaveLoad_Upper = ""
    udg_SaveLoad_MaxValue = 6
    udg_SaveLoad_Hero[0] = 0x48303030
    udg_SaveLoad_HeroCount = 0
    udg_SaveLoad_Item[0] = GetItemTypeId(null)
    udg_SaveLoad_Item[1] = 0x49303347
    udg_SaveLoad_Item[2] = 0x49303344
    udg_SaveLoad_Item[3] = 0x49303341
    udg_SaveLoad_Item[4] = 0x4930334A
    udg_SaveLoad_Item[5] = 0x49303346
    udg_SaveLoad_Item[6] = 0x49303343
    udg_SaveLoad_Item[7] = 0x49303339
    udg_SaveLoad_Item[8] = 0x49303349
    udg_SaveLoad_Item[9] = 0x49303345
    udg_SaveLoad_Item[10] = 0x49303342
    udg_SaveLoad_Item[11] = 0x49303338
    udg_SaveLoad_Item[12] = 0x49303348
    udg_SaveLoad_Item[13] = 0x4930304C
    udg_SaveLoad_ItemCount = 13
    udg_SaveLoad_Full = udg_SaveLoad_Alphabet
    udg_SaveLoad_Error = ""
    udg_SaveLoad_Base = StringLength(udg_SaveLoad_Alphabet)
    udg_SaveLoad_Char[0] = ""
    udg_Load[0] = 0
    udg_LoadCount = 0
    CodeGen_Init()
endfunction
function InitTrig_CodeGen_Init
    gg_trg_CodeGen_Init = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Init, function Trig_CodeGen_Init_Actions)
endfunction
function Trig_CodeGen_Save_Func001Func001C returns boolean
    if not udg_CC_SecretUnlocked[GetForLoopIndexA()] then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Save_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if Trig_CodeGen_Save_Func001Func001C() then
            udg_SecretUnlocked[GetForLoopIndexA()] = 1
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetHeroLevel(udg_Hero)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AugmentLevel[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_SecretUnlocked[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_TierUnlocked
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_GOLD)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_FOOD_USED)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_AS_Points
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_CC_Ingredient[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_ART[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load1\")\n//")
    PreloadGenEnd("Edemium\\Save1.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_2)
endfunction
function InitTrig_CodeGen_Save
    gg_trg_CodeGen_Save = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save, function Trig_CodeGen_Save_Actions)
endfunction
function Trig_CodeGen_Save_2_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetHeroXP(udg_Hero)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_QG_QuestCompleted
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityLVL[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityEXP[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityStudied[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Item = UnitItemInSlotBJ(udg_Hero, GetForLoopIndexA())
        udg_Save[udg_SaveCount] = CodeGen_ConvertItem(GetItemTypeId(udg_Item))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = GetItemUserData(UnitItemInSlotBJ(udg_Hero, GetForLoopIndexA()))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_EM_TargetCV
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load2\")\n//")
    PreloadGenEnd("Edemium\\Save2.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_3)
endfunction
function InitTrig_CodeGen_Save_2
    gg_trg_CodeGen_Save_2 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_2, function Trig_CodeGen_Save_2_Actions)
endfunction
function Trig_CodeGen_Save_3_Func007A
    udg_EM_LevelCV[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()))] = GetUnitUserData(GetEnumUnit())
endfunction
function Trig_CodeGen_Save_3_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_UnitGroup = GetUnitsInRectAll(gg_rct_Tier_3_Camera)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Save_3_Func007A)
    DestroyGroup(udg_UnitGroup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 60
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_EM_LevelCV[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load3\")\n//")
    PreloadGenEnd("Edemium\\Save3.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_4)
endfunction
function InitTrig_CodeGen_Save_3
    gg_trg_CodeGen_Save_3 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_3, function Trig_CodeGen_Save_3_Actions)
endfunction
function Trig_CodeGen_Save_4_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 60
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_EM_LevelDiscovered[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_Value[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load4\")\n//")
    PreloadGenEnd("Edemium\\Save4.txt")
    DisplayTimedTextToForce(GetForceOfPlayer(GetTriggerPlayer()), 0.50, "TRIGSTR_6440")
    ClearTextMessagesBJ(bj_FORCE_PLAYER[0])
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
endfunction
function InitTrig_CodeGen_Save_4
    gg_trg_CodeGen_Save_4 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_4, function Trig_CodeGen_Save_4_Actions)
endfunction
function Trig_CodeGen_Load_Func004C returns boolean
    if not (not udg_SaveLoad_Valid) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Load_Actions
    udg_Code = udg_ImportCode1
    CodeGen_Load(udg_Code)
    if Trig_CodeGen_Load_Func004C() then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_LoadCount = udg_LoadCount + 1
    DisableTrigger(gg_trg_Hero_Levelup)
    SetHeroLevelBJ(udg_Hero, udg_Load[udg_LoadCount], false)
    EnableTrigger(gg_trg_Hero_Levelup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AugmentLevel[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_SecretUnlocked[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_LoadCount = udg_LoadCount + 1
    udg_TierUnlocked = udg_Load[udg_LoadCount]
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_GOLD, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_FOOD_USED, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    udg_AS_Points = udg_Load[udg_LoadCount]
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_ART[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_2)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_CodeGen_Load
    gg_trg_CodeGen_Load = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load, function Trig_CodeGen_Load_Actions)
endfunction
function Trig_CodeGen_Load_2_Func005C returns boolean
    if not (not udg_SaveLoad_Valid) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Load_2_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItem(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = udg_ImportCode2
    CodeGen_Load(udg_Code)
    if Trig_CodeGen_Load_2_Func005C() then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    SetHeroXP(udg_Hero, udg_Load[udg_LoadCount], false)
    udg_LoadCount = udg_LoadCount + 1
    udg_QG_QuestCompleted = udg_Load[udg_LoadCount]
    udg_EX_Rate = 0.10 * I2R(udg_QG_QuestCompleted)
    udg_EX_Rate = udg_EX_Rate + 1.00
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityLVL[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityEXP[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityStudied[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    udg_Point = GetRectCenter(gg_rct_Trees_Leave)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        CreateItemLoc(udg_SaveLoad_Item[udg_Load[udg_LoadCount]], udg_Point)
        udg_LoadedItem[GetForLoopIndexA()] = GetLastCreatedItem()
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        SetItemUserData(udg_LoadedItem[GetForLoopIndexA()], udg_Load[udg_LoadCount])
        UnitAddItemSwapped(udg_LoadedItem[GetForLoopIndexA()], udg_Hero)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_LoadCount = udg_LoadCount + 1
    udg_EM_TargetCV = udg_Load[udg_LoadCount]
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_3)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_CodeGen_Load_2
    gg_trg_CodeGen_Load_2 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_2, function Trig_CodeGen_Load_2_Actions)
endfunction
function Trig_CodeGen_Load_3_Func004C returns boolean
    if not (not udg_SaveLoad_Valid) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Load_3_Actions
    udg_Code = udg_ImportCode3
    CodeGen_Load(udg_Code)
    if Trig_CodeGen_Load_3_Func004C() then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 60
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_EM_LevelCV[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_4)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_CodeGen_Load_3
    gg_trg_CodeGen_Load_3 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_3, function Trig_CodeGen_Load_3_Actions)
endfunction
function Trig_CodeGen_Load_4_Func004C returns boolean
    if not (not udg_SaveLoad_Valid) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Load_4_Actions
    udg_Code = udg_ImportCode4
    CodeGen_Load(udg_Code)
    if Trig_CodeGen_Load_4_Func004C() then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 60
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_EM_LevelDiscovered[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_Value[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Other)
    udg_LoadSucces = true
    ClearTextMessagesBJ(GetPlayersAll())
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_CodeGen_Load_4
    gg_trg_CodeGen_Load_4 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_4, function Trig_CodeGen_Load_4_Actions)
endfunction
function Trig_CodeGen_Other_Func002Func003Func001C returns boolean
    if not (GetForLoopIndexA() == 2) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func002Func003C returns boolean
    if not (GetForLoopIndexA() == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func005Func002Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_CodeGen_Other_Func005Func002C returns boolean
    if not (udg_EM_LevelCV[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()))] == 8) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func005Func003C returns boolean
    if not (udg_EM_LevelDiscovered[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()))] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func005Func004C returns boolean
    if not (udg_EM_TargetCV == R2I(GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()))) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func005A
    SetUnitUserData(GetEnumUnit(), udg_EM_LevelCV[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()))])
    if Trig_CodeGen_Other_Func005Func002C() then
        udg_Point = GetUnitLoc(GetEnumUnit())
        EnumDestructablesInCircleBJ(50.00, udg_Point, function Trig_CodeGen_Other_Func005Func002Func002A)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Pearlescence.mdl")
        CreateDestructableLoc(0x42303139, udg_Point, 270.00, 12.00, 0)
        RemoveLocation(udg_Point)
    endif
    if Trig_CodeGen_Other_Func005Func003C() then
        udg_Target = GetEnumUnit()
        ConditionalTriggerExecute(gg_trg_CodeGen_Dungeon)
    endif
    if Trig_CodeGen_Other_Func005Func004C() then
        udg_EM_Target = GetEnumUnit()
        udg_TargetPoint = GetUnitLoc(udg_EM_Target)
        CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
        udg_EM_Effect = GetLastCreatedDestructable()
        RemoveLocation(udg_TargetPoint)
    endif
endfunction
function Trig_CodeGen_Other_Func008Func002Func003Func001C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303136) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func008Func002Func003A
    if Trig_CodeGen_Other_Func008Func002Func003Func001C() then
        udg_Point = GetDestructableLoc(GetEnumDestructable())
        CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
        RemoveLocation(udg_Point)
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_CodeGen_Other_Func008Func002C returns boolean
    if not (udg_TierUnlocked == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func008Func007Func001C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303136) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func008Func007A
    if Trig_CodeGen_Other_Func008Func007Func001C() then
        udg_Point = GetDestructableLoc(GetEnumDestructable())
        CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
        RemoveLocation(udg_Point)
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_CodeGen_Other_Func008C returns boolean
    if not (udg_TierUnlocked == 2) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func010Func001Func001C returns boolean
    if not (udg_SecretUnlocked[GetForLoopIndexA()] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func010Func001C returns boolean
    if not (udg_ART[GetForLoopIndexA()] > 0) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func011C returns boolean
    if not (udg_ART[7] > 0) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func012C returns boolean
    if not (udg_ART[12] > 0) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func013C returns boolean
    if not (udg_ART[16] > 0) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func015C returns boolean
    if not (udg_AS_AbilityStudied[1] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func016C returns boolean
    if not (udg_AS_AbilityStudied[2] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func017C returns boolean
    if not (udg_AS_AbilityStudied[3] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func018C returns boolean
    if not (udg_AS_AbilityStudied[4] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func019C returns boolean
    if not (udg_AS_AbilityStudied[5] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func020C returns boolean
    if not (udg_AS_AbilityStudied[6] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func021C returns boolean
    if not (udg_AS_AbilityStudied[7] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func022C returns boolean
    if not (udg_AS_AbilityStudied[8] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func023C returns boolean
    if not (udg_AS_AbilityStudied[9] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func024C returns boolean
    if not (udg_AS_AbilityStudied[10] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func025C returns boolean
    if not (udg_AS_AbilityStudied[11] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func026C returns boolean
    if not (udg_AS_AbilityStudied[12] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func029Func002Func004Func001Func001C returns boolean
    if not (udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 3) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func029Func002Func004Func001C returns boolean
    if not (udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 2) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func029Func002Func004C returns boolean
    if not (udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func029Func002C returns boolean
    if not (udg_AS_Value[GetUnitUserData(GetEnumUnit())] > 0) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Other_Func029A
    udg_Target = GetEnumUnit()
    if Trig_CodeGen_Other_Func029Func002C() then
        udg_Point = GetUnitLoc(udg_Target)
        CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
        RemoveLocation(udg_Point)
        if Trig_CodeGen_Other_Func029Func002Func004C() then
            udg_MagneticField[1] = GetLastCreatedDestructable()
            udg_AS_Logic[1] = true
            udg_AS_SeriesNumber = 1
            CreateTextTagUnitBJ("TRIGSTR_6487", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[1] = GetLastCreatedTextTag()
        else
            if Trig_CodeGen_Other_Func029Func002Func004Func001C() then
                udg_MagneticField[2] = GetLastCreatedDestructable()
                udg_AS_Logic[2] = true
                udg_AS_SeriesNumber = 2
                CreateTextTagUnitBJ("TRIGSTR_6488", udg_Target, 0, 15.00, 100, 100, 100, 0)
                udg_AS_TextNumber[2] = GetLastCreatedTextTag()
            else
                if Trig_CodeGen_Other_Func029Func002Func004Func001Func001C() then
                    udg_MagneticField[3] = GetLastCreatedDestructable()
                    udg_AS_Logic[3] = true
                    udg_AS_SeriesNumber = 3
                    CreateTextTagUnitBJ("TRIGSTR_6489", udg_Target, 0, 15.00, 100, 100, 100, 0)
                    udg_AS_TextNumber[3] = GetLastCreatedTextTag()
                else
                    udg_MagneticField[4] = GetLastCreatedDestructable()
                    udg_AS_Logic[4] = true
                    udg_AS_SeriesNumber = 4
                    CreateTextTagUnitBJ("TRIGSTR_6490", udg_Target, 0, 15.00, 100, 100, 100, 0)
                    udg_AS_TextNumber[4] = GetLastCreatedTextTag()
                endif
            endif
        endif
        udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
        ConditionalTriggerExecute(gg_trg_Abilities_Remove)
    endif
endfunction
function Trig_CodeGen_Other_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AugmentCost[GetForLoopIndexA()] = udg_AugmentLevel[GetForLoopIndexA()] * 10
        udg_AugmentCost[GetForLoopIndexA()] = udg_AugmentCost[GetForLoopIndexA()] + 50
        if Trig_CodeGen_Other_Func002Func003C() then
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[1])
            udg_Point = GetUnitLoc(gg_unit_h012_0012)
        else
            if Trig_CodeGen_Other_Func002Func003Func001C() then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[2])
                udg_Point = GetUnitLoc(gg_unit_h012_0011)
            else
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[3])
                udg_Point = GetUnitLoc(gg_unit_h012_0013)
            endif
        endif
        CreateTextTagLocBJ(I2S(udg_AugmentLevel[GetForLoopIndexA()]), udg_Point, 150.00, 10, 100, 100, 100, 0)
        udg_GiftText[GetForLoopIndexA()] = GetLastCreatedTextTag()
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_UnitGroup = GetUnitsInRectAll(gg_rct_Tier_3_Camera)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Other_Func005A)
    DestroyGroup(udg_UnitGroup)
    if Trig_CodeGen_Other_Func008C() then
        udg_Difficulty_Unlocked[1] = true
        udg_Difficulty_Unlocked[2] = true
        udg_Difficulty_Unlocked[3] = true
        udg_EM_Boss[1] = true
        udg_EM_Boss[2] = true
        EnumDestructablesInRectAll(gg_rct_Tier_3_Camera, function Trig_CodeGen_Other_Func008Func007A)
    else
        if Trig_CodeGen_Other_Func008Func002C() then
            udg_Difficulty_Unlocked[1] = true
            udg_EM_Boss[1] = true
            EnumDestructablesInRectAll(gg_rct_Tier_2_Camera, function Trig_CodeGen_Other_Func008Func002Func003A)
        endif
    endif
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if Trig_CodeGen_Other_Func010Func001C() then
            udg_Point = GetUnitLoc(udg_CC_SecretUnit[GetForLoopIndexA()])
            CreateTextTagLocBJ(I2S(udg_ART[GetForLoopIndexA()]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[GetForLoopIndexA()]) + 40.00, 10, 100, 100, 100, 0)
            RemoveLocation(udg_Point)
            udg_CC_SecretLevel[GetForLoopIndexA()] = GetLastCreatedTextTag()
            udg_CC_SecretUnlocked[GetForLoopIndexA()] = true
            ShowUnitShow(udg_CC_SecretUnit[GetForLoopIndexA()])
        else
            if Trig_CodeGen_Other_Func010Func001Func001C() then
                udg_CC_SecretUnlocked[GetForLoopIndexA()] = true
                ShowUnitShow(udg_CC_SecretUnit[GetForLoopIndexA()])
            else
                udg_CC_SecretUnlocked[GetForLoopIndexA()] = false
                ShowUnitHide(udg_CC_SecretUnit[GetForLoopIndexA()])
            endif
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_CodeGen_Other_Func011C() then
        udg_ChanceCrit = udg_ChanceCrit + I2R(udg_ART[7])
    endif
    if Trig_CodeGen_Other_Func012C() then
        udg_ChanceBlock = udg_ChanceBlock + I2R(udg_ART[12])
    endif
    if Trig_CodeGen_Other_Func013C() then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
    endif
    if Trig_CodeGen_Other_Func015C() then
        udg_Target = gg_unit_h006_0081
        RemoveDestructable(gg_dest_B003_2936)
        ShowDestructableBJ(true, gg_dest_B00B_1355)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func016C() then
        udg_Target = gg_unit_h006_0075
        RemoveDestructable(gg_dest_B003_2937)
        ShowDestructableBJ(true, gg_dest_B00B_1357)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func017C() then
        udg_Target = gg_unit_h006_0077
        RemoveDestructable(gg_dest_B003_2939)
        ShowDestructableBJ(true, gg_dest_B00B_1354)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func018C() then
        udg_Target = gg_unit_h006_0079
        RemoveDestructable(gg_dest_B003_2941)
        ShowDestructableBJ(true, gg_dest_B00B_1356)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func019C() then
        udg_Target = gg_unit_h006_0082
        RemoveDestructable(gg_dest_B003_2935)
        ShowDestructableBJ(true, gg_dest_B00B_1366)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func020C() then
        udg_Target = gg_unit_h006_0076
        RemoveDestructable(gg_dest_B003_2938)
        ShowDestructableBJ(true, gg_dest_B00B_1367)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func021C() then
        udg_Target = gg_unit_h006_0078
        RemoveDestructable(gg_dest_B003_2940)
        ShowDestructableBJ(true, gg_dest_B00B_1389)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func022C() then
        udg_Target = gg_unit_h006_0080
        RemoveDestructable(gg_dest_B003_2942)
        ShowDestructableBJ(true, gg_dest_B00B_1390)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func023C() then
        udg_Target = gg_unit_h006_0071
        RemoveDestructable(gg_dest_B003_2928)
        ShowDestructableBJ(true, gg_dest_B00B_1359)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func024C() then
        udg_Target = gg_unit_h006_0069
        RemoveDestructable(gg_dest_B003_2929)
        ShowDestructableBJ(true, gg_dest_B00B_1362)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func025C() then
        udg_Target = gg_unit_h006_0073
        RemoveDestructable(gg_dest_B003_2932)
        ShowDestructableBJ(true, gg_dest_B00B_1361)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if Trig_CodeGen_Other_Func026C() then
        udg_Target = gg_unit_h006_0067
        RemoveDestructable(gg_dest_B003_2930)
        ShowDestructableBJ(true, gg_dest_B00B_1360)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    udg_UnitGroup = GetUnitsInRectAll(gg_rct_Abilities)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Other_Func029A)
    DestroyGroup(udg_UnitGroup)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_CodeGen_Other
    gg_trg_CodeGen_Other = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Other, function Trig_CodeGen_Other_Actions)
endfunction
function Trig_CodeGen_Abilities_Actions
    UnitAddAbilityBJ(0x4130364A, udg_Target)
    UnitAddAbilityBJ(0x4130364B, udg_Target)
    UnitAddAbilityBJ(0x4130364C, udg_Target)
    UnitAddAbilityBJ(0x4130364D, udg_Target)
    UnitRemoveAbilityBJ(0x41303241, udg_Target)
endfunction
function InitTrig_CodeGen_Abilities
    gg_trg_CodeGen_Abilities = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Abilities, function Trig_CodeGen_Abilities_Actions)
endfunction
function Trig_CodeGen_Dungeon_Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001Func002Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001Func002C returns boolean
    if not (GetUnitUserData(udg_Target) == 73) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 72) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 71) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 6) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 4) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003Func001C returns boolean
    if not (GetUnitUserData(udg_Target) == 3) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Func003C returns boolean
    if not (GetUnitUserData(udg_Target) == 1) then
        return false
    endif
    return true
endfunction
function Trig_CodeGen_Dungeon_Actions
    udg_Point = GetUnitLoc(udg_Target)
    EnumDestructablesInCircleBJ(50.00, udg_Point, function Trig_CodeGen_Dungeon_Func002A)
    if Trig_CodeGen_Dungeon_Func003C() then
        CreateDestructableLoc(0x42303142, udg_Point, 270.00, 12.00, 0)
    else
        if Trig_CodeGen_Dungeon_Func003Func001C() then
            CreateDestructableLoc(0x42303143, udg_Point, 270.00, 12.00, 0)
        else
            if Trig_CodeGen_Dungeon_Func003Func001Func001C() then
                CreateDestructableLoc(0x42303144, udg_Point, 270.00, 12.00, 0)
            else
                if Trig_CodeGen_Dungeon_Func003Func001Func001Func001C() then
                    CreateDestructableLoc(0x42303137, udg_Point, 270.00, 12.00, 0)
                else
                    if Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001C() then
                        CreateDestructableLoc(0x42303145, udg_Point, 270.00, 12.00, 0)
                    else
                        if Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303341, udg_Point, 270.00, 12.00, 0)
                        else
                            if Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001Func002C() then
                                CreateDestructableLoc(0x42303138, udg_Point, 270.00, 12.00, 0)
                            else
                                if Trig_CodeGen_Dungeon_Func003Func001Func001Func001Func001Func001Func002Func001C() then
                                    CreateDestructableLoc(0x42303342, udg_Point, 270.00, 12.00, 0)
                                else
                                    CreateDestructableLoc(0x42303139, udg_Point, 270.00, 12.00, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_Point)
endfunction
function InitTrig_CodeGen_Dungeon
    gg_trg_CodeGen_Dungeon = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Dungeon, function Trig_CodeGen_Dungeon_Actions)
endfunction
function Trig_Loading_Succes_Func001C returns boolean
    if not udg_LoadSucces then
        return false
    endif
    return true
endfunction
function Trig_Loading_Succes_Actions
    if Trig_Loading_Succes_Func001C() then
        CinematicModeExBJ(false, GetPlayersAll(), 2.00)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
        ConditionalTriggerExecute(gg_trg_Attributes_Multiboard)
        udg_TutorialHint[4] = true
        ConditionalTriggerExecute(gg_trg_QG_Generate)
        DestroyTrigger(gg_trg_Initialisation_Dialog)
    else
        DialogClearBJ(udg_InitDialog)
        DialogSetMessageBJ(udg_InitDialog, "TRIGSTR_6349")
        DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6298")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6299")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_InitDialog, Player(0))
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Loading_Succes
    gg_trg_Loading_Succes = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Loading_Succes, udg_LoadingTimer)
    TriggerAddAction(gg_trg_Loading_Succes, function Trig_Loading_Succes_Actions)
endfunction
function Trig_Map_Enter_Conditions returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Enter_Func020Func001Func002C returns boolean
    if not (not udg_EM_Boss[1]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Enter_Func020Func001C returns boolean
    if not udg_EM_Boss[1] then
        return false
    endif
    return true
endfunction
function Trig_Map_Enter_Func020C returns boolean
    if not udg_EM_Boss[2] then
        return false
    endif
    return true
endfunction
function Trig_Map_Enter_Actions
    VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_FIRE, 0.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    ClearTextMessagesBJ(GetPlayersAll())
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    ResetTerrainFogBJ()
    EnableTrigger(gg_trg_Trees_Camera_Off)
    udg_Point = GetRectCenter(gg_rct_Stop_Unit)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Decrease)
    DisableTrigger(gg_trg_Leave_Hero_Regions)
    EnableTrigger(gg_trg_Camera_Tree)
    udg_Target = udg_EM_Target
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    udg_Camera = gg_cam_Dungeon_Camera
    if Trig_Map_Enter_Func020C() then
        SetCameraBoundsToRect(gg_rct_Tier_3_Camera)
    else
        if Trig_Map_Enter_Func020Func001C() then
            SetCameraBoundsToRect(gg_rct_Tier_2_Camera)
        else
            if Trig_Map_Enter_Func020Func001Func002C() then
                SetCameraBoundsToRect(gg_rct_Tier_1_Camera)
            endif
        endif
    endif
    CameraSetSmoothingFactor(10.00)
    CameraSetupApplyForceDuration(gg_cam_Dungeon_Camera, true, 0.00)
    PanCameraToTimed(GetLocationX(udg_TargetPoint), GetLocationY(udg_TargetPoint), 0.0)
    SelectUnitSingle(udg_EM_Target)
    udg_CameraDistance = 1150
    udg_CameraAngle = 275
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
endfunction
function InitTrig_Map_Enter
    gg_trg_Map_Enter = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Map_Enter, udg_TeleportDialog)
    TriggerAddCondition(gg_trg_Map_Enter, Condition(function Trig_Map_Enter_Conditions))
    TriggerAddAction(gg_trg_Map_Enter, function Trig_Map_Enter_Actions)
endfunction
function Trig_Map_Generate_Func014Func002Func001Func004C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303136) then
        return false
    endif
    return true
endfunction
function Trig_Map_Generate_Func014Func002Func001A
    udg_Point = GetDestructableLoc(GetEnumDestructable())
    CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
    RemoveLocation(udg_Point)
    if Trig_Map_Generate_Func014Func002Func001Func004C() then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_Map_Generate_Func014Func002Func003Func001Func004C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303136) then
        return false
    endif
    return true
endfunction
function Trig_Map_Generate_Func014Func002Func003Func001A
    udg_Point = GetDestructableLoc(GetEnumDestructable())
    CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
    RemoveLocation(udg_Point)
    if Trig_Map_Generate_Func014Func002Func003Func001Func004C() then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_Map_Generate_Func014Func002Func003Func003A
    SetUnitUserData(GetEnumUnit(), 7)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func010A
    SetUnitUserData(GetEnumUnit(), 1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func012A
    SetUnitUserData(GetEnumUnit(), 2)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func014A
    SetUnitUserData(GetEnumUnit(), 3)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func016A
    SetUnitUserData(GetEnumUnit(), 4)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func018A
    SetUnitUserData(GetEnumUnit(), 71)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func020A
    SetUnitUserData(GetEnumUnit(), 72)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003Func022A
    SetUnitUserData(GetEnumUnit(), 74)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func003C returns boolean
    if not (udg_EM_Generate == 3) then
        return false
    endif
    return true
endfunction
function Trig_Map_Generate_Func014Func002Func007A
    SetUnitUserData(GetEnumUnit(), 7)
endfunction
function Trig_Map_Generate_Func014Func002Func009A
    SetUnitUserData(GetEnumUnit(), 1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func011A
    SetUnitUserData(GetEnumUnit(), 2)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func013A
    SetUnitUserData(GetEnumUnit(), 3)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func015A
    SetUnitUserData(GetEnumUnit(), 4)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func017A
    SetUnitUserData(GetEnumUnit(), 71)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func019A
    SetUnitUserData(GetEnumUnit(), 72)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002Func021A
    SetUnitUserData(GetEnumUnit(), 74)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func002C returns boolean
    if not (udg_EM_Generate == 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Generate_Func014Func008A
    SetUnitUserData(GetEnumUnit(), 7)
endfunction
function Trig_Map_Generate_Func014Func010A
    SetUnitUserData(GetEnumUnit(), 1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func012A
    SetUnitUserData(GetEnumUnit(), 3)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func014A
    SetUnitUserData(GetEnumUnit(), 4)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func016A
    SetUnitUserData(GetEnumUnit(), 71)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014Func018A
    SetUnitUserData(GetEnumUnit(), 72)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction
function Trig_Map_Generate_Func014C returns boolean
    if not (udg_EM_Generate == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Generate_Actions
    if Trig_Map_Generate_Func014C() then
        udg_UnitGroup = GetUnitsInRectAll(gg_rct_Tier_1)
        GroupRemoveUnitSimple(gg_unit_h00K_0105, udg_UnitGroup)
        GroupRemoveUnitSimple(gg_unit_h00K_0095, udg_UnitGroup)
        SetUnitUserData(gg_unit_h00K_0105, 6)
        SetUnitUserData(gg_unit_h00K_0095, 7)
        ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func008A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func010A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func012A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func014A)
        ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func016A)
        ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func018A)
        DestroyGroup(udg_UnitGroup)
    else
        if Trig_Map_Generate_Func014Func002C() then
            EnumDestructablesInRectAll(gg_rct_Tier_2, function Trig_Map_Generate_Func014Func002Func001A)
            udg_UnitGroup = GetUnitsInRectAll(gg_rct_Tier_2)
            GroupRemoveUnitSimple(gg_unit_h00K_0123, udg_UnitGroup)
            SetUnitUserData(gg_unit_h00K_0123, 6)
            ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func002Func007A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func009A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func011A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func013A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func015A)
            ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func017A)
            ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func019A)
            ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func021A)
            DestroyGroup(udg_UnitGroup)
        else
            if Trig_Map_Generate_Func014Func002Func003C() then
                EnumDestructablesInRectAll(gg_rct_Tier_3, function Trig_Map_Generate_Func014Func002Func003Func001A)
                udg_UnitGroup = GetUnitsInRectAll(gg_rct_Tier_3)
                ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func002Func003Func003A)
                GroupRemoveUnitSimple(gg_unit_h00K_0142, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0100, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0155, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0153, udg_UnitGroup)
                SetUnitUserData(gg_unit_h00K_0142, 6)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func010A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func012A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func014A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func016A)
                ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func018A)
                ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func020A)
                ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func022A)
                SetUnitUserData(gg_unit_h00K_0100, 73)
                SetUnitUserData(gg_unit_h00K_0155, 73)
                SetUnitUserData(gg_unit_h00K_0153, 73)
                DestroyGroup(udg_UnitGroup)
            endif
        endif
    endif
endfunction
function InitTrig_Map_Generate
    gg_trg_Map_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Generate, function Trig_Map_Generate_Actions)
endfunction
function Trig_Map_Buttons_Conditions returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6830304B) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func002C returns boolean
    if not (udg_EM_EncounterChance < 75) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func003C returns boolean
    if not (GetRandomInt(1, 100) <= udg_EM_EncounterChance) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func001C returns boolean
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0142) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0123) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0105) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func011C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0142) then
        return false
    endif
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 3) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009C returns boolean
    if not Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func011C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func010C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0123) then
        return false
    endif
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009C returns boolean
    if not Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func010C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func010C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00K_0105) then
        return false
    endif
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003C returns boolean
    if not Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func010C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func001C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func002Func002C returns boolean
    if SubStringBJ(I2S(GetUnitUserData(udg_EM_Target)), 1, 1) == "7" then
        return true
    endif
    if GetUnitUserData(GetTriggerUnit()) == 8 then
        return true
    endif
    if GetUnitUserData(GetTriggerUnit()) == 5 then
        return true
    endif
    return false
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003Func002C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6830304B) then
        return false
    endif
    if not Trig_Map_Buttons_Func002Func004Func001Func003Func002Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001Func003C returns boolean
    if not Trig_Map_Buttons_Func002Func004Func001Func003Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func001C returns boolean
    if not (GetSpellAbilityId() == 0x4130354D) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004Func007C returns boolean
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) >= udg_EM_Cost) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002Func004C returns boolean
    if not (GetSpellAbilityId() == 0x4130354E) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func002C returns boolean
    if not (GetSpellAbilityId() == 0x4130345A) then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Func003C returns boolean
    if not udg_EM_Bool then
        return false
    endif
    return true
endfunction
function Trig_Map_Buttons_Actions
    if Trig_Map_Buttons_Func002C() then
        ClearTextMessagesBJ(GetPlayersAll())
        if Trig_Map_Buttons_Func002Func002C() then
            udg_EM_EncounterChance = udg_EM_EncounterChance + 4
        endif
        if Trig_Map_Buttons_Func002Func003C() then
            UnitAddAbilityBJ(0x4130345A, GetTriggerUnit())
            udg_EM_Bool = false
            udg_EM_Encounter = true
            udg_EM_EncounterChance = -4
            ConditionalTriggerExecute(gg_trg_Map_Events)
        else
            udg_EM_Encounter = false
            udg_EM_Bool = true
        endif
    else
        if Trig_Map_Buttons_Func002Func004C() then
            udg_D_Point1 = GetUnitLoc(udg_EM_Target)
            udg_D_Point2 = GetUnitLoc(udg_Target)
            udg_EM_Cost = R2I(DistanceBetweenPoints(udg_D_Point1, udg_D_Point2))
            udg_EM_Cost = udg_EM_Cost / 8
            udg_EM_Encounter = false
            if Trig_Map_Buttons_Func002Func004Func007C() then
                udg_EM_Bool = true
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_EM_Cost)
            else
                udg_EM_Bool = false
                UnitRemoveAbilityBJ(0x4130354E, GetTriggerUnit())
                UnitAddAbilityBJ(0x4130354E, GetTriggerUnit())
                ClearTextMessagesBJ(GetPlayersAll())
                DisplayTimedTextToForce(GetPlayersAll(), 1.00, "Понадобится Света: " + I2S(udg_EM_Cost))
            endif
        else
            if Trig_Map_Buttons_Func002Func004Func001C() then
                VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_FIRE, 100.00)
                udg_EM_BossRoom = false
                if Trig_Map_Buttons_Func002Func004Func001Func003C() then
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 4
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_EM_BossDead[GetForLoopIndexA()] = true
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                    ConditionalTriggerExecute(gg_trg_Gen_Start)
                else
                    if Trig_Map_Buttons_Func002Func004Func001Func003Func001C() then
                        udg_EnchantingRoom = true
                        EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                        EnableTrigger(gg_trg_Escape_Dialog)
                        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                        SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
                    else
                        if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001C() then
                            udg_OnkieRoom = true
                            EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                            EnableTrigger(gg_trg_Escape_Dialog)
                            ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                            SetDayNightModels("", "")
                        else
                            if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001C() then
                                udg_CS_Bool = true
                                CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                                ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                                SetDayNightModels("", "")
                            else
                                if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006C() then
                                    if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func001C() then
                                        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
                                        udg_ER_Logic = true
                                        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                                        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                                        ConditionalTriggerExecute(gg_trg_Edemor_Start)
                                    else
                                        ClearTextMessagesBJ(GetPlayersAll())
                                        DisplayTimedTextToForce(GetPlayersAll(), 1.00, "TRIGSTR_5280")
                                    endif
                                else
                                    if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003C() then
                                        udg_EM_BossEnterDialog = 1
                                        DialogClearBJ(udg_MapBossDialog)
                                        DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6466")
                                        DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6469")
                                        udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                        DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6470")
                                        udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                        BlzEnableCursor(true)
                                        DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                    else
                                        if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009C() then
                                            udg_EM_BossEnterDialog = 2
                                            DialogClearBJ(udg_MapBossDialog)
                                            DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6472")
                                            DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6474")
                                            udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                            DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6475")
                                            udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                            BlzEnableCursor(true)
                                            DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                        else
                                            if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009C() then
                                                udg_EM_BossEnterDialog = 3
                                                DialogClearBJ(udg_MapBossDialog)
                                                DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6478")
                                                DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6479")
                                                udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                                DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6480")
                                                udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                                BlzEnableCursor(true)
                                                DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                            else
                                                ClearTextMessagesBJ(GetPlayersAll())
                                                if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010C() then
                                                    DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6427")
                                                else
                                                    if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010Func001C() then
                                                        DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6426")
                                                    else
                                                        if Trig_Map_Buttons_Func002Func004Func001Func003Func001Func001Func001Func006Func003Func009Func009Func010Func001Func001C() then
                                                            DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6425")
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Map_Buttons_Func003C() then
        ConditionalTriggerExecute(gg_trg_Map_Move)
    endif
endfunction
function InitTrig_Map_Buttons
    gg_trg_Map_Buttons = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Map_Buttons, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Map_Buttons, Condition(function Trig_Map_Buttons_Conditions))
    TriggerAddAction(gg_trg_Map_Buttons, function Trig_Map_Buttons_Actions)
endfunction
function Trig_Map_Boss_Button_Func002Func005Func001C returns boolean
    if not (udg_EM_BossEnterDialog == 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Boss_Button_Func002Func005C returns boolean
    if not (udg_EM_BossEnterDialog == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Boss_Button_Func002C returns boolean
    if not (GetClickedButtonBJ() == udg_MapBossButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Boss_Button_Actions
    if Trig_Map_Boss_Button_Func002C() then
        udg_EM_BossRoom = true
        udg_EM_Bool = false
        udg_EM_Encounter = true
        udg_ARTInteger[4] = 0
        if Trig_Map_Boss_Button_Func002Func005C() then
            udg_EM_BossLevel = gg_unit_h00K_0105
            udg_EM_BossCreate[1] = true
            udg_EM_BossDead[1] = false
            SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
            udg_D_CreepType[1] = 0x6E303034
            udg_D_CreepType[2] = 0x6E303030
            udg_D_CreepType[3] = 0x6E303035
            udg_D_CreepType[4] = 0x6E30304A
            udg_D_CreepType[5] = 0x6E30304B
            udg_CC_IngredientDrop = 3
            SetTerrainFogExBJ(0, 500.00, 10000.00, 0.50, 0.00, 100.00, 0.00)
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6462", gg_snd_HeroAlchemistYes2, "TRIGSTR_6463", bj_TIMETYPE_ADD, 0, false)
        else
            if Trig_Map_Boss_Button_Func002Func005Func001C() then
                udg_EM_BossLevel = gg_unit_h00K_0123
                udg_EM_BossCreate[2] = true
                udg_EM_BossDead[2] = false
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 2)
                EnableTrigger(gg_trg_Boss_II_Phase_2_Init)
                udg_D_CreepType[1] = 0x6E30304E
                udg_D_CreepType[2] = 0x6E303043
                udg_D_CreepType[3] = 0x6E30304E
                udg_D_CreepType[4] = 0x6E303050
                udg_D_CreepType[5] = 0x6E303050
                udg_CC_IngredientDrop = 5
                SetTerrainFogExBJ(0, 1500.00, 6000.00, 0.50, 70.00, 50.00, 0.00)
                TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6460", gg_snd_O04Mannoroth38, "TRIGSTR_6461", bj_TIMETYPE_ADD, 0, false)
            else
                udg_EM_BossLevel = gg_unit_h00K_0142
                udg_EM_BossCreate[3] = true
                udg_EM_BossDead[3] = false
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 3)
                EnableTrigger(gg_trg_Boss_III_Portal_Use)
                udg_D_CreepType[1] = 0x6E303051
                udg_D_CreepType[2] = 0x6E303041
                udg_D_CreepType[3] = 0x6E303056
                udg_D_CreepType[4] = 0x6E303052
                udg_D_CreepType[5] = 0x6E303055
                udg_CC_IngredientDrop = 9
                SetTerrainFogExBJ(0, 1300.00, 5000.00, 0.50, 0.00, 0.00, 0.00)
            endif
        endif
        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
        ConditionalTriggerExecute(gg_trg_Gen_Boss)
    endif
endfunction
function InitTrig_Map_Boss_Button
    gg_trg_Map_Boss_Button = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Map_Boss_Button, udg_MapBossDialog)
    TriggerAddAction(gg_trg_Map_Boss_Button, function Trig_Map_Boss_Button_Actions)
endfunction
function Trig_Map_Move_Func002Func003A
    udg_EM_Target = GetEnumUnit()
endfunction
function Trig_Map_Move_Func002C returns boolean
    if not udg_EM_Encounter then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func012A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002Func002Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002Func002C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 73) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 72) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003Func001Func001Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 71) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003Func001Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 6) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001Func003C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Func016C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Move_Actions
    UnitRemoveAbilityBJ(0x4130354D, udg_EM_Target)
    if Trig_Map_Move_Func002C() then
        udg_EM_Encounter = false
        ForGroupBJ(GetRandomSubGroup(1, udg_EM_EventGroup), function Trig_Map_Move_Func002Func003A)
    else
        udg_EM_Target = udg_Target
    endif
    UnitRemoveAbilityBJ(0x4130345A, udg_EM_Target)
    UnitRemoveAbilityBJ(0x4130354E, udg_EM_Target)
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
    udg_EM_LevelDiscovered[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, udg_EM_Target))] = 1
    udg_EM_TargetCV = R2I(GetUnitStateSwap(UNIT_STATE_LIFE, udg_EM_Target))
    GroupAddUnitSimple(udg_EM_Target, udg_EM_EventGroup)
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_EM_Target)
    udg_Point = GetUnitLoc(udg_EM_Target)
    EnumDestructablesInCircleBJ(50.00, udg_Point, function Trig_Map_Move_Func012A)
    RemoveDestructable(udg_EM_Effect)
    CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
    udg_EM_Effect = GetLastCreatedDestructable()
    if Trig_Map_Move_Func016C() then
        CreateDestructableLoc(0x42303142, udg_Point, 270.00, 12.00, 0)
    else
        if Trig_Map_Move_Func016Func001C() then
            CreateDestructableLoc(0x42303339, udg_Point, 270.00, 12.00, 0)
        else
            if Trig_Map_Move_Func016Func001Func003C() then
                CreateDestructableLoc(0x42303143, udg_Point, 270.00, 12.00, 0)
            else
                if Trig_Map_Move_Func016Func001Func003Func001C() then
                    CreateDestructableLoc(0x42303144, udg_Point, 270.00, 12.00, 0)
                else
                    if Trig_Map_Move_Func016Func001Func003Func001Func001C() then
                        CreateDestructableLoc(0x42303137, udg_Point, 270.00, 12.00, 0)
                    else
                        if Trig_Map_Move_Func016Func001Func003Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303145, udg_Point, 270.00, 12.00, 0)
                        else
                            if Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002C() then
                                CreateDestructableLoc(0x42303341, udg_Point, 270.00, 12.00, 0)
                            else
                                if Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002Func002C() then
                                    CreateDestructableLoc(0x42303138, udg_Point, 270.00, 12.00, 0)
                                else
                                    if Trig_Map_Move_Func016Func001Func003Func001Func001Func001Func002Func002Func001C() then
                                        CreateDestructableLoc(0x42303342, udg_Point, 270.00, 12.00, 0)
                                    else
                                        CreateDestructableLoc(0x42303139, udg_Point, 270.00, 12.00, 0)
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Map_Move
    gg_trg_Map_Move = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Move, function Trig_Map_Move_Actions)
endfunction
function Trig_Map_Choose_Conditions returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6830304B) then
        return false
    endif
    return true
endfunction
function Trig_Map_Choose_Func015Func001C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) >= 180.00) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) != 10) then
        return false
    endif
    if not udg_Difficulty_Unlocked[1] then
        return false
    endif
    return true
endfunction
function Trig_Map_Choose_Func015Func003C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) <= 180.00) then
        return false
    endif
    if not (GetTriggerUnit() != udg_EM_Target) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) != 10) then
        return false
    endif
    return true
endfunction
function Trig_Map_Choose_Func015C returns boolean
    if not Trig_Map_Choose_Func015Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Map_Choose_Actions
    UnitRemoveAbilityBJ(0x4130345A, udg_Target)
    UnitRemoveAbilityBJ(0x4130354E, udg_Target)
    udg_Target = GetTriggerUnit()
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    ClearTextMessagesBJ(GetPlayersAll())
    udg_D_Point1 = GetUnitLoc(udg_EM_Target)
    udg_D_Point2 = GetUnitLoc(GetTriggerUnit())
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
    if Trig_Map_Choose_Func015C() then
        UnitAddAbilityBJ(0x4130345A, GetTriggerUnit())
    else
        if Trig_Map_Choose_Func015Func001C() then
            UnitAddAbilityBJ(0x4130354E, GetTriggerUnit())
        endif
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction
function InitTrig_Map_Choose
    gg_trg_Map_Choose = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Map_Choose, Player(0), true)
    TriggerAddCondition(gg_trg_Map_Choose, Condition(function Trig_Map_Choose_Conditions))
    TriggerAddAction(gg_trg_Map_Choose, function Trig_Map_Choose_Actions)
endfunction
function Trig_Map_Events_Func005Func001Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005Func001Func002Func002Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005Func001Func002Func002C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005Func001Func002C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Func005C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Actions
    udg_RandomNumber = GetRandomInt(1, 4)
    udg_EventAttribute = 10 + GetHeroLevel(udg_Arct)
    udg_EventLux = udg_EventAttribute * 3
    DialogClearBJ(udg_EventDialog)
    if Trig_Map_Events_Func005C() then
        DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_5430")
        DialogAddButtonBJ(udg_EventDialog, "TRIGSTR_5431")
        udg_EM_Encounter = true
        ConditionalTriggerExecute(gg_trg_Map_Move)
    else
        if Trig_Map_Events_Func005Func001C() then
            if Trig_Map_Events_Func005Func001Func001C() then
                DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_5433")
                DialogAddButtonBJ(udg_EventDialog, "Разгрести (необходимо " + (I2S(udg_EventAttribute) + " стойкости)."))
            else
                DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_6712")
                DialogAddButtonBJ(udg_EventDialog, "Откатить (необходимо " + (I2S(udg_EventAttribute) + " стойкости)."))
            endif
            udg_EventButton[1] = GetLastCreatedButtonBJ()
        else
            if Trig_Map_Events_Func005Func001Func002C() then
                if Trig_Map_Events_Func005Func001Func002Func001C() then
                    DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_6713")
                    DialogAddButtonBJ(udg_EventDialog, "Изучить (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
                else
                    DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_6714")
                    DialogAddButtonBJ(udg_EventDialog, "Отгадать (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
                endif
                udg_EventButton[2] = GetLastCreatedButtonBJ()
            else
                if Trig_Map_Events_Func005Func001Func002Func002C() then
                    if Trig_Map_Events_Func005Func001Func002Func002Func001C() then
                        DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_6715")
                        DialogAddButtonBJ(udg_EventDialog, "Пройти (необходимо " + (I2S(udg_EventAttribute) + " ловкости)."))
                    else
                        DialogSetMessageBJ(udg_EventDialog, "TRIGSTR_6716")
                        DialogAddButtonBJ(udg_EventDialog, "Бежать! (необходимо " + (I2S(udg_EventAttribute) + " ловкости)."))
                    endif
                    udg_EventButton[3] = GetLastCreatedButtonBJ()
                endif
            endif
        endif
    endif
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_EventDialog, Player(0))
endfunction
function InitTrig_Map_Events
    gg_trg_Map_Events = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Events, function Trig_Map_Events_Actions)
endfunction
function Trig_Map_Events_Buttons_Func001Func001Func001Func001Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 50) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func001Func001Func001C returns boolean
    if not (GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) >= udg_EventAttribute) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_EventButton[3]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 50) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func001Func002C returns boolean
    if not (GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true) >= udg_EventAttribute) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_EventButton[2]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 50) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001Func002C returns boolean
    if not (GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) >= udg_EventAttribute) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_EventButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func002Func001C returns boolean
    if not (udg_RandomNumber != 1) then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Func002C returns boolean
    if not udg_EventSucces then
        return false
    endif
    return true
endfunction
function Trig_Map_Events_Buttons_Actions
    if Trig_Map_Events_Buttons_Func001C() then
        if Trig_Map_Events_Buttons_Func001Func002C() then
            udg_EventSucces = true
        else
            if Trig_Map_Events_Buttons_Func001Func002Func001C() then
                udg_EventSucces = true
            else
                udg_EventSucces = false
            endif
        endif
    else
        if Trig_Map_Events_Buttons_Func001Func001C() then
            if Trig_Map_Events_Buttons_Func001Func001Func002C() then
                udg_EventSucces = true
            else
                if Trig_Map_Events_Buttons_Func001Func001Func002Func001C() then
                    udg_EventSucces = true
                else
                    udg_EventSucces = false
                endif
            endif
        else
            if Trig_Map_Events_Buttons_Func001Func001Func001C() then
                if Trig_Map_Events_Buttons_Func001Func001Func001Func001C() then
                    udg_EventSucces = true
                else
                    if Trig_Map_Events_Buttons_Func001Func001Func001Func001Func001C() then
                        udg_EventSucces = true
                    else
                        udg_EventSucces = false
                    endif
                endif
            endif
        endif
    endif
    if Trig_Map_Events_Buttons_Func002C() then
        CreateTextTagUnitBJ("TRIGSTR_6709", udg_Target, 0, 10.00, 0.00, 100.00, 0.00, 0)
    else
        if Trig_Map_Events_Buttons_Func002Func001C() then
            SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_EventLux)
            CreateTextTagUnitBJ("TRIGSTR_6711", udg_Target, 0, 10.00, 100.00, 0.00, 0.00, 0)
        endif
    endif
    udg_EventSucces = false
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
endfunction
function InitTrig_Map_Events_Buttons
    gg_trg_Map_Events_Buttons = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Map_Events_Buttons, udg_EventDialog)
    TriggerAddAction(gg_trg_Map_Events_Buttons, function Trig_Map_Events_Buttons_Actions)
endfunction
function Trig_Edemor_Start_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[GetForLoopIndexA()] = udg_AS_AbilityEXP[GetForLoopIndexA()]
        udg_AS_AbilityLVL_Base[GetForLoopIndexA()] = udg_AS_AbilityLVL[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_EX_Level_Base = GetHeroLevel(udg_Arct)
    udg_EX_Exp_Base = GetHeroXP(udg_Arct)
    SetCameraBoundsToRect(GetPlayableMapRect())
    AddItemToStockBJ(0x49303158, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x49303159, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x4930315A, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x49303230, gg_unit_h00V_0063, 0, 1)
    udg_Point = GetRectCenter(gg_rct_Arena_Enter)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    ShowUnitShow(gg_unit_h00V_0063)
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, 0.00)
    QueueUnitAnimationBJ(gg_unit_h00V_0063, "stand")
    udg_Point = GetUnitLoc(gg_unit_h00V_0063)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\StompRed.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    EnableTrigger(gg_trg_Creep_Kill)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    EnablePreSelect(true, true)
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = GetLastCreatedUnit()
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = GetLastCreatedUnit()
    RemoveLocation(udg_Point)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
endfunction
function InitTrig_Edemor_Start
    gg_trg_Edemor_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Edemor_Start, function Trig_Edemor_Start_Actions)
endfunction
function Trig_Edemor_Process_Func011Func001Func001Func001Func001C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303230) then
        return false
    endif
    if not (udg_ER_Count < 10 + 2 * udg_TierUnlocked) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func001Func001Func001C returns boolean
    if not Trig_Edemor_Process_Func011Func001Func001Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func001Func001Func002C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x4930315A) then
        return false
    endif
    if not (udg_ER_Count < 10 + 2 * udg_TierUnlocked) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func001Func001C returns boolean
    if not Trig_Edemor_Process_Func011Func001Func001Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func001Func002C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303159) then
        return false
    endif
    if not (udg_ER_Count < 10 + 2 * udg_TierUnlocked) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func001C returns boolean
    if not Trig_Edemor_Process_Func011Func001Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011Func002C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303158) then
        return false
    endif
    if not (udg_ER_Count < 10 + 2 * udg_TierUnlocked) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func011C returns boolean
    if not Trig_Edemor_Process_Func011Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Func017C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303231) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Process_Actions
    RemoveItemFromStockBJ(0x49303158, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303159, GetTriggerUnit())
    RemoveItemFromStockBJ(0x4930315A, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303230, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303231, GetTriggerUnit())
    AddItemToStockBJ(0x49303158, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303159, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x4930315A, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303230, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303231, GetTriggerUnit(), 0, 1)
    if Trig_Edemor_Process_Func011C() then
        udg_ER_Creeps[1] = udg_ER_Creeps[1] + 1
        udg_ER_Reward = udg_ER_Reward + 4
        udg_ER_Count = udg_ER_Count + 1
    else
        if Trig_Edemor_Process_Func011Func001C() then
            udg_ER_Creeps[2] = udg_ER_Creeps[2] + 1
            udg_ER_Reward = udg_ER_Reward + 6
            udg_ER_Count = udg_ER_Count + 1
        else
            if Trig_Edemor_Process_Func011Func001Func001C() then
                udg_ER_Creeps[3] = udg_ER_Creeps[3] + 1
                udg_ER_Reward = udg_ER_Reward + 8
                udg_ER_Count = udg_ER_Count + 1
            else
                if Trig_Edemor_Process_Func011Func001Func001Func001C() then
                    udg_ER_Creeps[4] = udg_ER_Creeps[4] + 1
                    udg_ER_Reward = udg_ER_Reward + 10
                    udg_ER_Count = udg_ER_Count + 1
                endif
            endif
        endif
    endif
    ClearTextMessagesBJ(GetPlayersAll())
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Слабых монстров: " + I2S(udg_ER_Creeps[1]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Обычных монстров: " + I2S(udg_ER_Creeps[2]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Сильных монстров: " + I2S(udg_ER_Creeps[3]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Ужасных монстров: " + I2S(udg_ER_Creeps[4]))
    if Trig_Edemor_Process_Func017C() then
        RemoveItemFromStockBJ(0x49303158, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303159, GetTriggerUnit())
        RemoveItemFromStockBJ(0x4930315A, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303230, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303231, GetTriggerUnit())
        EnableTrigger(gg_trg_Creep_Kill)
        EnableTrigger(gg_trg_Edemor_Check)
        ClearTextMessagesBJ(GetPlayersAll())
        EnableTrigger(gg_trg_Edemor_Transparent)
        SetUnitAnimation(gg_unit_h00V_0063, "death")
        EnableTrigger(gg_trg_Edemium_Hero_Dies)
        EnableTrigger(gg_trg_Edemor_Periodic)
    endif
    RemoveItem(GetSoldItem())
endfunction
function InitTrig_Edemor_Process
    gg_trg_Edemor_Process = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Edemor_Process, gg_unit_h00V_0063, EVENT_UNIT_SELL_ITEM)
    TriggerAddAction(gg_trg_Edemor_Process, function Trig_Edemor_Process_Actions)
endfunction
function Trig_Edemor_Periodic_Func001Func010Func012Func012C returns boolean
    if not (udg_ER_Creeps[4] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Periodic_Func001Func010Func012C returns boolean
    if not (udg_ER_Creeps[3] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Periodic_Func001Func010C returns boolean
    if not (udg_ER_Creeps[2] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Periodic_Func001C returns boolean
    if not (udg_ER_Creeps[1] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Periodic_Actions
    if Trig_Edemor_Periodic_Func001C() then
        udg_ER_Creeps[1] = udg_ER_Creeps[1] - 1
        udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
        CreateNUnitsAtLoc(1, udg_D_CreepType[1], Player(11), udg_Point, GetRandomReal(0, 360.00))
        IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
        UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
        SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    else
        if Trig_Edemor_Periodic_Func001Func010C() then
            udg_ER_Creeps[2] = udg_ER_Creeps[2] - 1
            udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
            CreateNUnitsAtLoc(1, udg_D_CreepType[2], Player(11), udg_Point, GetRandomReal(0, 360.00))
            IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
            UnitAddAbilityBJ(0x41303438, GetLastCreatedUnit())
            UnitAddAbilityBJ(0x41303434, GetLastCreatedUnit())
            UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
            SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            RemoveLocation(udg_Point)
        else
            if Trig_Edemor_Periodic_Func001Func010Func012C() then
                udg_ER_Creeps[3] = udg_ER_Creeps[3] - 1
                udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
                CreateNUnitsAtLoc(1, udg_D_CreepType[3], Player(11), udg_Point, GetRandomReal(0, 360.00))
                IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
                UnitAddAbilityBJ(0x41303436, GetLastCreatedUnit())
                UnitAddAbilityBJ(0x41303437, GetLastCreatedUnit())
                UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
                SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
                AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                RemoveLocation(udg_Point)
            else
                if Trig_Edemor_Periodic_Func001Func010Func012Func012C() then
                    udg_ER_Creeps[4] = udg_ER_Creeps[4] - 1
                    udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(4, 5)], Player(11), udg_Point, GetRandomReal(0, 360.00))
                    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
                    UnitAddAbilityBJ(0x41303455, GetLastCreatedUnit())
                    UnitAddAbilityBJ(0x41303451, GetLastCreatedUnit())
                    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
                    SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
                    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    RemoveLocation(udg_Point)
                else
                    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Edemor_Periodic
    gg_trg_Edemor_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Periodic, 0.20)
    TriggerAddAction(gg_trg_Edemor_Periodic, function Trig_Edemor_Periodic_Actions)
endfunction
function Trig_Edemor_Transparent_Func003C returns boolean
    if not (udg_Transparent >= 100.00) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Transparent_Actions
    udg_Transparent = udg_Transparent + 2.00
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, udg_Transparent)
    if Trig_Edemor_Transparent_Func003C() then
        ShowUnitHide(gg_unit_h00V_0063)
        udg_Transparent = 0.00
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Edemor_Transparent
    gg_trg_Edemor_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Transparent, 0.10)
    TriggerAddAction(gg_trg_Edemor_Transparent, function Trig_Edemor_Transparent_Actions)
endfunction
function Trig_Edemor_Check_Func003C returns boolean
    if not (udg_ER_Count == 0) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Check_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Arena_Pick, Player(11))
    udg_ER_Count = CountUnitsInGroup(udg_UnitGroup)
    if Trig_Edemor_Check_Func003C() then
        udg_QG_Count[3] = udg_QG_Count[3] + 1
        ConditionalTriggerExecute(gg_trg_QG_Change_Text)
        udg_ER_RewardReal = I2R(udg_ER_Reward)
        udg_ER_RewardReal = udg_ER_RewardReal * udg_DifficultyRate
        udg_ER_RewardReal = udg_ER_RewardReal * udg_EX_Rate
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        udg_ER_Reward = R2I(udg_ER_RewardReal)
        AdjustPlayerStateBJ(udg_ER_Reward, Player(0), PLAYER_STATE_RESOURCE_GOLD)
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Получено: |cFFFFFF89" + (I2S(udg_ER_Reward) + " |rСвета."))
        udg_ER_Reward = 0
        EnableTrigger(gg_trg_Escape_Dialog_Dummy)
        EnableTrigger(gg_trg_Escape_Dialog)
        DisableTrigger(GetTriggeringTrigger())
    endif
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Edemor_Check
    gg_trg_Edemor_Check = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Check)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Check, 1.00)
    TriggerAddAction(gg_trg_Edemor_Check, function Trig_Edemor_Check_Actions)
endfunction
function Trig_Edemor_Exit_Func004C returns boolean
    if not udg_AS_Effect2 then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Exit_Func005C returns boolean
    if not udg_AS_Effect11 then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Exit_Func006Func013002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Edemor_Exit_Func006C returns boolean
    if not udg_Dead then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Exit_Func020002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Edemor_Exit_Func048002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Edemor_Exit_Actions
    DisableTrigger(gg_trg_Keeper_Look)
    RemoveUnit(udg_AS_Effect10Unit)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 2
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_AntiCheatUnit[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_Edemor_Exit_Func004C() then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
    endif
    if Trig_Edemor_Exit_Func005C() then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
    if Trig_Edemor_Exit_Func006C() then
        udg_Dead = false
        udg_Point = GetRectCenter(gg_rct_Edemium_Leave)
        SetUnitPositionLoc(udg_Arct, udg_Point)
        ReviveHeroLoc(udg_Arct, udg_Point, false)
        RemoveLocation(udg_Point)
        udg_Camera = gg_cam_Camera_Portal_Room
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        DisableTrigger(gg_trg_Camera_Tree)
        EnableTrigger(gg_trg_Camera_Fix)
        CameraSetupApplyForPlayer(true, udg_Camera, Player(0), 0)
        SelectUnitSingle(udg_Arct)
        udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Arena_Pick, Player(11))
        ForGroupBJ(udg_UnitGroup, function Trig_Edemor_Exit_Func006Func013002)
        DestroyGroup(udg_UnitGroup)
        CreateItemLoc(0x4930304C, udg_Point)
        UnitAddItemSwapped(GetLastCreatedItem(), udg_Arct)
    endif
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, udg_Arct)
    DisableTrigger(gg_trg_Edemium_Hero_Dies)
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    DisableTrigger(gg_trg_Combo_Ability_Use)
    LeaderboardDisplayBJ(false, udg_CO_ComboBoard)
    EnumItemsInRectBJ(gg_rct_Arena_Pick, function Trig_Edemor_Exit_Func020002)
    DisableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Armor_Use)
    DisableTrigger(gg_trg_Talisman_Use)
    EnableTrigger(gg_trg_Artefactorium_Creep_Kill)
    EnableTrigger(gg_trg_Artefactorium_Damage)
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    udg_Camera = gg_cam_Camera_Portal_Room
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Effect_6_Periodic)
    DestroyEffectBJ(udg_CO_Effect6Sweep[1])
    DestroyEffectBJ(udg_CO_Effect6Sweep[2])
    udg_CO_Effect6Power = 0
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    udg_Point = GetUnitLoc(gg_unit_h00V_0063)
    SetTerrainTypeBJ(udg_Point, 0x56737470, -1, 10, 1)
    RemoveLocation(udg_Point)
    EnablePreSelect(false, false)
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    udg_ARTInteger[4] = 0
    udg_EM_EncounterChance = 0
    DisableTrigger(gg_trg_Follower_Movement)
    ForGroupBJ(udg_FollowersGroup, function Trig_Edemor_Exit_Func048002)
    GroupClear(udg_FollowersGroup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_ER_Creeps[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_Effect10 = false
    udg_ER_Reward = 0
endfunction
function InitTrig_Edemor_Exit
    gg_trg_Edemor_Exit = CreateTrigger()
    TriggerAddAction(gg_trg_Edemor_Exit, function Trig_Edemor_Exit_Actions)
endfunction
function Trig_Coliseum_Start_Actions
    udg_CS_Reward = 5
    udg_CS_RewardReal = 5.00
    udg_CS_TargetPower = 0
    udg_CS_Round = 1
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[GetForLoopIndexA()] = udg_AS_AbilityEXP[GetForLoopIndexA()]
        udg_AS_AbilityLVL_Base[GetForLoopIndexA()] = udg_AS_AbilityLVL[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_EX_Level_Base = GetHeroLevel(udg_Arct)
    udg_EX_Exp_Base = GetHeroXP(udg_Arct)
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    EnablePreSelect(true, true)
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    EnableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    UnitRemoveAbilityBJ(0x41303644, gg_unit_n006_0028)
    UnitAddAbilityBJ(0x41303643, gg_unit_n006_0028)
    ShowUnitHide(gg_unit_n006_0028)
    StartTimerBJ(udg_CS_Timer, false, 3.00)
    CameraSetSmoothingFactorBJ(1.00)
    udg_CS_KeeperBool = false
    udg_CameraDistance = 1400
    udg_CameraAngle = 300
    udg_CameraTurn = 130.00
endfunction
function InitTrig_Coliseum_Start
    gg_trg_Coliseum_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Coliseum_Start, function Trig_Coliseum_Start_Actions)
endfunction
function Trig_Keeper_Appear_Func001C returns boolean
    if not (not udg_CS_KeeperBool) then
        return false
    endif
    return true
endfunction
function Trig_Keeper_Appear_Actions
    if Trig_Keeper_Appear_Func001C() then
        udg_CS_KeeperBool = true
        SetUnitVertexColorBJ(gg_unit_n006_0028, 100, 100, 100, 100.00)
        udg_Transparent = 100.00
        EnableTrigger(gg_trg_Keeper_Transparent)
        EnableTrigger(gg_trg_Keeper_Look)
        ShowUnitShow(gg_unit_n006_0028)
        SetUnitAnimation(gg_unit_n006_0028, "Birth")
        SetUnitFacingToFaceUnitTimed(gg_unit_n006_0028, udg_Arct, 1.00)
        TriggerSleepAction(2.00)
        ResetUnitAnimation(gg_unit_n006_0028)
    else
        ShowUnitHide(gg_unit_n006_0028)
    endif
endfunction
function InitTrig_Keeper_Appear
    gg_trg_Keeper_Appear = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Keeper_Appear, udg_CS_Timer)
    TriggerAddAction(gg_trg_Keeper_Appear, function Trig_Keeper_Appear_Actions)
endfunction
function Trig_Keeper_Transparent_Func003C returns boolean
    if not (udg_Transparent <= 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Keeper_Transparent_Actions
    udg_Transparent = udg_Transparent - 3.00
    SetUnitVertexColorBJ(gg_unit_n006_0028, 100, 100, 100, udg_Transparent)
    if Trig_Keeper_Transparent_Func003C() then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Keeper_Transparent
    gg_trg_Keeper_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Keeper_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Keeper_Transparent, 0.10)
    TriggerAddAction(gg_trg_Keeper_Transparent, function Trig_Keeper_Transparent_Actions)
endfunction
function Trig_Keeper_Look_Actions
    SetUnitFacingToFaceUnitTimed(gg_unit_n006_0028, udg_Arct, 1.00)
endfunction
function InitTrig_Keeper_Look
    gg_trg_Keeper_Look = CreateTrigger()
    DisableTrigger(gg_trg_Keeper_Look)
    TriggerRegisterTimerEventPeriodic(gg_trg_Keeper_Look, 0.50)
    TriggerAddAction(gg_trg_Keeper_Look, function Trig_Keeper_Look_Actions)
endfunction
function Trig_Coliseum_Spawn_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303643) then
        return false
    endif
    return true
endfunction
function Trig_Coliseum_Spawn_Actions
    UnitRemoveAbilityBJ(0x41303644, GetTriggerUnit())
    UnitRemoveAbilityBJ(GetSpellAbilityId(), GetTriggerUnit())
    ClearTextMessagesBJ(GetPlayersAll())
    udg_Point = GetRandomLocInRect(gg_rct_Coliseum_Spawn)
    CreateNUnitsAtLoc(1, udg_CS_TargetUnitType[GetRandomInt(1, 5)], Player(11), udg_Point, bj_UNIT_FACING)
    udg_RandomNumber = udg_CS_Round * 10
    udg_RandomNumber = udg_RandomNumber + 100
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    SetUnitScalePercent(GetLastCreatedUnit(), I2R(udg_RandomNumber), I2R(udg_RandomNumber), I2R(udg_RandomNumber))
    SetHeroLevelBJ(GetLastCreatedUnit(), udg_CS_Round, false)
    ModifyHeroStat(bj_HEROSTAT_STR, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_AGI, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_INT, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", gg_unit_H000_0004)
    udg_CS_TargetUnit = GetLastCreatedUnit()
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    SetUnitAnimation(gg_unit_n006_0028, "Death")
    TriggerSleepAction(2.40)
    ShowUnitHide(gg_unit_n006_0028)
endfunction
function InitTrig_Coliseum_Spawn
    gg_trg_Coliseum_Spawn = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Coliseum_Spawn, gg_unit_n006_0028, EVENT_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Coliseum_Spawn, Condition(function Trig_Coliseum_Spawn_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Spawn, function Trig_Coliseum_Spawn_Actions)
endfunction
function Trig_Coliseum_Target_Kill_Conditions returns boolean
    if not (GetTriggerUnit() == udg_CS_TargetUnit) then
        return false
    endif
    return true
endfunction
function Trig_Coliseum_Target_Kill_Actions
    udg_CS_Bool = false
    udg_CS_Reward = udg_CS_Reward * 2
    udg_CS_RewardReal = udg_CS_RewardReal * 2.00
    udg_CS_TargetPower = udg_CS_TargetPower + 15
    udg_CS_Round = udg_CS_Round + 1
    udg_QG_Count[1] = udg_QG_Count[1] + 1
    DisplayTimedTextToForce(GetPlayersAll(), 30.00, "Текущая награда: |cFFFFFF89" + (I2S(udg_CS_Reward) + " |rСвета."))
    StartTimerBJ(udg_CS_Timer, false, 1.50)
    UnitAddAbilityBJ(0x41303644, gg_unit_n006_0028)
    UnitAddAbilityBJ(0x41303643, gg_unit_n006_0028)
    udg_CS_KeeperBool = false
    SetUnitLifePercentBJ(udg_Arct, 100)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction
function InitTrig_Coliseum_Target_Kill
    gg_trg_Coliseum_Target_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Coliseum_Target_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Coliseum_Target_Kill, Condition(function Trig_Coliseum_Target_Kill_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Target_Kill, function Trig_Coliseum_Target_Kill_Actions)
endfunction
function Trig_Coliseum_Exit_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303644) then
        return false
    endif
    return true
endfunction
function Trig_Coliseum_Exit_Func013002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Coliseum_Exit_Actions
    EnableTrigger(gg_trg_Escape_Dialog_Dummy)
    EnableTrigger(gg_trg_Escape_Dialog)
    udg_CS_Bool = false
    ClearTextMessagesBJ(GetPlayersAll())
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    udg_CS_RewardReal = udg_CS_RewardReal * udg_EX_Rate
    AdjustPlayerStateBJ(R2I(udg_CS_RewardReal), Player(0), PLAYER_STATE_RESOURCE_GOLD)
    udg_CS_Reward = R2I(udg_CS_RewardReal)
    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Получено: |cFFFFFF89" + (I2S(udg_CS_Reward) + " |rСвета."))
    UnitRemoveAbilityBJ(0x41303643, GetTriggerUnit())
    UnitRemoveAbilityBJ(GetSpellAbilityId(), GetTriggerUnit())
    EnumItemsInRectBJ(gg_rct_Coliseum, function Trig_Coliseum_Exit_Func013002)
endfunction
function InitTrig_Coliseum_Exit
    gg_trg_Coliseum_Exit = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Coliseum_Exit, gg_unit_n006_0028, EVENT_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Coliseum_Exit, Condition(function Trig_Coliseum_Exit_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Exit, function Trig_Coliseum_Exit_Actions)
endfunction
function Trig_Gen_Start_Func006Func002Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 10.00) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 15.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func006Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 5.00) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 10.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 0.00) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 5.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func011Func001C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303131) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func011A
    if Trig_Gen_Start_Func011Func001C() then
        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
        CreateNUnitsAtLocFacingLocBJ(1, 0x6830304C, Player(0), udg_D_Point1, GetUnitLoc(GetTriggerUnit()))
        RemoveLocation(udg_D_Point1)
    endif
endfunction
function Trig_Gen_Start_Func023C returns boolean
    if not udg_Tutorial[5] then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func024C returns boolean
    if not (udg_D_CreepsTotal > 75) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Func025C returns boolean
    if not (udg_D_Rooms > 64) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Start_Actions
    DisableTrigger(gg_trg_Camera_Fix)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
    if Trig_Gen_Start_Func006C() then
        SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 0.00, 50.00, 25.00)
        udg_D_DungeonTier = 1
        udg_D_WallTierType[1] = 0x42303232
        udg_D_WallTierType[2] = 0x42303235
        udg_D_WallTierType[3] = 0x42303233
        udg_D_WallTierType[4] = 0x42303234
        udg_D_WallTierTypeRoom[1] = 0x42303236
        udg_D_WallTierTypeRoom[2] = 0x42303237
        udg_D_WallTierTypeRoom[3] = 0x42303238
        udg_D_WallTierTypeRoom[4] = 0x42303239
        udg_D_WallTierTypeDoor[1] = 0x4230314D
        udg_D_WallTierTypeDoor[2] = 0x4230314F
        udg_D_WallTierTypeDoor[3] = 0x4230314E
        udg_D_WallTierTypeDoor[4] = 0x42303150
        udg_D_TextureType = 0x51647272
        udg_D_RoomDecorType[2] = 0x42303153
        udg_D_RoomDecorScale[2] = 1.00
        udg_D_RoomDecorType[3] = 0x42303154
        udg_D_RoomDecorScale[3] = 1.30
        udg_D_RoomDecorType[4] = 0x42303155
        udg_D_RoomDecorScale[4] = 1.80
        udg_D_RoomDecorType[7] = 0x42303157
        udg_D_RoomDecorScale[7] = 1.30
    else
        if Trig_Gen_Start_Func006Func002C() then
            SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 75.00, 50.00, 25.00)
            udg_D_DungeonTier = 2
            udg_D_WallTierType[1] = 0x42303243
            udg_D_WallTierType[2] = 0x42303244
            udg_D_WallTierType[3] = 0x42303241
            udg_D_WallTierType[4] = 0x42303242
            udg_D_WallTierTypeRoom[1] = 0x42303245
            udg_D_WallTierTypeRoom[2] = 0x42303246
            udg_D_WallTierTypeRoom[3] = 0x42303247
            udg_D_WallTierTypeRoom[4] = 0x42303248
            udg_D_WallTierTypeDoor[1] = 0x42303249
            udg_D_WallTierTypeDoor[2] = 0x4230324A
            udg_D_WallTierTypeDoor[3] = 0x4230324B
            udg_D_WallTierTypeDoor[4] = 0x4230324C
            udg_D_TextureType = 0x416C7664
            udg_D_RoomDecorType[2] = 0x42303332
            udg_D_RoomDecorScale[2] = 0.70
            udg_D_RoomDecorType[3] = 0x42303333
            udg_D_RoomDecorScale[3] = 1.30
            udg_D_RoomDecorType[4] = 0x42303335
            udg_D_RoomDecorScale[4] = 1.80
            udg_D_RoomDecorType[7] = 0x42303334
            udg_D_RoomDecorScale[7] = 1.40
        else
            if Trig_Gen_Start_Func006Func002Func002C() then
                SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 50.00, 0.00, 0.00)
                udg_D_DungeonTier = 3
                udg_D_WallTierType[1] = 0x42303255
                udg_D_WallTierType[2] = 0x42303256
                udg_D_WallTierType[3] = 0x42303251
                udg_D_WallTierType[4] = 0x42303252
                udg_D_WallTierTypeRoom[1] = 0x42303253
                udg_D_WallTierTypeRoom[2] = 0x42303254
                udg_D_WallTierTypeRoom[3] = 0x42303257
                udg_D_WallTierTypeRoom[4] = 0x42303258
                udg_D_WallTierTypeDoor[1] = 0x4230324D
                udg_D_WallTierTypeDoor[2] = 0x4230324E
                udg_D_WallTierTypeDoor[3] = 0x4230324F
                udg_D_WallTierTypeDoor[4] = 0x42303250
                udg_D_TextureType = 0x4762726B
                udg_D_RoomDecorType[2] = 0x42303336
                udg_D_RoomDecorScale[2] = 0.50
                udg_D_RoomDecorType[3] = 0x42303333
                udg_D_RoomDecorScale[3] = 1.30
                udg_D_RoomDecorType[4] = 0x42303338
                udg_D_RoomDecorScale[4] = 2.00
                udg_D_RoomDecorType[7] = 0x42303337
                udg_D_RoomDecorScale[7] = 2.00
            endif
        endif
    endif
    SuspendHeroXPBJ(false, udg_Arct)
    SetTerrainTypeBJ(udg_D_Point1, 0x4F616279, -1, 66, 1)
    RemoveLocation(udg_D_Point1)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Start_Func011A)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
    CreateNUnitsAtLoc(1, 0x6830304C, Player(0), udg_D_Point1, bj_UNIT_FACING)
    ClearTextMessagesBJ(GetPlayersAll())
    udg_D_Cell = GetLastCreatedUnit()
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
    SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
    RemoveLocation(udg_D_Point1)
    udg_D_Torches = 0
    udg_D_Chests = 0
    if Trig_Gen_Start_Func023C() then
        udg_D_CreepsTotal = 42
        udg_D_Rooms = 42
        udg_D_ChestsMax = 4
    else
        udg_D_Rooms = 20 + R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target)) * 2
        udg_D_CreepsTotal = 20 + R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target)) * 2
        udg_D_ChestsMax = GetRandomInt(2, 4)
    endif
    if Trig_Gen_Start_Func024C() then
        udg_D_CreepsTotal = 75
    endif
    if Trig_Gen_Start_Func025C() then
        udg_D_Rooms = 64
    endif
    udg_D_Portals = 0
    udg_D_PortalLogic[2] = false
    ConditionalTriggerExecute(gg_trg_Gen_Cells)
endfunction
function InitTrig_Gen_Start
    gg_trg_Gen_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Start, function Trig_Gen_Start_Actions)
endfunction
function Trig_Gen_Cells_Func001Func006Func003Func002C returns boolean
    if not (not udg_D_PortalLogic[2]) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Func001Func006Func003A
    udg_D_Cell = GetEnumUnit()
    if Trig_Gen_Cells_Func001Func006Func003Func002C() then
        udg_D_Point1 = GetUnitLoc(udg_D_CellPrevious)
        CreateDestructableLoc(0x42303134, udg_D_Point1, GetRandomDirectionDeg(), 1, 0)
        RemoveLocation(udg_D_Point1)
        udg_D_PortalLogic[2] = true
        udg_D_Portals = udg_D_Portals + 1
    endif
    udg_D_PortalLogic[1] = true
    DestroyGroup(udg_D_Pick)
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    udg_D_Pick = GetUnitsInRangeOfLocAll(800.00, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
    GroupRemoveUnitSimple(udg_D_Cell, udg_D_Pick)
endfunction
function Trig_Gen_Cells_Func001Func006C returns boolean
    if not (CountUnitsInGroup(udg_D_Pick) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Func001Func007Func008C returns boolean
    if not udg_D_PortalLogic[1] then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Func001Func007A
    udg_D_Cell = GetEnumUnit()
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    CreateNUnitsAtLoc(1, 0x6830304D, Player(0), udg_D_Point1, bj_UNIT_FACING)
    udg_D_CellPrevious = GetLastCreatedUnit()
    udg_D_CellNumber[GetForLoopIndexA()] = GetLastCreatedUnit()
    SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
    SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
    if Trig_Gen_Cells_Func001Func007Func008C() then
        udg_D_PortalLogic[1] = false
        CreateDestructableLoc(0x42303134, udg_D_Point1, GetRandomDirectionDeg(), 1, 0)
        udg_D_Portals = udg_D_Portals + 1
        RemoveLocation(udg_D_Point1)
    endif
endfunction
function Trig_Gen_Cells_Func001Func008Func002Func001C returns boolean
    if not (not udg_EM_BossCreate[1]) then
        return false
    endif
    if not (not udg_EM_BossCreate[2]) then
        return false
    endif
    if not (not udg_EM_BossCreate[3]) then
        return false
    endif
    if not (not udg_EM_BossCreate[4]) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Func001Func008Func002C returns boolean
    if not Trig_Gen_Cells_Func001Func008Func002Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Func001Func008C returns boolean
    if not (GetForLoopIndexA() == udg_D_Rooms) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Cells_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_D_Rooms
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_D_Pick = GetUnitsInRangeOfLocAll(800.00, GetUnitLoc(udg_D_Cell))
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x6830304D)
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        GroupRemoveUnitSimple(udg_D_Cell, udg_D_Pick)
        RemoveUnit(udg_D_Cell)
        if Trig_Gen_Cells_Func001Func006C() then
            DestroyGroup(udg_D_Pick)
            udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
            ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Cells_Func001Func006Func003A)
        endif
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Cells_Func001Func007A)
        if Trig_Gen_Cells_Func001Func008C() then
            udg_D_Point1 = GetUnitLoc(udg_D_Cell)
            if Trig_Gen_Cells_Func001Func008Func002C() then
                SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
            endif
            RemoveLocation(udg_D_Point1)
            RemoveUnit(udg_D_Cell)
            udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
            CreateNUnitsAtLoc(1, 0x6830304D, Player(0), udg_D_Point1, bj_UNIT_FACING)
            udg_D_CellLast = GetLastCreatedUnit()
            RemoveLocation(udg_D_Point1)
            udg_D_CellNumber[0] = GetLastCreatedUnit()
            udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[0])
            DestroyGroup(udg_D_Pick)
            StartTimerBJ(udg_D_Timer3, false, 0.10)
        endif
        DestroyGroup(udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction
function InitTrig_Gen_Cells
    gg_trg_Gen_Cells = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Cells, function Trig_Gen_Cells_Actions)
endfunction
function Trig_Gen_Rooms_Timer_Actions
    ConditionalTriggerExecute(gg_trg_Gen_Rooms)
endfunction
function InitTrig_Gen_Rooms_Timer
    gg_trg_Gen_Rooms_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Gen_Rooms_Timer, udg_D_Timer3)
    TriggerAddAction(gg_trg_Gen_Rooms_Timer, function Trig_Gen_Rooms_Timer_Actions)
endfunction
function Trig_Gen_Rooms_Func002Func001Func005C returns boolean
    if not (CountUnitsInGroup(udg_D_Pick2) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Func002Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Func002A
    if Trig_Gen_Rooms_Func002Func001C() then
        udg_D_Pick2 = GetUnitsInRangeOfLocAll(800.00, GetUnitLoc(GetEnumUnit()))
        udg_D_Pick3 = GetUnitsOfTypeIdAll(0x6830304D)
        GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
        DestroyGroup(udg_D_Pick3)
        if Trig_Gen_Rooms_Func002Func001Func005C() then
            udg_D_Point1 = GetUnitLoc(GetEnumUnit())
            RemoveUnit(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303054, Player(0), udg_D_Point1, bj_UNIT_FACING)
            SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
            SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
            RemoveLocation(udg_D_Point1)
        endif
        DestroyGroup(udg_D_Pick2)
    endif
endfunction
function Trig_Gen_Rooms_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Func002A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Rooms_Walls)
endfunction
function InitTrig_Gen_Rooms
    gg_trg_Gen_Rooms = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms, function Trig_Gen_Rooms_Actions)
endfunction
function Trig_Gen_Rooms_Walls_Func002Func004A
    udg_RandomNumber = udg_RandomNumber + 1
endfunction
function Trig_Gen_Rooms_Walls_Func002Func005C returns boolean
    if not (udg_RandomNumber == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func002Func009A
    udg_RandomNumber = udg_RandomNumber + 1
endfunction
function Trig_Gen_Rooms_Walls_Func002Func010C returns boolean
    if not (udg_RandomNumber == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func002Func014A
    udg_RandomNumber = udg_RandomNumber + 1
endfunction
function Trig_Gen_Rooms_Walls_Func002Func015C returns boolean
    if not (udg_RandomNumber == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func002Func019A
    udg_RandomNumber = udg_RandomNumber + 1
endfunction
function Trig_Gen_Rooms_Walls_Func002Func020C returns boolean
    if not (udg_RandomNumber == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func002A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
    udg_RandomNumber = 0
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func004A)
    if Trig_Gen_Rooms_Walls_Func002Func005C() then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[3], udg_D_PointOffset, 0.00, 1.40, 0)
        SetDestructableOccluderHeight(GetLastCreatedDestructable(), 1.00)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func009A)
    if Trig_Gen_Rooms_Walls_Func002Func010C() then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[1], udg_D_PointOffset, 0.00, 1.40, 0)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func014A)
    if Trig_Gen_Rooms_Walls_Func002Func015C() then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[4], udg_D_PointOffset, 0.00, 1.40, 0)
        SetDestructableOccluderHeight(GetLastCreatedDestructable(), 1.00)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func019A)
    if Trig_Gen_Rooms_Walls_Func002Func020C() then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[2], udg_D_PointOffset, 0.00, 1.40, 0)
    endif
    RemoveLocation(udg_D_PointOffset)
    RemoveLocation(udg_D_Point2)
endfunction
function Trig_Gen_Rooms_Walls_Func004Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314A then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303151 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303149 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303152 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303236 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303237 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303238 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303239 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Rooms_Walls_Func004Func001C returns boolean
    if not Trig_Gen_Rooms_Walls_Func004Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func004A
    if Trig_Gen_Rooms_Walls_Func004Func001C() then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_Gen_Rooms_Walls_Func005Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314A then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303151 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303149 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303152 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303236 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303237 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303238 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303239 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Rooms_Walls_Func005Func001C returns boolean
    if not Trig_Gen_Rooms_Walls_Func005Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Walls_Func005A
    if Trig_Gen_Rooms_Walls_Func005Func001C() then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_Gen_Rooms_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Walls_Func002A)
    DestroyGroup(udg_D_Pick)
    EnumDestructablesInRectAll(gg_rct_Cell3_Delete_1, function Trig_Gen_Rooms_Walls_Func004A)
    EnumDestructablesInRectAll(gg_rct_Cell3_Delete_2, function Trig_Gen_Rooms_Walls_Func005A)
    ConditionalTriggerExecute(gg_trg_Gen_Rooms_Doors)
endfunction
function InitTrig_Gen_Rooms_Walls
    gg_trg_Gen_Rooms_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms_Walls, function Trig_Gen_Rooms_Walls_Actions)
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func002Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func002Func003C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func002C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 180.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func003Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func003Func003C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func003C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 90.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func004Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func004Func003C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func004C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func005Func002A
    RemoveDestructable(GetEnumDestructable())
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func005Func003C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009Func005C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == -90.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Rooms_Doors_Func002Func009A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    if Trig_Gen_Rooms_Doors_Func002Func009Func002C() then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Doors_Func002Func009Func002Func002A)
        if Trig_Gen_Rooms_Doors_Func002Func009Func002Func003C() then
            CreateDestructableLoc(0x42303159, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314C, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, 150.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[3], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, -200.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[4], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if Trig_Gen_Rooms_Doors_Func002Func009Func003C() then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Doors_Func002Func009Func003Func002A)
        if Trig_Gen_Rooms_Doors_Func002Func009Func003Func003C() then
            CreateDestructableLoc(0x4230315A, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314B, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 200.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[2], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, -150.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[1], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if Trig_Gen_Rooms_Doors_Func002Func009Func004C() then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Doors_Func002Func009Func004Func002A)
        if Trig_Gen_Rooms_Doors_Func002Func009Func004Func003C() then
            CreateDestructableLoc(0x42303159, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314C, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, 150.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[3], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, -200.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[4], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if Trig_Gen_Rooms_Doors_Func002Func009Func005C() then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Doors_Func002Func009Func005Func002A)
        if Trig_Gen_Rooms_Doors_Func002Func009Func005Func003C() then
            CreateDestructableLoc(0x4230315A, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314B, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 200.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[2], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, -150.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[1], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    RemoveLocation(udg_D_Point2)
endfunction
function Trig_Gen_Rooms_Doors_Func002A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Pick2 = GetUnitsInRangeOfLocAll(800.00, GetUnitLoc(GetEnumUnit()))
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x6830304C)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x68303054)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick2), function Trig_Gen_Rooms_Doors_Func002Func009A)
    RemoveLocation(udg_D_Point1)
    DestroyGroup(udg_D_Pick2)
endfunction
function Trig_Gen_Rooms_Doors_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Doors_Func002A)
    DestroyGroup(udg_D_Pick)
    StartTimerBJ(udg_D_Timer, false, 0.10)
endfunction
function InitTrig_Gen_Rooms_Doors
    gg_trg_Gen_Rooms_Doors = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms_Doors, function Trig_Gen_Rooms_Doors_Actions)
endfunction
function Trig_Gen_Walls_Func005Func009Func001Func002C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 180.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Func005Func009Func001Func003C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 90.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Func005Func009Func001Func004C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Func005Func009Func001Func005C returns boolean
    if not (AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == -90.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Func005Func009Func001C returns boolean
    if not (CountUnitsInGroup(udg_D_Pick) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Func005Func009A
    if not Trig_Gen_Walls_Func005Func009Func001C() then
        udg_D_Point2 = GetUnitLoc(GetEnumUnit())
        if Trig_Gen_Walls_Func005Func009Func001Func002C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
            CreateDestructableLoc(udg_D_WallTierType[2], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if Trig_Gen_Walls_Func005Func009Func001Func003C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
            CreateDestructableLoc(udg_D_WallTierType[4], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if Trig_Gen_Walls_Func005Func009Func001Func004C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
            CreateDestructableLoc(udg_D_WallTierType[1], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if Trig_Gen_Walls_Func005Func009Func001Func005C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
            CreateDestructableLoc(udg_D_WallTierType[3], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        RemoveLocation(udg_D_Point2)
    endif
endfunction
function Trig_Gen_Walls_Func005Func011Func002A
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Walls_Func005Func011C returns boolean
    if not (GetForLoopIndexB() == udg_D_Rooms) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    udg_D_Walls = CountUnitsInGroup(udg_D_Pick)
    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Ячеек: " + I2S(udg_D_Walls))
    DestroyGroup(udg_D_Pick)
    bj_forLoopBIndex = 0
    bj_forLoopBIndexEnd = udg_D_Rooms
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_D_Pick = GetUnitsInRangeOfLocAll(800.00, GetUnitLoc(udg_D_CellNumber[GetForLoopIndexB()]))
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x6830304D)
        udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[GetForLoopIndexB()])
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x68303054)
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        ForGroupBJ(udg_D_Pick, function Trig_Gen_Walls_Func005Func009A)
        RemoveUnit(GetEnumUnit())
        if Trig_Gen_Walls_Func005Func011C() then
            udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
            ForGroupBJ(udg_D_Pick, function Trig_Gen_Walls_Func005Func011Func002A)
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Количество порталов: " + I2S(udg_D_Portals))
            DestroyGroup(udg_D_Pick)
            ConditionalTriggerExecute(gg_trg_Gen_Hall_Walls)
        endif
        RemoveLocation(udg_D_Point1)
        DestroyGroup(udg_D_Pick)
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
endfunction
function InitTrig_Gen_Walls
    gg_trg_Gen_Walls = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Gen_Walls, udg_D_Timer)
    TriggerAddAction(gg_trg_Gen_Walls, function Trig_Gen_Walls_Actions)
endfunction
function Trig_Gen_Hall_Walls_Func002Func006Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Hall_Walls_Func002Func006Func003C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Hall_Walls_Func002Func006C returns boolean
    if not (CountUnitsInGroup(udg_D_Pick2) == 9) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Hall_Walls_Func002A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Pick2 = GetUnitsInRangeOfLocAll(1200.00, udg_D_Point1)
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x68303054)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    if Trig_Gen_Hall_Walls_Func002Func006C() then
        udg_RandomNumber = GetRandomInt(1, 2)
        if Trig_Gen_Hall_Walls_Func002Func006Func002C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, 400.00, 0)
            CreateDestructableLoc(udg_D_WallTierType[2], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if Trig_Gen_Hall_Walls_Func002Func006Func003C() then
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, 0.00, -400.00)
            CreateDestructableLoc(udg_D_WallTierType[4], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
    endif
    DestroyGroup(udg_D_Pick2)
    RemoveLocation(udg_D_Point1)
endfunction
function Trig_Gen_Hall_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Hall_Walls_Func002A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Tiles)
endfunction
function InitTrig_Gen_Hall_Walls
    gg_trg_Gen_Hall_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Hall_Walls, function Trig_Gen_Hall_Walls_Actions)
endfunction
function Trig_Gen_Tiles_Func003Func002Func001Func004C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func002Func001C returns boolean
    if not (GetTerrainTypeBJ(udg_D_Point1) != 0x4F616279) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func002C returns boolean
    if not (GetRandomInt(0, 100) >= 95) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func004C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func005Func002C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func005C returns boolean
    if not (udg_D_DungeonTier == 1) then
        return false
    endif
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func007C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func008Func001C returns boolean
    if udg_D_DungeonTier == 2 then
        return true
    endif
    if udg_D_DungeonTier == 3 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Tiles_Func003Func008Func003C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003Func008C returns boolean
    if not Trig_Gen_Tiles_Func003Func008Func001C() then
        return false
    endif
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func003A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    if Trig_Gen_Tiles_Func003Func002C() then
        if Trig_Gen_Tiles_Func003Func002Func001C() then
            udg_RandomNumber = GetRandomInt(1, 2)
            CreateNUnitsAtLoc(1, 0x68303057, Player(1), udg_D_Point1, bj_UNIT_FACING)
            SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 100.00)
            if Trig_Gen_Tiles_Func003Func002Func001Func004C() then
                UnitAddAbilityBJ(0x41303051, GetLastCreatedUnit())
            else
                UnitAddAbilityBJ(0x41303052, GetLastCreatedUnit())
            endif
            GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
        endif
    endif
    if Trig_Gen_Tiles_Func003Func004C() then
        udg_RandomNumber = GetRandomInt(1, 2)
    else
        udg_RandomNumber = GetRandomInt(1, 3)
    endif
    if Trig_Gen_Tiles_Func003Func005C() then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        if Trig_Gen_Tiles_Func003Func005Func002C() then
            udg_RandomNumber = GetRandomInt(3, 4)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, udg_RandomNumber, 0)
        RemoveLocation(udg_Point)
    endif
    if Trig_Gen_Tiles_Func003Func007C() then
        udg_RandomNumber = GetRandomInt(1, 2)
    else
        udg_RandomNumber = GetRandomInt(1, 3)
    endif
    if Trig_Gen_Tiles_Func003Func008C() then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        if Trig_Gen_Tiles_Func003Func008Func003C() then
            udg_RandomNumber = GetRandomInt(3, 4)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        SetTerrainTypeBJ(udg_Point, 0x446C6176, -1, udg_RandomNumber, 0)
        RemoveLocation(udg_Point)
    endif
    RemoveLocation(udg_D_Point1)
endfunction
function Trig_Gen_Tiles_Func006Func003C returns boolean
    if not (GetRandomInt(0, 100) >= 50) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Tiles_Func006A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(1, 3)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_Gen_Tiles_Func006Func003C() then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, 2, 0)
        RemoveLocation(udg_Point)
    endif
    RemoveLocation(udg_D_Point1)
endfunction
function Trig_Gen_Tiles_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    GroupRemoveUnitSimple(udg_D_CellNumber[0], udg_D_Pick)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Tiles_Func003A)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Tiles_Func006A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Decor_Tiles)
endfunction
function InitTrig_Gen_Tiles
    gg_trg_Gen_Tiles = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Tiles, function Trig_Gen_Tiles_Actions)
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002Func004C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func002Func002A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_Point1 = OffsetLocation(udg_D_Point2, GetRandomReal(-300.00, 300.00), GetRandomReal(-300.00, 300.00))
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
    if Trig_Gen_Decor_Tiles_Func002Func002Func004C() then
        CreateDestructableLoc(0x42303056, udg_D_Point1, GetRandomReal(0, 360.00), 2.50, 0)
    else
        if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001C() then
            CreateDestructableLoc(0x42303057, udg_D_Point1, GetRandomReal(0, 360.00), 2.50, 0)
        else
            if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001C() then
                CreateDestructableLoc(0x42303058, udg_D_Point1, GetRandomReal(0, 360.00), 2.30, 0)
            else
                if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001C() then
                    CreateDestructableLoc(0x42303059, udg_D_Point1, GetRandomReal(0, 360.00), 2.20, 0)
                else
                    if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001C() then
                        CreateDestructableLoc(0x4230305A, udg_D_Point1, GetRandomReal(0, 360.00), 2.30, 0)
                    else
                        if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x4230304E, udg_D_Point1, GetRandomReal(0, 360.00), 1.00, 0)
                        else
                            if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001Func001C() then
                                CreateDestructableLoc(0x4230304F, udg_D_Point1, GetRandomReal(0, 360.00), 1.30, 0)
                            else
                                if Trig_Gen_Decor_Tiles_Func002Func002Func004Func001Func001Func001Func001Func001Func001Func001C() then
                                    CreateDestructableLoc(0x42303050, udg_D_Point1, GetRandomReal(0, 360.00), 1.30, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_D_Point1)
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303235 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303244 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x44546737 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303256 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303232 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303243 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303133 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303255 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303233 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303241 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303132 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303251 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303236 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303245 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314A then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303253 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303239 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303248 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303152 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303258 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func002Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303237 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303246 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303151 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303254 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func002C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func002Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func007C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303238 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303247 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303149 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303257 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func007C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func001C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002Func007C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303234 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303242 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x44546735 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303252 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001Func002C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func002Func007C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004Func001C returns boolean
    if not Trig_Gen_Decor_Tiles_Func004Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Tiles_Func004A
    if Trig_Gen_Decor_Tiles_Func004Func001C() then
        udg_D_WallType = 1
        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
        udg_D_PointOffset = OffsetLocation(udg_D_Point1, 60.00, udg_Offset[GetRandomInt(1, 5)])
        RemoveLocation(udg_D_Point1)
        ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
    else
        if Trig_Gen_Decor_Tiles_Func004Func001Func002C() then
            udg_D_WallType = 2
            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(1, 5)], -60.00)
            RemoveLocation(udg_D_Point1)
            ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
        else
            if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001C() then
                udg_D_WallType = 3
                udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                udg_D_PointOffset = OffsetLocation(udg_D_Point1, -60.00, udg_Offset[GetRandomInt(1, 5)])
                RemoveLocation(udg_D_Point1)
                ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
            else
                if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002C() then
                    udg_D_WallType = 4
                    udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                    udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(1, 5)], 60.00)
                    RemoveLocation(udg_D_Point1)
                    ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
                else
                    if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002C() then
                        udg_D_WallType = 5
                        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                        udg_D_PointOffset = OffsetLocation(udg_D_Point1, -60.00, udg_Offset[GetRandomInt(2, 4)])
                        RemoveLocation(udg_D_Point1)
                        ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                    else
                        if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001C() then
                            udg_D_WallType = 6
                            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                            udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(2, 4)], 60.00)
                            RemoveLocation(udg_D_Point1)
                            ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                        else
                            if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002C() then
                                udg_D_WallType = 7
                                udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                                udg_D_PointOffset = OffsetLocation(udg_D_Point1, 60.00, udg_Offset[GetRandomInt(2, 4)])
                                RemoveLocation(udg_D_Point1)
                                ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                            else
                                if Trig_Gen_Decor_Tiles_Func004Func001Func002Func001Func002Func002Func001Func002Func002C() then
                                    udg_D_WallType = 8
                                    udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                                    udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(2, 4)], -60.00)
                                    RemoveLocation(udg_D_Point1)
                                    ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function Trig_Gen_Decor_Tiles_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 30
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_RandomNumber = GetRandomInt(1, 8)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Decor_Tiles_Func002Func002A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Decor_Tiles_Func004A)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_List)
endfunction
function InitTrig_Gen_Decor_Tiles
    gg_trg_Gen_Decor_Tiles = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Decor_Tiles, function Trig_Gen_Decor_Tiles_Actions)
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func003C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001Func002C returns boolean
    if not (udg_D_Torches == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func002C returns boolean
    if not (udg_D_WallType == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func003C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002Func002C returns boolean
    if not (udg_D_Torches == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func003C returns boolean
    if not (udg_D_WallType == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func003C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001Func002C returns boolean
    if not (udg_D_Torches == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func004C returns boolean
    if not (udg_D_WallType == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func003C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001Func002C returns boolean
    if not (udg_D_Torches == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Func005C returns boolean
    if not (udg_D_WallType == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Walls_Actions
    udg_RandomNumber = GetRandomInt(1, 9)
    if Trig_Gen_Decor_Walls_Func002C() then
        if Trig_Gen_Decor_Walls_Func002Func001C() then
            if not Trig_Gen_Decor_Walls_Func002Func001Func002C() then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 0.00, 1.80, 0)
            endif
        else
            if Trig_Gen_Decor_Walls_Func002Func001Func001C() then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 90.00, 2.30, 0)
            else
                if Trig_Gen_Decor_Walls_Func002Func001Func001Func001C() then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 90.00, 2.70, 0)
                    if Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func003C() then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001C() then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 0.00, 2.40, 0)
                    else
                        if Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 90.00, 2.40, 0)
                        else
                            if Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 30.00, 0.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 0.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Walls_Func002Func001Func001Func001Func001Func001Func001Func001C() then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 90.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Walls_Func003C() then
        if Trig_Gen_Decor_Walls_Func003Func002C() then
            if not Trig_Gen_Decor_Walls_Func003Func002Func002C() then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 270.00, 1.80, 0)
            endif
        else
            if Trig_Gen_Decor_Walls_Func003Func002Func001C() then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 0.00, 2.30, 0)
            else
                if Trig_Gen_Decor_Walls_Func003Func002Func001Func001C() then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 0.00, 2.70, 0)
                    if Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func003C() then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001C() then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 270.00, 2.40, 0)
                    else
                        if Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 180.00, 2.40, 0)
                        else
                            if Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -30.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 270.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Walls_Func003Func002Func001Func001Func001Func001Func001Func001C() then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 0.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Walls_Func004C() then
        if Trig_Gen_Decor_Walls_Func004Func001C() then
            if not Trig_Gen_Decor_Walls_Func004Func001Func002C() then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 180.00, 1.80, 0)
            endif
        else
            if Trig_Gen_Decor_Walls_Func004Func001Func001C() then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 270.00, 2.30, 0)
            else
                if Trig_Gen_Decor_Walls_Func004Func001Func001Func001C() then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 270.00, 2.70, 0)
                    if Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func003C() then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001C() then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 180.00, 2.40, 0)
                    else
                        if Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 270.00, 2.40, 0)
                        else
                            if Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, -30.00, 0.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 180.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Walls_Func004Func001Func001Func001Func001Func001Func001Func001C() then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 270.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Walls_Func005C() then
        if Trig_Gen_Decor_Walls_Func005Func001C() then
            if not Trig_Gen_Decor_Walls_Func005Func001Func002C() then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 90.00, 1.80, 0)
            endif
        else
            if Trig_Gen_Decor_Walls_Func005Func001Func001C() then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 190.00, 2.30, 0)
            else
                if Trig_Gen_Decor_Walls_Func005Func001Func001Func001C() then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 180.00, 2.70, 0)
                    if Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func003C() then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001C() then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 90.00, 2.40, 0)
                    else
                        if Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001C() then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 0.00, 2.40, 0)
                        else
                            if Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 30.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 90.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Walls_Func005Func001Func001Func001Func001Func001Func001Func001C() then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 180.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_D_PointOffset)
endfunction
function InitTrig_Gen_Decor_Walls
    gg_trg_Gen_Decor_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Decor_Walls, function Trig_Gen_Decor_Walls_Actions)
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 5, udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001Func002C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func002Func001Func002C returns boolean
    if not (GetRandomInt(1, 100) >= 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) >= 97) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func002Func006C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001Func002C returns boolean
    if not (udg_D_Chests == udg_D_ChestsMax) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func002C returns boolean
    if not (udg_D_WallType == 5) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 5, udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001Func002C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func002Func001Func002C returns boolean
    if not (GetRandomInt(1, 100) >= 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) >= 97) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func002Func006C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001Func002C returns boolean
    if not (udg_D_Chests == udg_D_ChestsMax) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func003C returns boolean
    if not (udg_D_WallType == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 5, udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func002Func001Func002C returns boolean
    if not (GetRandomInt(1, 100) >= 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) >= 97) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func002Func006C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001Func002C returns boolean
    if not (udg_D_Chests == udg_D_ChestsMax) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func004C returns boolean
    if not (udg_D_WallType == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001C returns boolean
    if not GetBooleanOr(udg_RandomNumber == 5, udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001Func002C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func002Func001Func002C returns boolean
    if not (GetRandomInt(1, 100) >= 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) >= 97) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func002Func006C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001Func002C returns boolean
    if not (udg_D_Chests == udg_D_ChestsMax) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Func005C returns boolean
    if not (udg_D_WallType == 8) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Decor_Rooms_Actions
    udg_RandomNumber = GetRandomInt(1, 8)
    if Trig_Gen_Decor_Rooms_Func002C() then
        if Trig_Gen_Decor_Rooms_Func002Func001C() then
            if not Trig_Gen_Decor_Rooms_Func002Func001Func002C() then
                if Trig_Gen_Decor_Rooms_Func002Func001Func002Func001C() then
                    udg_D_ChestType = 0x6E303046
                else
                    if Trig_Gen_Decor_Rooms_Func002Func001Func002Func001Func002C() then
                        udg_D_ChestType = 0x6E303045
                    else
                        udg_D_ChestType = 0x6E303044
                    endif
                endif
                udg_D_Chests = udg_D_Chests + 1
                udg_D_PointChest = OffsetLocation(udg_D_PointOffset, -60.00, 0.00)
                CreateNUnitsAtLoc(1, udg_D_ChestType, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_PointChest, 180.00)
                RemoveLocation(udg_D_PointChest)
                if Trig_Gen_Decor_Rooms_Func002Func001Func002Func006C() then
                    SetUnitUserData(GetLastCreatedUnit(), 10)
                endif
            endif
        else
            if Trig_Gen_Decor_Rooms_Func002Func001Func001C() then
                udg_Point = OffsetLocation(udg_D_PointOffset, -60.00, 0.00)
                CreateDestructableLoc(udg_D_RoomDecorType[2], udg_Point, 180.00, udg_D_RoomDecorScale[2], 0)
                RemoveLocation(udg_Point)
            else
                if Trig_Gen_Decor_Rooms_Func002Func001Func001Func002C() then
                    udg_Point = OffsetLocation(udg_D_PointOffset, -60.00, 0.00)
                    CreateDestructableLoc(udg_D_RoomDecorType[3], udg_Point, 180.00, udg_D_RoomDecorScale[3], 0)
                    RemoveLocation(udg_Point)
                else
                    if Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001C() then
                        CreateDestructableLoc(udg_D_RoomDecorType[4], udg_D_PointOffset, 180.00, udg_D_RoomDecorScale[4], 0)
                    else
                        if Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001C() then
                            udg_Point = OffsetLocation(udg_D_PointOffset, -30.00, 0.00)
                            CreateDestructableLoc(0x42303156, udg_Point, GetRandomReal(0, 360.00), 1.30, 0)
                            RemoveLocation(udg_Point)
                        else
                            if Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, -60.00, 0.00)
                                CreateDestructableLoc(udg_D_RoomDecorType[7], udg_Point, GetRandomReal(0, 360.00), udg_D_RoomDecorScale[7], 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Rooms_Func002Func001Func001Func002Func001Func001Func001Func001C() then
                                    udg_Point = OffsetLocation(udg_D_PointOffset, -25.00, 0.00)
                                    CreateDestructableLoc(0x42303231, udg_Point, 90.00, 2.30, 0)
                                    RemoveLocation(udg_Point)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Rooms_Func003C() then
        if Trig_Gen_Decor_Rooms_Func003Func001C() then
            if not Trig_Gen_Decor_Rooms_Func003Func001Func002C() then
                if Trig_Gen_Decor_Rooms_Func003Func001Func002Func001C() then
                    udg_D_ChestType = 0x6E303046
                else
                    if Trig_Gen_Decor_Rooms_Func003Func001Func002Func001Func002C() then
                        udg_D_ChestType = 0x6E303045
                    else
                        udg_D_ChestType = 0x6E303044
                    endif
                endif
                udg_D_Chests = udg_D_Chests + 1
                udg_D_PointChest = OffsetLocation(udg_D_PointOffset, 0.00, 60.00)
                CreateNUnitsAtLoc(1, udg_D_ChestType, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_PointChest, 90.00)
                RemoveLocation(udg_D_PointChest)
                if Trig_Gen_Decor_Rooms_Func003Func001Func002Func006C() then
                    SetUnitUserData(GetLastCreatedUnit(), 10)
                endif
            endif
        else
            if Trig_Gen_Decor_Rooms_Func003Func001Func001C() then
                udg_Point = OffsetLocation(udg_D_PointOffset, udg_Offset[GetRandomInt(1, 5)], 60.00)
                CreateDestructableLoc(udg_D_RoomDecorType[2], udg_Point, 90.00, udg_D_RoomDecorScale[2], 0)
                RemoveLocation(udg_Point)
            else
                if Trig_Gen_Decor_Rooms_Func003Func001Func001Func002C() then
                    udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 60.00)
                    CreateDestructableLoc(udg_D_RoomDecorType[3], udg_Point, 90.00, udg_D_RoomDecorScale[3], 0)
                    RemoveLocation(udg_Point)
                else
                    if Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001C() then
                        CreateDestructableLoc(udg_D_RoomDecorType[4], udg_D_PointOffset, 90.00, udg_D_RoomDecorScale[4], 0)
                    else
                        if Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001C() then
                            udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 30.00)
                            CreateDestructableLoc(0x42303156, udg_Point, GetRandomReal(0, 360.00), 1.30, 0)
                            RemoveLocation(udg_Point)
                        else
                            if Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 60.00)
                                CreateDestructableLoc(udg_D_RoomDecorType[7], udg_Point, GetRandomReal(0, 360.00), udg_D_RoomDecorScale[7], 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Rooms_Func003Func001Func001Func002Func001Func001Func001Func001C() then
                                    udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 25.00)
                                    CreateDestructableLoc(0x42303231, udg_Point, 180.00, 2.30, 0)
                                    RemoveLocation(udg_Point)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Rooms_Func004C() then
        if Trig_Gen_Decor_Rooms_Func004Func001C() then
            if not Trig_Gen_Decor_Rooms_Func004Func001Func002C() then
                if Trig_Gen_Decor_Rooms_Func004Func001Func002Func001C() then
                    udg_D_ChestType = 0x6E303046
                else
                    if Trig_Gen_Decor_Rooms_Func004Func001Func002Func001Func002C() then
                        udg_D_ChestType = 0x6E303045
                    else
                        udg_D_ChestType = 0x6E303044
                    endif
                endif
                udg_D_Chests = udg_D_Chests + 1
                udg_D_PointChest = OffsetLocation(udg_D_PointOffset, 60.00, 0.00)
                CreateNUnitsAtLoc(1, udg_D_ChestType, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_PointChest, 0.00)
                RemoveLocation(udg_D_PointChest)
                if Trig_Gen_Decor_Rooms_Func004Func001Func002Func006C() then
                    SetUnitUserData(GetLastCreatedUnit(), 10)
                endif
            endif
        else
            if Trig_Gen_Decor_Rooms_Func004Func001Func001C() then
                udg_Point = OffsetLocation(udg_D_PointOffset, 60.00, 0.00)
                CreateDestructableLoc(udg_D_RoomDecorType[2], udg_Point, 0.00, udg_D_RoomDecorScale[2], 0)
                RemoveLocation(udg_Point)
            else
                if Trig_Gen_Decor_Rooms_Func004Func001Func001Func001C() then
                    udg_Point = OffsetLocation(udg_D_PointOffset, 60.00, 0.00)
                    CreateDestructableLoc(udg_D_RoomDecorType[3], udg_Point, 0.00, udg_D_RoomDecorScale[3], 0)
                    RemoveLocation(udg_Point)
                else
                    if Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001C() then
                        CreateDestructableLoc(udg_D_RoomDecorType[4], udg_D_PointOffset, 0.00, udg_D_RoomDecorScale[4], 0)
                    else
                        if Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001C() then
                            udg_Point = OffsetLocation(udg_D_PointOffset, 30.00, 0.00)
                            CreateDestructableLoc(0x42303156, udg_Point, GetRandomReal(0, 360.00), 1.30, 0)
                            RemoveLocation(udg_Point)
                        else
                            if Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 60.00, 0.00)
                                CreateDestructableLoc(udg_D_RoomDecorType[7], udg_Point, GetRandomReal(0, 360.00), udg_D_RoomDecorScale[7], 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Rooms_Func004Func001Func001Func001Func001Func001Func001Func001C() then
                                    udg_Point = OffsetLocation(udg_D_PointOffset, 25.00, 0.00)
                                    CreateDestructableLoc(0x42303231, udg_Point, 90.00, 2.30, 0)
                                    RemoveLocation(udg_Point)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if Trig_Gen_Decor_Rooms_Func005C() then
        if Trig_Gen_Decor_Rooms_Func005Func001C() then
            if not Trig_Gen_Decor_Rooms_Func005Func001Func002C() then
                if Trig_Gen_Decor_Rooms_Func005Func001Func002Func001C() then
                    udg_D_ChestType = 0x6E303046
                else
                    if Trig_Gen_Decor_Rooms_Func005Func001Func002Func001Func002C() then
                        udg_D_ChestType = 0x6E303045
                    else
                        udg_D_ChestType = 0x6E303044
                    endif
                endif
                udg_D_Chests = udg_D_Chests + 1
                udg_D_PointChest = OffsetLocation(udg_D_PointOffset, 0.00, -60.00)
                CreateNUnitsAtLoc(1, udg_D_ChestType, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_PointChest, 270.00)
                RemoveLocation(udg_D_PointChest)
                if Trig_Gen_Decor_Rooms_Func005Func001Func002Func006C() then
                    SetUnitUserData(GetLastCreatedUnit(), 10)
                endif
            endif
        else
            if Trig_Gen_Decor_Rooms_Func005Func001Func001C() then
                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -60.00)
                CreateDestructableLoc(udg_D_RoomDecorType[2], udg_Point, 270.00, udg_D_RoomDecorScale[2], 0)
                RemoveLocation(udg_Point)
            else
                if Trig_Gen_Decor_Rooms_Func005Func001Func001Func002C() then
                    udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -60.00)
                    CreateDestructableLoc(udg_D_RoomDecorType[3], udg_Point, 270.00, udg_D_RoomDecorScale[3], 0)
                    RemoveLocation(udg_Point)
                else
                    if Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001C() then
                        CreateDestructableLoc(udg_D_RoomDecorType[4], udg_D_PointOffset, 270.00, udg_D_RoomDecorScale[4], 0)
                    else
                        if Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001C() then
                            udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -30.00)
                            CreateDestructableLoc(0x42303156, udg_Point, GetRandomReal(0, 360.00), 1.30, 0)
                            RemoveLocation(udg_Point)
                        else
                            if Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001Func001C() then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -60.00)
                                CreateDestructableLoc(udg_D_RoomDecorType[7], udg_Point, GetRandomReal(0, 360.00), udg_D_RoomDecorScale[7], 0)
                                RemoveLocation(udg_Point)
                            else
                                if Trig_Gen_Decor_Rooms_Func005Func001Func001Func002Func001Func001Func001Func001C() then
                                    udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -25.00)
                                    CreateDestructableLoc(0x42303231, udg_Point, 180.00, 2.30, 0)
                                    RemoveLocation(udg_Point)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_D_PointOffset)
endfunction
function InitTrig_Gen_Decor_Rooms
    gg_trg_Gen_Decor_Rooms = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Decor_Rooms, function Trig_Gen_Decor_Rooms_Actions)
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006Func006Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 17.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 16.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 15.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 14.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 13.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 12.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 11.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 10.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 9.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 8.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 7.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 6.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 5.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 4.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 3.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Func006C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 2.00) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_List_Actions
    if Trig_Gen_Creeps_List_Func006C() then
        udg_D_CreepType[1] = 0x6E303032
        udg_D_CreepType[2] = 0x6E303030
        udg_D_CreepType[3] = 0x6E303033
        udg_D_CreepType[4] = 0x6E30304A
        udg_D_CreepType[5] = 0x6E30304A
        udg_CC_IngredientDrop = 2
        udg_IG_ItemLVL_Max = 4
    else
        if Trig_Gen_Creeps_List_Func006Func001C() then
            udg_D_CreepType[1] = 0x6E303030
            udg_D_CreepType[2] = 0x6E303031
            udg_D_CreepType[3] = 0x6E303035
            udg_D_CreepType[4] = 0x6E30304A
            udg_D_CreepType[5] = 0x6E30304A
            udg_CC_IngredientDrop = 3
            udg_IG_ItemLVL_Max = 4
        else
            if Trig_Gen_Creeps_List_Func006Func001Func001C() then
                udg_D_CreepType[1] = 0x6E303030
                udg_D_CreepType[2] = 0x6E303031
                udg_D_CreepType[3] = 0x6E303035
                udg_D_CreepType[4] = 0x6E30304A
                udg_D_CreepType[5] = 0x6E30304B
                udg_CC_IngredientDrop = 3
                udg_IG_ItemLVL_Max = 4
            else
                if Trig_Gen_Creeps_List_Func006Func001Func001Func001C() then
                    udg_D_CreepType[1] = 0x6E303034
                    udg_D_CreepType[2] = 0x6E303031
                    udg_D_CreepType[3] = 0x6E303035
                    udg_D_CreepType[4] = 0x6E30304B
                    udg_D_CreepType[5] = 0x6E30304B
                    udg_CC_IngredientDrop = 3
                    udg_IG_ItemLVL_Max = 5
                else
                    if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001C() then
                        udg_D_CreepType[1] = 0x6E303043
                        udg_D_CreepType[2] = 0x6E303043
                        udg_D_CreepType[3] = 0x6E30304E
                        udg_D_CreepType[4] = 0x6E303050
                        udg_D_CreepType[5] = 0x6E303050
                        udg_CC_IngredientDrop = 4
                        udg_IG_ItemLVL_Max = 5
                    else
                        if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001C() then
                            udg_D_CreepType[1] = 0x6E303043
                            udg_D_CreepType[2] = 0x6E303059
                            udg_D_CreepType[3] = 0x6E30304E
                            udg_D_CreepType[4] = 0x6E303050
                            udg_D_CreepType[5] = 0x6E303050
                            udg_CC_IngredientDrop = 4
                            udg_IG_ItemLVL_Max = 6
                        else
                            if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006C() then
                                udg_D_CreepType[1] = 0x6E303043
                                udg_D_CreepType[2] = 0x6E303059
                                udg_D_CreepType[3] = 0x6E30304E
                                udg_D_CreepType[4] = 0x6E303057
                                udg_D_CreepType[5] = 0x6E303050
                                udg_CC_IngredientDrop = 4
                                udg_IG_ItemLVL_Max = 6
                            else
                                if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006C() then
                                    udg_D_CreepType[1] = 0x6E303043
                                    udg_D_CreepType[2] = 0x6E303059
                                    udg_D_CreepType[3] = 0x6E30304E
                                    udg_D_CreepType[4] = 0x6E303057
                                    udg_D_CreepType[5] = 0x6E30304F
                                    udg_CC_IngredientDrop = 5
                                    udg_IG_ItemLVL_Max = 7
                                else
                                    if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006C() then
                                        udg_D_CreepType[1] = 0x6E303043
                                        udg_D_CreepType[2] = 0x6E303059
                                        udg_D_CreepType[3] = 0x6E30304E
                                        udg_D_CreepType[4] = 0x6E303057
                                        udg_D_CreepType[5] = 0x6E30304F
                                        udg_CC_IngredientDrop = 5
                                        udg_IG_ItemLVL_Max = 7
                                    else
                                        if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006C() then
                                            udg_D_CreepType[1] = 0x6E303041
                                            udg_D_CreepType[2] = 0x6E303051
                                            udg_D_CreepType[3] = 0x6E303051
                                            udg_D_CreepType[4] = 0x6E30305A
                                            udg_D_CreepType[5] = 0x6E30305A
                                            udg_CC_IngredientDrop = 6
                                            udg_IG_ItemLVL_Max = 7
                                        else
                                            if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001C() then
                                                udg_D_CreepType[1] = 0x6E303041
                                                udg_D_CreepType[2] = 0x6E303051
                                                udg_D_CreepType[3] = 0x6E303051
                                                udg_D_CreepType[4] = 0x6E303052
                                                udg_D_CreepType[5] = 0x6E30305A
                                                udg_CC_IngredientDrop = 6
                                                udg_IG_ItemLVL_Max = 8
                                            else
                                                if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006C() then
                                                    udg_D_CreepType[1] = 0x6E303041
                                                    udg_D_CreepType[2] = 0x6E303051
                                                    udg_D_CreepType[3] = 0x6E303130
                                                    udg_D_CreepType[4] = 0x6E303052
                                                    udg_D_CreepType[5] = 0x6E30305A
                                                    udg_CC_IngredientDrop = 6
                                                    udg_IG_ItemLVL_Max = 8
                                                else
                                                    if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006C() then
                                                        udg_D_CreepType[1] = 0x6E303041
                                                        udg_D_CreepType[2] = 0x6E303051
                                                        udg_D_CreepType[3] = 0x6E303130
                                                        udg_D_CreepType[4] = 0x6E303054
                                                        udg_D_CreepType[5] = 0x6E303052
                                                        udg_CC_IngredientDrop = 7
                                                        udg_IG_ItemLVL_Max = 8
                                                    else
                                                        if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006C() then
                                                            udg_D_CreepType[1] = 0x6E303041
                                                            udg_D_CreepType[2] = 0x6E303051
                                                            udg_D_CreepType[3] = 0x6E303130
                                                            udg_D_CreepType[4] = 0x6E303054
                                                            udg_D_CreepType[5] = 0x6E303052
                                                            udg_CC_IngredientDrop = 7
                                                            udg_IG_ItemLVL_Max = 9
                                                        else
                                                            if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006Func006C() then
                                                                udg_D_CreepType[1] = 0x6E303041
                                                                udg_D_CreepType[2] = 0x6E303056
                                                                udg_D_CreepType[3] = 0x6E303130
                                                                udg_D_CreepType[4] = 0x6E303054
                                                                udg_D_CreepType[5] = 0x6E303052
                                                                udg_CC_IngredientDrop = 9
                                                                udg_IG_ItemLVL_Max = 9
                                                            else
                                                                if Trig_Gen_Creeps_List_Func006Func001Func001Func001Func001Func001Func006Func006Func006Func006Func001Func006Func006Func006Func006Func001C() then
                                                                    udg_D_CreepType[1] = 0x6E303041
                                                                    udg_D_CreepType[2] = 0x6E303056
                                                                    udg_D_CreepType[3] = 0x6E303130
                                                                    udg_D_CreepType[4] = 0x6E303054
                                                                    udg_D_CreepType[5] = 0x6E303055
                                                                    udg_CC_IngredientDrop = 9
                                                                    udg_IG_ItemLVL_Max = 9
                                                                endif
                                                            endif
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    ConditionalTriggerExecute(gg_trg_Gen_Creeps)
endfunction
function InitTrig_Gen_Creeps_List
    gg_trg_Gen_Creeps_List = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps_List, function Trig_Gen_Creeps_List_Actions)
endfunction
function Trig_Gen_Creeps_Func003002
    SetUnitUserData(GetEnumUnit(), 0)
endfunction
function Trig_Gen_Creeps_Func005Func002Func004C returns boolean
    if not (udg_RandomNumber <= 50) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func005Func002Func005C returns boolean
    if not GetBooleanAnd(udg_RandomNumber > 50, udg_RandomNumber <= 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func005Func002Func006C returns boolean
    if not (udg_RandomNumber > 91) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func005Func002Func007C returns boolean
    if not (GetUnitUserData(GetEnumUnit()) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func005Func002A
    udg_CO_CustomValue = udg_CO_CustomValue + 1
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_Point1 = OffsetLocation(udg_D_Point2, GetRandomReal(-300.00, 300.00), GetRandomReal(-300.00, 300.00))
    if Trig_Gen_Creeps_Func005Func002Func004C() then
        CreateNUnitsAtLoc(1, udg_D_CreepType[1], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if Trig_Gen_Creeps_Func005Func002Func005C() then
        CreateNUnitsAtLoc(1, udg_D_CreepType[2], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if Trig_Gen_Creeps_Func005Func002Func006C() then
        CreateNUnitsAtLoc(1, udg_D_CreepType[3], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if Trig_Gen_Creeps_Func005Func002Func007C() then
        GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
    endif
    SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
    SetUnitUserData(GetLastCreatedUnit(), udg_CO_CustomValue)
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    RemoveLocation(udg_D_Point1)
endfunction
function Trig_Gen_Creeps_Func007Func002C returns boolean
    if not (udg_D_Rooms < 45) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func007C returns boolean
    if not (not udg_EM_Encounter) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func008Func005C returns boolean
    if not (udg_D_CreepType[udg_RandomNumber] == 0x6E30304F) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Func008A
    udg_RandomNumber = GetRandomInt(4, 5)
    ReplaceUnitBJ(GetEnumUnit(), udg_D_CreepType[udg_RandomNumber], bj_UNIT_STATE_METHOD_RELATIVE)
    SetUnitOwner(GetLastReplacedUnitBJ(), Player(11), false)
    SetUnitManaPercentBJ(GetLastReplacedUnitBJ(), 100)
    if Trig_Gen_Creeps_Func008Func005C() then
        udg_Point = GetUnitLoc(GetLastReplacedUnitBJ())
        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
        RemoveLocation(udg_Point)
        UnitAddAbilityBJ(0x4130315A, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", GetLastReplacedUnitBJ())
        SetUnitUserData(GetLastReplacedUnitBJ(), 70)
        SetUnitAnimation(GetLastReplacedUnitBJ(), "death")
    endif
endfunction
function Trig_Gen_Creeps_Func010Func001A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E726174, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_Point1, bj_UNIT_FACING)
    RemoveLocation(udg_D_Point1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction
function Trig_Gen_Creeps_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Creeps_Func003002)
    GroupRemoveUnitSimple(udg_D_CellLast, udg_D_Pick)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_D_CreepsTotal
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_RandomNumber = GetRandomInt(1, 100)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Creeps_Func005Func002A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_Gen_Creeps_Func007C() then
        if Trig_Gen_Creeps_Func007Func002C() then
            udg_RandomNumber = GetRandomInt(2, 4)
        else
            udg_RandomNumber = GetRandomInt(4, 6)
        endif
    else
        udg_RandomNumber = GetRandomInt(1, 2)
    endif
    ForGroupBJ(GetRandomSubGroup(udg_RandomNumber, udg_D_Pick), function Trig_Gen_Creeps_Func008A)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(5, 9)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Creeps_Func010Func001A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Final)
endfunction
function InitTrig_Gen_Creeps
    gg_trg_Gen_Creeps = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps, function Trig_Gen_Creeps_Actions)
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303055) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303054) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303052) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303051) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303050) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E30304F) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x6E303043) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func003C returns boolean
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303033 then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303035 then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E30304A then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E30304E then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303041 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func001C returns boolean
    if not Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001Func003C returns boolean
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303032 then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303030 then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E303034 then
        return true
    endif
    if GetUnitTypeId(GetEnumUnit()) == 0x6E30304B then
        return true
    endif
    return false
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002Func001C returns boolean
    if not Trig_Gen_Creeps_Skills_Func002Func002Func001Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002Func002C returns boolean
    if not (udg_Difficulty != 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Creeps_Skills_Func002A
    UnitAddAbilityBJ(0x4177616E, GetEnumUnit())
    if Trig_Gen_Creeps_Skills_Func002Func002C() then
        if Trig_Gen_Creeps_Skills_Func002Func002Func001C() then
            UnitAddAbilityBJ(0x41303232, GetEnumUnit())
        else
            if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001C() then
                UnitAddAbilityBJ(0x41303139, GetEnumUnit())
            else
                if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001C() then
                    UnitAddAbilityBJ(0x41303456, GetEnumUnit())
                else
                    if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001C() then
                        UnitAddAbilityBJ(0x41303541, GetEnumUnit())
                    else
                        if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001C() then
                            UnitAddAbilityBJ(0x41303544, GetEnumUnit())
                        else
                            if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001C() then
                                UnitAddAbilityBJ(0x4130354C, GetEnumUnit())
                            else
                                if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001C() then
                                    UnitAddAbilityBJ(0x41303232, GetEnumUnit())
                                    UnitAddAbilityBJ(0x4130354A, GetEnumUnit())
                                else
                                    if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                        UnitAddAbilityBJ(0x41303546, GetEnumUnit())
                                        UnitAddAbilityBJ(0x41303551, GetEnumUnit())
                                    else
                                        if Trig_Gen_Creeps_Skills_Func002Func002Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                            UnitAddAbilityBJ(0x4130354A, GetEnumUnit())
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function Trig_Gen_Creeps_Skills_Actions
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(11))
    ForGroupBJ(udg_UnitGroup, function Trig_Gen_Creeps_Skills_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Gen_Creeps_Skills
    gg_trg_Gen_Creeps_Skills = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps_Skills, function Trig_Gen_Creeps_Skills_Actions)
endfunction
function Trig_Gen_Final_Func003Func001A
    udg_ChestKeyOwner[GetForLoopIndexB()] = GetEnumUnit()
    AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "war3mapImported\\LootEFFECT.mdx")
    udg_ChestKeyEffect[GetForLoopIndexB()] = GetLastCreatedEffectBJ()
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction
function Trig_Gen_Final_Func007Func001A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Point2 = OffsetLocation(udg_D_Point1, GetRandomReal(0, 150.00), GetRandomReal(0, 150.00))
    CreateNUnitsAtLoc(1, 0x68303044, Player(0), udg_D_Point2, bj_UNIT_FACING)
    udg_Secrets_Rune[GetForLoopIndexA()] = GetLastCreatedUnit()
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction
function Trig_Gen_Final_Func011Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303156 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303053 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x4230314B then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x4230314C then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x4230315A then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303159 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303231 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Final_Func011Func001Func003C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) == 0x42303134) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Final_Func011Func001C returns boolean
    if not Trig_Gen_Final_Func011Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Final_Func011A
    if Trig_Gen_Final_Func011Func001C() then
        SetDestructableInvulnerableBJ(GetEnumDestructable(), true)
        if Trig_Gen_Final_Func011Func001Func003C() then
            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
            RemoveDestructable(GetEnumDestructable())
            CreateNUnitsAtLoc(1, 0x6E303049, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_Point1, bj_UNIT_FACING)
            RemoveLocation(udg_D_Point1)
        endif
    endif
endfunction
function Trig_Gen_Final_Func012Func001Func001C returns boolean
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303156 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303053 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314B then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314C then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230315A then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303159 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303231 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Final_Func012Func001C returns boolean
    if not Trig_Gen_Final_Func012Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Final_Func012A
    if Trig_Gen_Final_Func012Func001C() then
        SetDestructableInvulnerableBJ(GetEnumDestructable(), false)
    endif
endfunction
function Trig_Gen_Final_Func018002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Final_Func021002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Final_Actions
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(11))
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = udg_D_Chests + 2
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Final_Func003Func001A)
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(1, 2 + 1 * udg_ART[17])
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Final_Func007Func001A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    EnableTrigger(gg_trg_Secret_Search)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Final_Func011A)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Final_Func012A)
    udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[0])
    SetUnitPositionLoc(udg_Arct, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Final_Func018002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Final_Func021002)
    DestroyGroup(udg_D_Pick)
    udg_CameraDistance = 1400
    EnableTrigger(gg_trg_Camera_Hero)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Escape_Initiate)
    ConditionalTriggerExecute(gg_trg_Music_Edemium)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    udg_CO_CustomValue = udg_CO_CustomValue + 1
    udg_Training = false
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Creep_Kill)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    EnableTrigger(gg_trg_Chest_Unlock)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Damage)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
    EnableTrigger(gg_trg_ISeeDeadPeople)
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOn()
    FogMaskEnableOn()
    CreateFogModifierRectBJ(false, Player(0), FOG_OF_WAR_MASKED, gg_rct_Dungeon)
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
    EnableTrigger(gg_trg_Meditation_Cast)
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = GetLastCreatedUnit()
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = GetLastCreatedUnit()
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[GetForLoopIndexA()] = udg_AS_AbilityEXP[GetForLoopIndexA()]
        udg_AS_AbilityLVL_Base[GetForLoopIndexA()] = udg_AS_AbilityLVL[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_EX_Level_Base = GetHeroLevel(udg_Arct)
    udg_EX_Exp_Base = GetHeroXP(udg_Arct)
    ConditionalTriggerExecute(gg_trg_Gen_Events)
    SetCameraBoundsToRect(gg_rct_Dungeon_Camera)
    CameraSetSmoothingFactor(10.00)
    PauseAllUnitsBJ(true)
    EnablePreSelect(true, true)
    StartTimerBJ(udg_D_TimerFinal, false, 2.50)
endfunction
function InitTrig_Gen_Final
    gg_trg_Gen_Final = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Final, function Trig_Gen_Final_Actions)
endfunction
function Trig_Gen_Events_Func002Func001Func001Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 74) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Func002Func001Func001Func005A
    udg_Point = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E303048, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), 100)
    RemoveLocation(udg_Point)
endfunction
function Trig_Gen_Events_Func002Func001Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 73) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Func002Func001Func005A
    udg_Point = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E303134, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
endfunction
function Trig_Gen_Events_Func002Func001C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 72) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Func002C returns boolean
    if not (GetUnitUserData(udg_EM_Target) == 71) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Func003C returns boolean
    if not (GetHeroLevel(udg_Arct) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Func004C returns boolean
    if not (not udg_EdemEventBool[udg_EdemEventType]) then
        return false
    endif
    if not (udg_EdemEventType != 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Events_Actions
    if Trig_Gen_Events_Func002C() then
        SetDayNightModels("", "")
        SetTerrainFogExBJ(0, 0.00, 4000.00, 0.50, 0.00, 0.00, 0.00)
        StartTimerBJ(udg_DungeonDarkTimer, false, 120.00 + I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)))
        CreateTimerDialogBJ(GetLastCreatedTimerBJ(), "TRIGSTR_6730")
        udg_DungeonDarkTimerWindow = GetLastCreatedTimerDialogBJ()
        EnableTrigger(gg_trg_Dungeon_Dark)
    else
        if Trig_Gen_Events_Func002Func001C() then
            SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 0.00, 100.00, 100.00)
            udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Dungeon_Camera, Player(11))
            ForGroupBJ(GetRandomSubGroup(GetRandomInt(5, 7), udg_UnitGroup), function Trig_Gen_Events_Func002Func001Func005A)
            StartTimerBJ(udg_DungeonColdTimer, false, 30)
            udg_DungeonColdLevel = 0
            ShowTextTagForceBJ(true, udg_DungeonColdText, bj_FORCE_PLAYER[0])
            EnableTrigger(gg_trg_Dungeon_Cold)
            EnableTrigger(gg_trg_Dungeon_Cold_Text)
            EnableTrigger(gg_trg_Dungeon_Cold_Hearth)
        else
            if Trig_Gen_Events_Func002Func001Func001C() then
                udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Dungeon_Camera, Player(11))
                ForGroupBJ(GetRandomSubGroup(GetRandomInt(4, 5), udg_UnitGroup), function Trig_Gen_Events_Func002Func001Func001Func005A)
                EnableTrigger(gg_trg_Dungeon_Battle_Portal)
            else
                if Trig_Gen_Events_Func002Func001Func001Func001C() then
                    udg_DungeonDeadlyCleansing = 3
                    UnitAddAbilityBJ(0x41303348, udg_Arct)
                    EnableTrigger(gg_trg_Dungeon_Deadly)
                endif
            endif
        endif
    endif
    if Trig_Gen_Events_Func003C() then
        udg_EdemEventType = 1
    else
        udg_EdemEventType = 0
    endif
    if Trig_Gen_Events_Func004C() then
        EnableTrigger(gg_trg_Events_Elapsed)
    endif
endfunction
function InitTrig_Gen_Events
    gg_trg_Gen_Events = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Events, function Trig_Gen_Events_Actions)
endfunction
function Trig_Gen_Unpause_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, 300.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, 3500.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, 90.00, 0.00)
    PanCameraToTimedLocForPlayer(Player(0), GetRectCenter(gg_rct_Dungeon_Center), 0)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\ReviveHuman\\ReviveHuman.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    udg_Transparent = 100.00
    EnableTrigger(gg_trg_Edemium_Transparent)
    StartTimerBJ(udg_PauseTimer, false, 3.00)
endfunction
function InitTrig_Gen_Unpause
    gg_trg_Gen_Unpause = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Gen_Unpause, udg_D_TimerFinal)
    TriggerAddAction(gg_trg_Gen_Unpause, function Trig_Gen_Unpause_Actions)
endfunction
function Trig_Gen_Exit_Conditions returns boolean
    if not (GetClickedButtonBJ() == udg_LeaveButton) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func010002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func013002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func016002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func019002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func022002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func025002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func028002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func031002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func035002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func038002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func041002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func046002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Gen_Exit_Func047002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Gen_Exit_Func048002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Gen_Exit_Func049002
    RemoveItem(GetEnumItem())
endfunction
function Trig_Gen_Exit_Func050Func001Func001C returns boolean
    if not (GetDestructableTypeId(GetEnumDestructable()) != 0x42303131) then
        return false
    endif
    if not (GetDestructableTypeId(GetEnumDestructable()) != 0x4230304A) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func050Func001C returns boolean
    if not Trig_Gen_Exit_Func050Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func050A
    if Trig_Gen_Exit_Func050Func001C() then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction
function Trig_Gen_Exit_Func068C returns boolean
    if not udg_AS_Effect2 then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func069C returns boolean
    if not udg_AS_Effect11 then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func070Func002Func003Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func070Func002Func003C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func070Func002C returns boolean
    if not (udg_ARTInteger[3] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func070C returns boolean
    if not (udg_ART[13] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func001Func001Func001Func002Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func001Func001Func001Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func001Func001C returns boolean
    if not (udg_EX_LevelUp > 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func001Func002Func007C returns boolean
    if GetUnitUserData(udg_EM_Target) == 7 then
        return true
    endif
    if GetUnitUserData(udg_EM_Target) == 71 then
        return true
    endif
    if GetUnitUserData(udg_EM_Target) == 72 then
        return true
    endif
    if GetUnitUserData(udg_EM_Target) == 73 then
        return true
    endif
    if GetUnitUserData(udg_EM_Target) == 74 then
        return true
    endif
    if GetUnitUserData(udg_EM_Target) == 5 then
        return true
    endif
    return false
endfunction
function Trig_Gen_Exit_Func071Func001Func002C returns boolean
    if not Trig_Gen_Exit_Func071Func001Func002Func007C() then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func001C returns boolean
    if not (not udg_EM_Encounter) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071Func007C returns boolean
    if not (not udg_EM_BossRoom) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func071C returns boolean
    if not udg_Dead then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func075C returns boolean
    if not (R2I(udg_RewardDustReal) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func108002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Gen_Exit_Func115C returns boolean
    if not udg_MeditationLogic then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Func116C returns boolean
    if not udg_SprintLogic then
        return false
    endif
    return true
endfunction
function Trig_Gen_Exit_Actions
    udg_D_Point1 = GetRectCenter(gg_rct_Edemium_Leave)
    SetUnitPositionLocFacingBJ(udg_Arct, udg_D_Point1, 0.00)
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Exit)
    SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func010002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func013002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func016002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303038)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func019002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerAll(Player(11))
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func022002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func025002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6E726174)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func028002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Pick_Zone, Player(0))
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func031002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(1))
    GroupRemoveUnitSimple(gg_unit_h00N_0045, udg_D_Pick)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func035002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func038002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(1))
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Exit_Func041002)
    DestroyGroup(udg_D_Pick)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_Secrets_Rune[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 2
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_AntiCheatUnit[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyTimerDialogBJ(GetLastCreatedTimerDialogBJ())
    EnumItemsInRectBJ(gg_rct_Dungeon, function Trig_Gen_Exit_Func046002)
    EnumItemsInRectBJ(gg_rct_Boss_3_Zone, function Trig_Gen_Exit_Func047002)
    EnumItemsInRectBJ(gg_rct_Boss_2_Zone, function Trig_Gen_Exit_Func048002)
    EnumItemsInRectBJ(gg_rct_Boss_Zone, function Trig_Gen_Exit_Func049002)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Exit_Func050A)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Boss)
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    EnableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Angle_Increase)
    DisableTrigger(gg_trg_Camera_Angle_Decrease)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Effect_6_Periodic)
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    UnitRemoveAbilityBJ(0x4176756C, udg_Arct)
    CameraSetupApplyForPlayer(true, gg_cam_Camera_Portal, Player(0), 0)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0)
    ClearTextMessagesBJ(GetPlayersAll())
    DestroyEffectBJ(udg_CO_Effect6Sweep[1])
    DestroyEffectBJ(udg_CO_Effect6Sweep[2])
    udg_CO_Effect6Power = 0
    if Trig_Gen_Exit_Func068C() then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
    endif
    if Trig_Gen_Exit_Func069C() then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
    if Trig_Gen_Exit_Func070C() then
        udg_ARTInteger[3] = udg_ARTInteger[3] + 1
        if Trig_Gen_Exit_Func070Func002C() then
            udg_ARTInteger[3] = 0
            udg_RandomNumber = GetRandomInt(1, 3)
            if Trig_Gen_Exit_Func070Func002Func003C() then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
            else
                if Trig_Gen_Exit_Func070Func002Func003Func001C() then
                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
                else
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
                endif
            endif
        endif
    endif
    if Trig_Gen_Exit_Func071C() then
        udg_Dead = false
        udg_Point = GetUnitLoc(GetTriggerUnit())
        ReviveHeroLoc(udg_Arct, udg_Point, false)
        RemoveLocation(udg_Point)
        udg_EX_LevelUp = 0
        if Trig_Gen_Exit_Func071Func007C() then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 4
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                RemoveItem(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()))
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            UnitAddItemByIdSwapped(0x4930304C, udg_Arct)
        else
            udg_Point = GetRectCenter(gg_rct_Boss_Zone_1)
            SetTerrainTypeBJ(udg_Point, 0x51647272, -1, 6, 1)
            RemoveLocation(udg_Point)
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 5
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                udg_Point = GetRandomLocInRect(gg_rct_Boss_Zone_1)
                SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
                RemoveLocation(udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
    else
        if Trig_Gen_Exit_Func071Func001C() then
            if Trig_Gen_Exit_Func071Func001Func001C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = udg_EX_LevelUp
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if Trig_Gen_Exit_Func071Func001Func001Func001Func002C() then
                        udg_Target = gg_unit_h012_0011
                        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                    else
                        if Trig_Gen_Exit_Func071Func001Func001Func001Func002Func002C() then
                            udg_Target = gg_unit_h012_0012
                            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                        else
                            udg_Target = gg_unit_h012_0013
                            ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                        endif
                    endif
                    udg_AugmentValue = GetUnitUserData(udg_Target)
                    udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
                    udg_Point = GetUnitLoc(udg_Target)
                    DestroyTextTagBJ(udg_GiftText[udg_AugmentValue])
                    CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
                    udg_GiftText[udg_AugmentValue] = GetLastCreatedTextTag()
                    RemoveLocation(udg_Point)
                    udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
                    udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_EX_LevelUp = 0
            endif
            if Trig_Gen_Exit_Func071Func001Func002C() then
                udg_QG_Count[2] = udg_QG_Count[2] + 1
                ConditionalTriggerExecute(gg_trg_QG_Change_Text)
                SetUnitUserData(udg_EM_Target, 8)
                udg_Point = GetUnitLoc(udg_EM_Target)
                AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Pearlescence.mdl")
                RemoveLocation(udg_Point)
            endif
        endif
    endif
    udg_EM_BossRoom = false
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    if Trig_Gen_Exit_Func075C() then
        udg_RewardDustReal = udg_RewardDustReal * udg_DifficultyRate
        udg_RewardDustReal = udg_RewardDustReal * udg_EX_Rate
        AdjustPlayerStateBJ(R2I(udg_RewardDustReal), Player(0), PLAYER_STATE_RESOURCE_GOLD)
        udg_RewardDustReal = 0.00
    endif
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    DisableTrigger(gg_trg_Tile_Damage)
    DisableTrigger(gg_trg_Combo_Ability_Use)
    DisableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Armor_Use)
    DisableTrigger(gg_trg_Talisman_Use)
    DisableTrigger(gg_trg_Scroll_Periodic)
    DisableTrigger(gg_trg_Chest_Unlock)
    DisableTrigger(gg_trg_Trap_Periodic)
    EnableTrigger(gg_trg_Artefactorium_Creep_Kill)
    EnableTrigger(gg_trg_Artefactorium_Damage)
    DisableTrigger(gg_trg_ISeeDeadPeople)
    DisableTrigger(gg_trg_Secret_Search)
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(gg_trg_Boss_III_Phase_2_Init)
    DisableTrigger(gg_trg_Boss_III_Phase_3_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(gg_trg_Effect_6_Periodic)
    DisableTrigger(gg_trg_Follower_Movement)
    DisableTrigger(gg_trg_Dungeon_Cold)
    DisableTrigger(gg_trg_Dungeon_Cold_Text)
    DisableTrigger(gg_trg_Dungeon_Cold_Hearth)
    DisableTrigger(gg_trg_Dungeon_Dark)
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    DisableTrigger(gg_trg_Dungeon_Battle_Portal)
    DisableTrigger(gg_trg_Dungeon_Deadly)
    ForGroupBJ(udg_FollowersGroup, function Trig_Gen_Exit_Func108002)
    GroupClear(udg_FollowersGroup)
    DestroyTimerDialogBJ(udg_DungeonDarkTimerWindow)
    ShowTextTagForceBJ(false, udg_DungeonColdText, bj_FORCE_PLAYER[0])
    UnitRemoveAbilityBJ(0x41303348, udg_Arct)
    RemoveUnit(udg_AS_Effect10Unit)
    if Trig_Gen_Exit_Func115C() then
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", udg_Arct)
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        SetUnitTurnSpeedBJ(udg_Arct, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        DisableTrigger(gg_trg_Meditation_Heal)
        DisableTrigger(gg_trg_Meditation_Cast)
        DisableTrigger(gg_trg_Meditation_Turn_Off)
    endif
    if Trig_Gen_Exit_Func116C() then
        udg_SprintLogic = false
        IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
        DisableTrigger(gg_trg_Sprint_Energy)
    endif
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    udg_ARTInteger[4] = 0
    EnableWeatherEffect(GetLastCreatedWeatherEffect(), false)
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    UnitRemoveAbilityBJ(0x4130335A, udg_Arct)
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOff()
    FogMaskEnableOff()
    CreateFogModifierRectBJ(true, Player(0), FOG_OF_WAR_VISIBLE, GetPlayableMapRect())
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    LeaderboardDisplayBJ(false, udg_CO_ComboBoard)
    udg_AS_Effect10 = false
    udg_EM_EncounterChance = -4
    udg_Training = true
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffectBJ(udg_ChestKeyEffect[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, udg_Arct)
    SetUnitOwner(udg_Arct, Player(0), false)
    udg_Point = GetRectCenter(gg_rct_Trees_Leave)
    SetUnitFacingToFaceLocTimed(udg_Arct, udg_Point, 0)
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitTurnSpeedBJ(GetTriggerUnit(), 1.00)
    RemoveLocation(udg_Point)
    CameraSetSmoothingFactorBJ(0.00)
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
    EnablePreSelect(false, false)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\ReviveHuman\\ReviveHuman.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    udg_Transparent = 100.00
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
    EnableTrigger(gg_trg_Edemium_Transparent)
    ExecuteFunc("Autosave")
endfunction
function InitTrig_Gen_Exit
    gg_trg_Gen_Exit = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Gen_Exit, udg_LeaveDialog)
    TriggerAddCondition(gg_trg_Gen_Exit, Condition(function Trig_Gen_Exit_Conditions))
    TriggerAddAction(gg_trg_Gen_Exit, function Trig_Gen_Exit_Actions)
endfunction
function Trig_Gen_Boss_Func042Func001Func001C returns boolean
    if not udg_EM_BossCreate[3] then
        return false
    endif
    return true
endfunction
function Trig_Gen_Boss_Func042Func001C returns boolean
    if not udg_EM_BossCreate[2] then
        return false
    endif
    return true
endfunction
function Trig_Gen_Boss_Func042C returns boolean
    if not udg_EM_BossCreate[1] then
        return false
    endif
    return true
endfunction
function Trig_Gen_Boss_Actions
    udg_Training = false
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Damage)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    udg_CustomValues = 1
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = GetLastCreatedUnit()
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = GetLastCreatedUnit()
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[GetForLoopIndexA()] = udg_AS_AbilityEXP[GetForLoopIndexA()]
        udg_AS_AbilityLVL_Base[GetForLoopIndexA()] = udg_AS_AbilityLVL[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_D_Point1 = GetRectCenter(gg_rct_Boss_Spawn)
    if Trig_Gen_Boss_Func042C() then
        udg_EM_BossCreate[1] = false
        CreateNUnitsAtLoc(1, 0x6E30304C, Player(11), udg_D_Point1, bj_UNIT_FACING)
        SetUnitUserData(GetLastCreatedUnit(), 111)
        PlayMusic("/Edemium/MusicBoss1.mp3")
        EnableTrigger(gg_trg_Boss_Creep_Spawn)
    else
        if Trig_Gen_Boss_Func042Func001C() then
            udg_EM_BossCreate[2] = false
            RemoveLocation(udg_D_Point1)
            udg_D_Point1 = GetRectCenter(gg_rct_Boss_2_Spawn)
            CreateNUnitsAtLoc(1, 0x6E303047, Player(11), udg_D_Point1, bj_UNIT_FACING)
            SetUnitUserData(GetLastCreatedUnit(), 222)
            PlayMusic("/Edemium/MusicBoss2.mp3")
            EnableTrigger(gg_trg_Boss_Creep_Spawn)
            DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
            DisableTrigger(gg_trg_Boss_II_Channel_Init)
        else
            if Trig_Gen_Boss_Func042Func001Func001C() then
                udg_EM_BossCreate[3] = false
                RemoveLocation(udg_D_Point1)
                udg_D_Point1 = GetRectCenter(gg_rct_Boss_3_Spawn)
                CreateNUnitsAtLoc(1, 0x6E303038, Player(11), udg_D_Point1, bj_UNIT_FACING)
                SetUnitUserData(GetLastCreatedUnit(), 333)
                SetUnitFlyHeightBJ(GetLastCreatedUnit(), -220.00, 1.00)
                PlayMusic("/Edemium/MusicBoss3.mp3")
            endif
        endif
    endif
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    RemoveLocation(udg_D_Point1)
    udg_EM_BossUnit = GetLastCreatedUnit()
    CameraSetSmoothingFactorBJ(10.00)
    udg_CameraDistance = 1400
    PauseAllUnitsBJ(true)
    EnablePreSelect(true, true)
    StartTimerBJ(udg_D_TimerFinal, false, 0.30)
endfunction
function InitTrig_Gen_Boss
    gg_trg_Gen_Boss = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Boss, function Trig_Gen_Boss_Actions)
endfunction
function Trig_Pause_Off_Func005Func001C returns boolean
    if not (not udg_TutorialHint[4]) then
        return false
    endif
    return true
endfunction
function Trig_Pause_Off_Func005C returns boolean
    if not udg_TutorialHintsOn then
        return false
    endif
    if not (not udg_TutorialHint[3]) then
        return false
    endif
    return true
endfunction
function Trig_Pause_Off_Func006Func001C returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038) then
        return false
    endif
    return true
endfunction
function Trig_Pause_Off_Func006C returns boolean
    if not udg_EM_BossRoom then
        return false
    endif
    return true
endfunction
function Trig_Pause_Off_Actions
    PauseAllUnitsBJ(false)
    SuspendHeroXPBJ(true, udg_Arct)
    EnableTrigger(gg_trg_Trap_Periodic)
    EnableTrigger(gg_trg_Tile_Damage)
    if Trig_Pause_Off_Func005C() then
        udg_TutorialHint[3] = true
        DialogClearBJ(udg_TeleportDialog)
        DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_5106")
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5107")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
        TriggerSleepAction(1.00)
        udg_TutorialHint[4] = true
        ConditionalTriggerExecute(gg_trg_QG_Generate)
    else
        if Trig_Pause_Off_Func005Func001C() then
            udg_TutorialHint[4] = true
            ConditionalTriggerExecute(gg_trg_QG_Generate)
        endif
    endif
    if Trig_Pause_Off_Func006C() then
        if Trig_Pause_Off_Func006Func001C() then
            udg_Boss3PortalCounter = 0
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6245", gg_snd_AbominationYesAttack3, "TRIGSTR_6246", bj_TIMETYPE_ADD, 0, false)
            EnableTrigger(gg_trg_Boss_III_Creep_Spawn)
            EnableTrigger(gg_trg_Boss_III_Portal_Spawn)
            EnableTrigger(gg_trg_Boss_III_Phase_2_Init)
        endif
    endif
endfunction
function InitTrig_Pause_Off
    gg_trg_Pause_Off = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Pause_Off, udg_PauseTimer)
    TriggerAddAction(gg_trg_Pause_Off, function Trig_Pause_Off_Actions)
endfunction
function Trig_Events_Elapsed_Func002C returns boolean
    if not (udg_EdemEventType == 1) then
        return false
    endif
    return true
endfunction
function Trig_Events_Elapsed_Actions
    if Trig_Events_Elapsed_Func002C() then
        udg_EventAttribute = 10 + GetHeroLevel(udg_Arct)
        DialogClearBJ(udg_EdemEventDialog)
        DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_5580")
        DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5581")
        udg_EdemEventButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EdemEventDialog, "Осмотреться (необходимо " + (I2S(udg_EventAttribute) + " мудрости)."))
        udg_EdemEventButton[2] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5583")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
    endif
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Events_Elapsed
    gg_trg_Events_Elapsed = CreateTrigger()
    DisableTrigger(gg_trg_Events_Elapsed)
    TriggerRegisterTimerEventPeriodic(gg_trg_Events_Elapsed, 120.00)
    TriggerAddAction(gg_trg_Events_Elapsed, function Trig_Events_Elapsed_Actions)
endfunction
function Trig_Events_Buttons_Func002Func001Func001Func001Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 50) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002Func001Func001Func001C returns boolean
    if not (GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true) >= udg_EventAttribute) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002Func001Func001Func002Func013C returns boolean
    if not (GetRandomInt(1, 20) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002Func001Func001Func002C returns boolean
    if not udg_EventSucces then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_EdemEventButton[2]) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_EdemEventButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Func002C returns boolean
    if not (udg_EdemEventType == 1) then
        return false
    endif
    return true
endfunction
function Trig_Events_Buttons_Actions
    udg_EdemEventBool[udg_EdemEventType] = true
    if Trig_Events_Buttons_Func002C() then
        if Trig_Events_Buttons_Func002Func001C() then
            DialogClearBJ(udg_EdemEventDialog)
            DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_5584")
            DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_5585")
            BlzEnableCursor(true)
            DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbilityBJ(0x41303450, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
        else
            if Trig_Events_Buttons_Func002Func001Func001C() then
                if Trig_Events_Buttons_Func002Func001Func001Func001C() then
                    udg_EventSucces = true
                else
                    if Trig_Events_Buttons_Func002Func001Func001Func001Func001C() then
                        udg_EventSucces = true
                    else
                        udg_EventSucces = false
                    endif
                endif
                if Trig_Events_Buttons_Func002Func001Func001Func002C() then
                    DialogClearBJ(udg_EdemEventDialog)
                    DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_6704")
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6705")
                    BlzEnableCursor(true)
                    DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
                    udg_Point = GetUnitLoc(udg_Arct)
                    CreateNUnitsAtLoc(1, 0x6E303046, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, 180.00)
                    if Trig_Events_Buttons_Func002Func001Func001Func002Func013C() then
                        SetUnitUserData(GetLastCreatedUnit(), 10)
                    endif
                else
                    DialogClearBJ(udg_EdemEventDialog)
                    DialogSetMessageBJ(udg_EdemEventDialog, "TRIGSTR_6706")
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6707")
                    udg_EdemEventButton[1] = GetLastCreatedButtonBJ()
                    DialogAddButtonBJ(udg_EdemEventDialog, "TRIGSTR_6708")
                    BlzEnableCursor(true)
                    DialogDisplayBJ(true, udg_EdemEventDialog, Player(0))
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Events_Buttons
    gg_trg_Events_Buttons = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Events_Buttons, udg_EdemEventDialog)
    TriggerAddAction(gg_trg_Events_Buttons, function Trig_Events_Buttons_Actions)
endfunction
function Trig_Dungeon_Cold_Func001Func006Func001Func001C returns boolean
    if not (udg_DungeonColdLevel == 3) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Func001Func006Func001C returns boolean
    if not (udg_DungeonColdLevel == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Func001Func006C returns boolean
    if not (udg_DungeonColdLevel == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Func001C returns boolean
    if not (udg_DungeonColdLevel < 3) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Actions
    if Trig_Dungeon_Cold_Func001C() then
        udg_DungeonColdLevel = udg_DungeonColdLevel + 1
        udg_Point = GetUnitLoc(udg_Arct)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        RemoveLocation(udg_Point)
        if Trig_Dungeon_Cold_Func001Func006C() then
            UnitAddAbilityBJ(0x41303146, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "faeriefire", udg_Arct)
        else
            if Trig_Dungeon_Cold_Func001Func006Func001C() then
                UnitAddAbilityBJ(0x41303337, GetLastCreatedUnit())
                IssueTargetOrderBJ(GetLastCreatedUnit(), "slow", udg_Arct)
            else
                if Trig_Dungeon_Cold_Func001Func006Func001Func001C() then
                    UnitAddAbilityBJ(0x41303339, GetLastCreatedUnit())
                    IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
                endif
            endif
        endif
    endif
    StartTimerBJ(udg_DungeonColdTimer, false, 30)
endfunction
function InitTrig_Dungeon_Cold
    gg_trg_Dungeon_Cold = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Dungeon_Cold, udg_DungeonColdTimer)
    TriggerAddAction(gg_trg_Dungeon_Cold, function Trig_Dungeon_Cold_Actions)
endfunction
function Trig_Dungeon_Cold_Hearth_Conditions returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303134) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003Func004C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003Func009Func002Func001Func001C returns boolean
    if not (udg_DungeonColdLevel == 0) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003Func009Func002Func001C returns boolean
    if not (udg_DungeonColdLevel == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003Func009Func002C returns boolean
    if not (udg_DungeonColdLevel == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003Func009C returns boolean
    if not (udg_DungeonColdLevel > 0) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Func003C returns boolean
    if not (DistanceBetweenPoints(udg_Point, udg_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Hearth_Actions
    udg_Point = GetUnitLoc(GetOrderTargetUnit())
    udg_Point2 = GetUnitLoc(udg_Arct)
    if Trig_Dungeon_Cold_Hearth_Func003C() then
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BlinkCaster.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        if Trig_Dungeon_Cold_Hearth_Func003Func009C() then
            udg_DungeonColdLevel = udg_DungeonColdLevel - 1
            if Trig_Dungeon_Cold_Hearth_Func003Func009Func002C() then
                UnitRemoveBuffBJ(0x4230304C, udg_Arct)
            else
                if Trig_Dungeon_Cold_Hearth_Func003Func009Func002Func001C() then
                    UnitRemoveBuffBJ(0x4230304B, udg_Arct)
                else
                    if Trig_Dungeon_Cold_Hearth_Func003Func009Func002Func001Func001C() then
                        UnitRemoveBuffBJ(0x42303047, udg_Arct)
                    endif
                endif
            endif
            StartTimerBJ(udg_DungeonColdTimer, false, 30)
        endif
        RemoveUnit(GetOrderTargetUnit())
    else
        IssuePointOrderLocBJ(udg_Arct, "move", udg_Point)
        if Trig_Dungeon_Cold_Hearth_Func003Func004C() then
            CreateTextTagUnitBJ("TRIGSTR_6644", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        else
            CreateTextTagUnitBJ("TRIGSTR_6643", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        endif
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction
function InitTrig_Dungeon_Cold_Hearth
    gg_trg_Dungeon_Cold_Hearth = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold_Hearth)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Cold_Hearth, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Dungeon_Cold_Hearth, Condition(function Trig_Dungeon_Cold_Hearth_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Cold_Hearth, function Trig_Dungeon_Cold_Hearth_Actions)
endfunction
function Trig_Dungeon_Cold_Text_Func001Func001Func001C returns boolean
    if not (udg_DungeonColdLevel == 3) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Text_Func001Func001C returns boolean
    if not (udg_DungeonColdLevel == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Text_Func001C returns boolean
    if not (udg_DungeonColdLevel == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Cold_Text_Actions
    if Trig_Dungeon_Cold_Text_Func001C() then
        SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6662", 11.00)
    else
        if Trig_Dungeon_Cold_Text_Func001Func001C() then
            SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6663", 11.00)
        else
            if Trig_Dungeon_Cold_Text_Func001Func001Func001C() then
                SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6664", 11.00)
            else
                SetTextTagTextBJ(udg_DungeonColdText, "TRIGSTR_6665", 11.00)
            endif
        endif
    endif
    SetTextTagPosUnitBJ(udg_DungeonColdText, udg_Arct, 0.00)
endfunction
function InitTrig_Dungeon_Cold_Text
    gg_trg_Dungeon_Cold_Text = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold_Text)
    TriggerRegisterTimerEventPeriodic(gg_trg_Dungeon_Cold_Text, 0.03)
    TriggerAddAction(gg_trg_Dungeon_Cold_Text, function Trig_Dungeon_Cold_Text_Actions)
endfunction
function Trig_Dungeon_Dark_Actions
    DestroyTimerDialogBJ(udg_DungeonDarkTimerWindow)
    EnableTrigger(gg_trg_Dungeon_Dark_Periodic)
endfunction
function InitTrig_Dungeon_Dark
    gg_trg_Dungeon_Dark = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Dark)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Dungeon_Dark, udg_DungeonDarkTimer)
    TriggerAddAction(gg_trg_Dungeon_Dark, function Trig_Dungeon_Dark_Actions)
endfunction
function Trig_Dungeon_Dark_Periodic_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 1.00, "ReplaceableTextures\\CameraMasks\\Scope_Mask.blp", 0, 0, 0, 0)
    SetUnitOwner(udg_Arct, Player(1), false)
    udg_Point = GetUnitLoc(udg_Arct)
    udg_Point2 = PolarProjectionBJ(udg_Point, 1200.00, GetRandomDirectionDeg())
    IssuePointOrderLocBJ(udg_Arct, "move", udg_Point2)
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    TriggerSleepAction(5.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.00, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0)
    SetUnitOwner(udg_Arct, Player(0), false)
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
endfunction
function InitTrig_Dungeon_Dark_Periodic
    gg_trg_Dungeon_Dark_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Dungeon_Dark_Periodic, 30.00)
    TriggerAddAction(gg_trg_Dungeon_Dark_Periodic, function Trig_Dungeon_Dark_Periodic_Actions)
endfunction
function Trig_Dungeon_Battle_Portal_Conditions returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303048) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func004C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003Func017C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Func003C returns boolean
    if not (DistanceBetweenPoints(udg_Point, udg_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Battle_Portal_Actions
    udg_Point = GetUnitLoc(GetOrderTargetUnit())
    udg_Point2 = GetUnitLoc(udg_Arct)
    if Trig_Dungeon_Battle_Portal_Func003C() then
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BlinkCaster.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveUnit(GetOrderTargetUnit())
        CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point, bj_UNIT_FACING)
        GroupAddUnitSimple(GetLastCreatedUnit(), udg_FollowersGroup)
        SetHeroLevelBJ(GetLastCreatedUnit(), udg_Difficulty, false)
        SuspendHeroXPBJ(false, GetLastCreatedUnit())
        EnableTrigger(gg_trg_Follower_Movement)
        udg_RandomNumber = GetRandomInt(1, 9)
        if Trig_Dungeon_Battle_Portal_Func003Func017C() then
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroPaladinYesAttack1, "TRIGSTR_6696", bj_TIMETYPE_ADD, 0, false)
        else
            if Trig_Dungeon_Battle_Portal_Func003Func017Func001C() then
                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroPaladinYesAttack2, "TRIGSTR_6695", bj_TIMETYPE_ADD, 0, false)
            else
                if Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001C() then
                    TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroPaladinYesAttack3, "TRIGSTR_6694", bj_TIMETYPE_ADD, 0, false)
                else
                    if Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001C() then
                        TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_ArthasWhat1, "TRIGSTR_6693", bj_TIMETYPE_ADD, 0, false)
                    else
                        if Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001Func001C() then
                            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_PriestYesAttack3, "TRIGSTR_6692", bj_TIMETYPE_ADD, 0, false)
                        else
                            if Trig_Dungeon_Battle_Portal_Func003Func017Func001Func001Func001Func001Func001C() then
                                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_FootmanYesAttack3, "TRIGSTR_6691", bj_TIMETYPE_ADD, 0, false)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    else
        IssuePointOrderLocBJ(udg_Arct, "move", udg_Point)
        if Trig_Dungeon_Battle_Portal_Func003Func004C() then
            CreateTextTagUnitBJ("TRIGSTR_6685", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        else
            CreateTextTagUnitBJ("TRIGSTR_6684", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        endif
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction
function InitTrig_Dungeon_Battle_Portal
    gg_trg_Dungeon_Battle_Portal = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Battle_Portal)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Battle_Portal, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Dungeon_Battle_Portal, Condition(function Trig_Dungeon_Battle_Portal_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Battle_Portal, function Trig_Dungeon_Battle_Portal_Actions)
endfunction
function Trig_Dungeon_Deadly_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303348) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Deadly_Func002C returns boolean
    if not (udg_DungeonDeadlyCleansing == 0) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Deadly_Func005Func001C returns boolean
    if not (udg_D_DungeonTier == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Deadly_Func005C returns boolean
    if not (udg_D_DungeonTier == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Deadly_Actions
    udg_DungeonDeadlyCleansing = udg_DungeonDeadlyCleansing - 1
    if Trig_Dungeon_Deadly_Func002C() then
        UnitRemoveAbilityBJ(0x41303348, GetTriggerUnit())
    endif
    udg_PointCleansing = GetSpellTargetLoc()
    TriggerSleepAction(0.70)
    if Trig_Dungeon_Deadly_Func005C() then
        udg_D_TextureType = 0x51647272
    else
        if Trig_Dungeon_Deadly_Func005Func001C() then
            udg_D_TextureType = 0x416C7664
        else
            udg_D_TextureType = 0x4762726B
        endif
    endif
    SetTerrainTypeBJ(udg_PointCleansing, udg_D_TextureType, -1, 4, 0)
    RemoveLocation(udg_PointCleansing)
endfunction
function InitTrig_Dungeon_Deadly
    gg_trg_Dungeon_Deadly = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Deadly)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Deadly, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Dungeon_Deadly, Condition(function Trig_Dungeon_Deadly_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Deadly, function Trig_Dungeon_Deadly_Actions)
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003Func004Func001C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003Func004Func003Func001C returns boolean
    if not (GetHeroLevel(udg_Arct) >= 15) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003Func004Func003C returns boolean
    if not (GetRandomInt(1, 10) <= 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003Func004C returns boolean
    if not (udg_IG_ItemRandom != 12) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003Func010C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001Func003C returns boolean
    if not (udg_IG_ItemRandom != 11) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func001C returns boolean
    if not (udg_IG_ItemQuality == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004Func004C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004Func008Func001C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004Func008Func002Func001C returns boolean
    if not (GetHeroLevel(udg_Arct) >= 25) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004Func008Func002C returns boolean
    if not (GetRandomInt(1, 10) <= 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004Func008C returns boolean
    if not (udg_IG_ItemRandom != 8) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001Func004C returns boolean
    if not (udg_IG_ItemRandom != 7) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func001C returns boolean
    if not (udg_IG_ItemQuality == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func004Func003C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func004Func008Func001C returns boolean
    if not (GetRandomInt(1, 10) <= 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func004Func008Func003C returns boolean
    if not (GetRandomInt(1, 10) <= 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func004Func008C returns boolean
    if not (udg_IG_ItemRandom != 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005Func004C returns boolean
    if not (udg_IG_ItemRandom == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Func005C returns boolean
    if not (udg_IG_ItemQuality == 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Generate_Actions
    if Trig_IG_Generate_Func005C() then
        udg_IG_ItemRandom = GetRandomInt(1, 4)
        CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
        if Trig_IG_Generate_Func005Func004C() then
            bj_forLoopBIndex = 1
            bj_forLoopBIndexEnd = 9
            loop
                exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                udg_IG_ItemAtt[GetForLoopIndexB()] = "1"
                bj_forLoopBIndex = bj_forLoopBIndex + 1
            endloop
            udg_IG_ItemAtt[GetRandomInt(1, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
            if Trig_IG_Generate_Func005Func004Func003C() then
                udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
            endif
        else
            bj_forLoopAIndex = 2
            bj_forLoopAIndexEnd = 4
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
            udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
            udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
            if Trig_IG_Generate_Func005Func004Func008C() then
                if Trig_IG_Generate_Func005Func004Func008Func003C() then
                    udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                else
                    udg_IG_ItemAtt[6] = "1"
                endif
            else
                if Trig_IG_Generate_Func005Func004Func008Func001C() then
                    udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                else
                    udg_IG_ItemAtt[6] = "1"
                endif
            endif
        endif
    else
        if Trig_IG_Generate_Func005Func001C() then
            udg_IG_ItemRandom = GetRandomInt(5, 8)
            CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
            if Trig_IG_Generate_Func005Func001Func004C() then
                udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
                udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
                udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
                if Trig_IG_Generate_Func005Func001Func004Func008C() then
                    if Trig_IG_Generate_Func005Func001Func004Func008Func002C() then
                        if Trig_IG_Generate_Func005Func001Func004Func008Func002Func001C() then
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 6))
                        else
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                        endif
                    else
                        udg_IG_ItemAtt[6] = "1"
                    endif
                else
                    if Trig_IG_Generate_Func005Func001Func004Func008Func001C() then
                        udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                    else
                        udg_IG_ItemAtt[6] = "1"
                    endif
                endif
                bj_forLoopAIndex = 2
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_IG_ItemAtt[GetRandomInt(2, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
            else
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 9
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_IG_ItemAtt[GetRandomInt(1, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                udg_IG_ItemAtt[GetRandomInt(5, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                if Trig_IG_Generate_Func005Func001Func004Func004C() then
                    udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
                endif
            endif
        else
            if Trig_IG_Generate_Func005Func001Func001C() then
                udg_IG_ItemRandom = GetRandomInt(9, 12)
                CreateItemLoc(udg_IG_ItemType[udg_IG_ItemRandom], udg_IG_Point)
                if Trig_IG_Generate_Func005Func001Func001Func003C() then
                    udg_IG_RandomNumber = GetRandomInt(2, udg_IG_ItemLVL_Max)
                    udg_IG_ItemAtt[1] = I2S(udg_IG_RandomNumber)
                    udg_IG_ItemAtt[5] = I2S(udg_IG_RandomNumber)
                    if Trig_IG_Generate_Func005Func001Func001Func003Func004C() then
                        if Trig_IG_Generate_Func005Func001Func001Func003Func004Func003C() then
                            if Trig_IG_Generate_Func005Func001Func001Func003Func004Func003Func001C() then
                                udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 6))
                            else
                                udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 4))
                            endif
                        else
                            udg_IG_ItemAtt[6] = "1"
                        endif
                    else
                        if Trig_IG_Generate_Func005Func001Func001Func003Func004Func001C() then
                            udg_IG_ItemAtt[6] = I2S(GetRandomInt(2, 5))
                        else
                            udg_IG_ItemAtt[6] = "1"
                        endif
                    endif
                    bj_forLoopAIndex = 2
                    bj_forLoopAIndexEnd = 4
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_IG_ItemAtt[GetForLoopIndexA()] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    udg_IG_ItemAtt[GetRandomInt(2, 4)] = "1"
                else
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 9
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_IG_ItemAtt[GetForLoopIndexA()] = "1"
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    udg_IG_ItemAtt[GetRandomInt(1, 2)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(3, 4)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(5, 6)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    udg_IG_ItemAtt[GetRandomInt(7, 8)] = I2S(GetRandomInt(2, udg_IG_ItemLVL_Max))
                    if Trig_IG_Generate_Func005Func001Func001Func003Func010C() then
                        udg_IG_ItemAtt[9] = I2S(GetRandomInt(2, 9))
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_IG_Point)
    udg_IG_ItemCode = udg_IG_ItemAtt[1] + udg_IG_ItemAtt[2] + udg_IG_ItemAtt[3] + udg_IG_ItemAtt[4] + udg_IG_ItemAtt[5] + udg_IG_ItemAtt[6] + udg_IG_ItemAtt[7] + udg_IG_ItemAtt[8] + udg_IG_ItemAtt[9]
    SetItemUserData(GetLastCreatedItem(), S2I(udg_IG_ItemCode))
endfunction
function InitTrig_IG_Generate
    gg_trg_IG_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_IG_Generate, function Trig_IG_Generate_Actions)
endfunction
function Trig_IG_Take_Conditions returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_CHARGED) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func002C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func003C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func004C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func005C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func006Func002C returns boolean
    if not (udg_IG_ItemValue[5] == 5) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func006Func003C returns boolean
    if not (udg_IG_ItemValue[5] == 6) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func006Func004C returns boolean
    if not (udg_IG_ItemValue[5] == 9) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func006C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002Func007C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func002C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func003C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func004C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func005C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func006C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func007C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002Func008C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func002C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func003C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func004C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func005C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func006C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func007C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002Func008C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func002C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func006C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func007C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func008C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func009C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func010C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func011C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func012C returns boolean
    if not (udg_IG_ItemValue[7] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func013C returns boolean
    if not (udg_IG_ItemValue[8] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func014Func002Func002C returns boolean
    if udg_IG_ItemValue[9] == 2 then
        return true
    endif
    if udg_IG_ItemValue[9] == 3 then
        return true
    endif
    if udg_IG_ItemValue[9] == 8 then
        return true
    endif
    return false
endfunction
function Trig_IG_Take_Func009Func014Func002C returns boolean
    if not Trig_IG_Take_Func009Func014Func002Func002C() then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009Func014C returns boolean
    if not (udg_IG_ItemValue[9] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Func009C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Take_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    udg_IG_ItemValue[1] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 1, 1))
    udg_IG_ItemValue[2] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 2, 2))
    udg_IG_ItemValue[3] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 3, 3))
    udg_IG_ItemValue[4] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 4, 4))
    udg_IG_ItemValue[5] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 5, 5))
    udg_IG_ItemValue[6] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 6, 6))
    if Trig_IG_Take_Func009C() then
        udg_IG_ItemValue[7] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 7, 7))
        udg_IG_ItemValue[8] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 8, 8))
        udg_IG_ItemValue[9] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 9, 9))
        if Trig_IG_Take_Func009Func006C() then
            ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[1])
        endif
        if Trig_IG_Take_Func009Func007C() then
            ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[2])
        endif
        if Trig_IG_Take_Func009Func008C() then
            ModifyHeroStat(bj_HEROSTAT_INT, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[3])
        endif
        if Trig_IG_Take_Func009Func009C() then
            udg_ChanceBlock = udg_ChanceBlock + I2R(udg_IG_ItemValue[4])
            udg_ChanceBlockBase = udg_ChanceBlockBase + I2R(udg_IG_ItemValue[4])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
        endif
        if Trig_IG_Take_Func009Func010C() then
            udg_ChanceCrit = udg_ChanceCrit + I2R(udg_IG_ItemValue[5])
            udg_ChanceCritBase = udg_ChanceCritBase + I2R(udg_IG_ItemValue[5])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
        endif
        if Trig_IG_Take_Func009Func011C() then
            UnitAddAbilityBJ(udg_IG_ItemAT_HP_T[udg_IG_ItemValue[6]], GetManipulatingUnit())
        endif
        if Trig_IG_Take_Func009Func012C() then
            UnitAddAbilityBJ(udg_IG_ItemAT_MP[udg_IG_ItemValue[7]], GetManipulatingUnit())
        endif
        if Trig_IG_Take_Func009Func013C() then
            UnitAddAbilityBJ(udg_IG_ItemAT_REG[udg_IG_ItemValue[8]], GetManipulatingUnit())
        endif
        if Trig_IG_Take_Func009Func014C() then
            udg_IG_ItemEnchant[2] = udg_IG_ItemValue[9]
            if Trig_IG_Take_Func009Func014Func002C() then
                UnitAddAbilityBJ(0x41303532, udg_Arct)
            else
                UnitAddAbilityBJ(0x41303347, udg_Arct)
            endif
        endif
    else
        if Trig_IG_Take_Func009Func002C() then
            if Trig_IG_Take_Func009Func002Func003C() then
                UnitAddAbilityBJ(udg_IG_ItemAT_ATK_L[udg_IG_ItemValue[1]], GetManipulatingUnit())
            endif
            if Trig_IG_Take_Func009Func002Func004C() then
                udg_ChanceCrit = udg_ChanceCrit + I2R(udg_IG_ItemValue[2])
                udg_ChanceCritBase = udg_ChanceCritBase + I2R(udg_IG_ItemValue[2])
                MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
            endif
            if Trig_IG_Take_Func009Func002Func005C() then
                UnitAddAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
            endif
            if Trig_IG_Take_Func009Func002Func006C() then
                ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[4])
            endif
            if Trig_IG_Take_Func009Func002Func007C() then
                UnitAddAbilityBJ(udg_IG_ItemModelW_L[udg_IG_ItemValue[5]], GetManipulatingUnit())
                udg_CO_LeftWeapon = true
            endif
            if Trig_IG_Take_Func009Func002Func008C() then
                DestroyEffectBJ(udg_IG_ItemEnchantEffect[2])
                AddSpecialEffectTargetUnitBJ("foot,left", GetManipulatingUnit(), udg_IG_ItemEnchantName[udg_IG_ItemValue[6]])
                udg_IG_ItemEnchantEffect[2] = GetLastCreatedEffectBJ()
                udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] + 1
            endif
        else
            if Trig_IG_Take_Func009Func002Func002C() then
                if Trig_IG_Take_Func009Func002Func002Func003C() then
                    UnitAddAbilityBJ(udg_IG_ItemAT_ATK_R[udg_IG_ItemValue[1]], GetManipulatingUnit())
                endif
                if Trig_IG_Take_Func009Func002Func002Func004C() then
                    udg_ChanceCrit = udg_ChanceCrit + I2R(udg_IG_ItemValue[2])
                    udg_ChanceCritBase = udg_ChanceCritBase + I2R(udg_IG_ItemValue[2])
                    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                endif
                if Trig_IG_Take_Func009Func002Func002Func005C() then
                    UnitAddAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
                endif
                if Trig_IG_Take_Func009Func002Func002Func006C() then
                    ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[4])
                endif
                if Trig_IG_Take_Func009Func002Func002Func007C() then
                    UnitAddAbilityBJ(udg_IG_ItemModelW_R[udg_IG_ItemValue[5]], GetManipulatingUnit())
                endif
                if Trig_IG_Take_Func009Func002Func002Func008C() then
                    DestroyEffectBJ(udg_IG_ItemEnchantEffect[1])
                    AddSpecialEffectTargetUnitBJ("weapon", GetManipulatingUnit(), udg_IG_ItemEnchantName[udg_IG_ItemValue[6]])
                    udg_IG_ItemEnchantEffect[1] = GetLastCreatedEffectBJ()
                    udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] + 1
                endif
            else
                if Trig_IG_Take_Func009Func002Func002Func002C() then
                    if Trig_IG_Take_Func009Func002Func002Func002Func002C() then
                        UnitAddAbilityBJ(udg_IG_ItemAT_DEF[udg_IG_ItemValue[1]], GetManipulatingUnit())
                    endif
                    if Trig_IG_Take_Func009Func002Func002Func002Func003C() then
                        udg_ChanceBlock = udg_ChanceBlock + I2R(udg_IG_ItemValue[2])
                        udg_ChanceBlockBase = udg_ChanceBlockBase + I2R(udg_IG_ItemValue[2])
                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
                    endif
                    if Trig_IG_Take_Func009Func002Func002Func002Func004C() then
                        UnitAddAbilityBJ(udg_IG_ItemAT_HP_A[udg_IG_ItemValue[3]], GetManipulatingUnit())
                    endif
                    if Trig_IG_Take_Func009Func002Func002Func002Func005C() then
                        ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_ADD, udg_IG_ItemValue[4])
                    endif
                    if Trig_IG_Take_Func009Func002Func002Func002Func006C() then
                        UnitAddAbilityBJ(udg_IG_ItemModelA[udg_IG_ItemValue[5]], GetManipulatingUnit())
                        if Trig_IG_Take_Func009Func002Func002Func002Func006Func002C() then
                            UnitAddAbilityBJ(0x41303354, udg_Arct)
                            udg_IG_ItemEffect_Helmet = 0x41303354
                        endif
                        if Trig_IG_Take_Func009Func002Func002Func002Func006Func003C() then
                            UnitAddAbilityBJ(0x4130334F, udg_Arct)
                            udg_IG_ItemEffect_Helmet = 0x4130334F
                        endif
                        if Trig_IG_Take_Func009Func002Func002Func002Func006Func004C() then
                            UnitAddAbilityBJ(0x41303351, udg_Arct)
                            udg_IG_ItemEffect_Helmet = 0x41303351
                            UnitAddAbilityBJ(0x41303353, udg_Arct)
                            udg_IG_ItemEffect_Pauldrons = 0x41303353
                        endif
                    endif
                    if Trig_IG_Take_Func009Func002Func002Func002Func007C() then
                        udg_IG_ItemEnchant[1] = udg_IG_ItemValue[6]
                        UnitAddAbilityBJ(0x4130334D, udg_Arct)
                    endif
                endif
            endif
        endif
    endif
    udg_IG_InfoItem = GetManipulatedItem()
    udg_IG_InfoBool = true
    TriggerExecute(gg_trg_IG_Text)
endfunction
function InitTrig_IG_Take
    gg_trg_IG_Take = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_IG_Take, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddCondition(gg_trg_IG_Take, Condition(function Trig_IG_Take_Conditions))
    TriggerAddAction(gg_trg_IG_Take, function Trig_IG_Take_Actions)
endfunction
function Trig_IG_Drop_Conditions returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_CHARGED) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func002C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func003C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func004C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func005C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func006C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001Func007C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func001C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func003C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func004C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func005C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func006C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func007C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001Func008C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func001C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func003C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func004C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func005C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func006C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func007C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001Func008C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func001C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func005C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func006C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func007C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func008C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func009C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func010C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func011C returns boolean
    if not (udg_IG_ItemValue[7] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func012C returns boolean
    if not (udg_IG_ItemValue[8] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008Func013C returns boolean
    if not (udg_IG_ItemValue[9] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Func008C returns boolean
    if not (GetItemLevel(GetManipulatedItem()) == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Drop_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    udg_IG_ItemValue[1] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 1, 1))
    udg_IG_ItemValue[2] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 2, 2))
    udg_IG_ItemValue[3] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 3, 3))
    udg_IG_ItemValue[4] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 4, 4))
    udg_IG_ItemValue[5] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 5, 5))
    udg_IG_ItemValue[6] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 6, 6))
    if Trig_IG_Drop_Func008C() then
        udg_IG_ItemValue[7] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 7, 7))
        udg_IG_ItemValue[8] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 8, 8))
        udg_IG_ItemValue[9] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 9, 9))
        if Trig_IG_Drop_Func008Func005C() then
            ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[1])
        endif
        if Trig_IG_Drop_Func008Func006C() then
            ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[2])
        endif
        if Trig_IG_Drop_Func008Func007C() then
            ModifyHeroStat(bj_HEROSTAT_INT, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[3])
        endif
        if Trig_IG_Drop_Func008Func008C() then
            udg_ChanceBlock = udg_ChanceBlock - I2R(udg_IG_ItemValue[4])
            udg_ChanceBlockBase = udg_ChanceBlockBase - I2R(udg_IG_ItemValue[4])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
        endif
        if Trig_IG_Drop_Func008Func009C() then
            udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[5])
            udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[5])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
        endif
        if Trig_IG_Drop_Func008Func010C() then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_HP_T[udg_IG_ItemValue[6]], GetManipulatingUnit())
        endif
        if Trig_IG_Drop_Func008Func011C() then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_MP[udg_IG_ItemValue[7]], GetManipulatingUnit())
        endif
        if Trig_IG_Drop_Func008Func012C() then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_REG[udg_IG_ItemValue[8]], GetManipulatingUnit())
        endif
        if Trig_IG_Drop_Func008Func013C() then
            udg_IG_ItemEnchant[2] = 0
            UnitRemoveAbilityBJ(0x41303532, udg_Arct)
            UnitRemoveAbilityBJ(0x41303347, udg_Arct)
        endif
    else
        if Trig_IG_Drop_Func008Func001C() then
            if Trig_IG_Drop_Func008Func001Func003C() then
                UnitRemoveAbilityBJ(udg_IG_ItemAT_ATK_L[udg_IG_ItemValue[1]], GetManipulatingUnit())
            endif
            if Trig_IG_Drop_Func008Func001Func004C() then
                udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[2])
                udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[2])
                MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
            endif
            if Trig_IG_Drop_Func008Func001Func005C() then
                UnitRemoveAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
            endif
            if Trig_IG_Drop_Func008Func001Func006C() then
                ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
            endif
            if Trig_IG_Drop_Func008Func001Func007C() then
                UnitRemoveAbilityBJ(udg_IG_ItemModelW_L[udg_IG_ItemValue[5]], GetManipulatingUnit())
                udg_CO_LeftWeapon = false
            endif
            if Trig_IG_Drop_Func008Func001Func008C() then
                DestroyEffectBJ(udg_IG_ItemEnchantEffect[2])
                udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] - 1
            endif
        else
            if Trig_IG_Drop_Func008Func001Func001C() then
                if Trig_IG_Drop_Func008Func001Func001Func003C() then
                    UnitRemoveAbilityBJ(udg_IG_ItemAT_ATK_R[udg_IG_ItemValue[1]], GetManipulatingUnit())
                endif
                if Trig_IG_Drop_Func008Func001Func001Func004C() then
                    udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[2])
                    udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[2])
                    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                endif
                if Trig_IG_Drop_Func008Func001Func001Func005C() then
                    UnitRemoveAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
                endif
                if Trig_IG_Drop_Func008Func001Func001Func006C() then
                    ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
                endif
                if Trig_IG_Drop_Func008Func001Func001Func007C() then
                    UnitRemoveAbilityBJ(udg_IG_ItemModelW_R[udg_IG_ItemValue[5]], GetManipulatingUnit())
                endif
                if Trig_IG_Drop_Func008Func001Func001Func008C() then
                    DestroyEffectBJ(udg_IG_ItemEnchantEffect[1])
                    udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] - 1
                endif
            else
                if Trig_IG_Drop_Func008Func001Func001Func001C() then
                    if Trig_IG_Drop_Func008Func001Func001Func001Func002C() then
                        UnitRemoveAbilityBJ(udg_IG_ItemAT_DEF[udg_IG_ItemValue[1]], GetManipulatingUnit())
                    endif
                    if Trig_IG_Drop_Func008Func001Func001Func001Func003C() then
                        udg_ChanceBlock = udg_ChanceBlock - I2R(udg_IG_ItemValue[2])
                        udg_ChanceBlockBase = udg_ChanceBlockBase - I2R(udg_IG_ItemValue[2])
                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
                    endif
                    if Trig_IG_Drop_Func008Func001Func001Func001Func004C() then
                        UnitRemoveAbilityBJ(udg_IG_ItemAT_HP_A[udg_IG_ItemValue[3]], udg_Arct)
                    endif
                    if Trig_IG_Drop_Func008Func001Func001Func001Func005C() then
                        ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
                    endif
                    if Trig_IG_Drop_Func008Func001Func001Func001Func006C() then
                        UnitRemoveAbilityBJ(udg_IG_ItemModelA[udg_IG_ItemValue[5]], udg_Arct)
                        UnitRemoveAbilityBJ(udg_IG_ItemEffect_Helmet, udg_Arct)
                        UnitRemoveAbilityBJ(udg_IG_ItemEffect_Pauldrons, udg_Arct)
                    endif
                    if Trig_IG_Drop_Func008Func001Func001Func001Func007C() then
                        udg_IG_ItemEnchant[1] = 0
                        UnitRemoveAbilityBJ(0x4130334D, udg_Arct)
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_IG_Drop
    gg_trg_IG_Drop = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_IG_Drop, gg_unit_H000_0004, EVENT_UNIT_DROP_ITEM)
    TriggerAddCondition(gg_trg_IG_Drop, Condition(function Trig_IG_Drop_Conditions))
    TriggerAddAction(gg_trg_IG_Drop, function Trig_IG_Drop_Actions)
endfunction
function Trig_IG_Text_Conditions returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_CHARGED) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func001C returns boolean
    if not (not udg_IG_InfoBool) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func002C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func003C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func004C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func005C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func006Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 5) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func006Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func006Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func006Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001Func006C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func001C returns boolean
    if not (GetItemLevel(udg_IG_InfoItem) == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func002C returns boolean
    if GetItemLevel(udg_IG_InfoItem) == 1 then
        return true
    endif
    if GetItemLevel(udg_IG_InfoItem) == 2 then
        return true
    endif
    return false
endfunction
function Trig_IG_Text_Func008Func001Func003C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func004C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func005C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func006C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func007Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 6) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func007Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 5) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func007Func001Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func007Func001C returns boolean
    if not (udg_IG_ItemValue[6] == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001Func007C returns boolean
    if not (udg_IG_ItemValue[6] == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func001C returns boolean
    if not Trig_IG_Text_Func008Func001Func002C() then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func006C returns boolean
    if not (udg_IG_ItemValue[1] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func007C returns boolean
    if not (udg_IG_ItemValue[2] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func008C returns boolean
    if not (udg_IG_ItemValue[3] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func009C returns boolean
    if not (udg_IG_ItemValue[4] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func010C returns boolean
    if not (udg_IG_ItemValue[5] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func011C returns boolean
    if not (udg_IG_ItemValue[6] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func012C returns boolean
    if not (udg_IG_ItemValue[7] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func013C returns boolean
    if not (udg_IG_ItemValue[8] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 9) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 8) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 7) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 6) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 5) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 3) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014Func001C returns boolean
    if not (udg_IG_ItemValue[9] == 2) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008Func014C returns boolean
    if not (udg_IG_ItemValue[9] > 1) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Func008C returns boolean
    if not (GetItemLevel(udg_IG_InfoItem) == 4) then
        return false
    endif
    return true
endfunction
function Trig_IG_Text_Actions
    if Trig_IG_Text_Func001C() then
        udg_IG_InfoItem = GetManipulatedItem()
    else
        udg_IG_InfoBool = false
    endif
    ClearTextMessagesBJ(GetPlayersAll())
    udg_IG_ItemValue[1] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 1, 1))
    udg_IG_ItemValue[2] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 2, 2))
    udg_IG_ItemValue[3] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 3, 3))
    udg_IG_ItemValue[4] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 4, 4))
    udg_IG_ItemValue[6] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 6, 6))
    if Trig_IG_Text_Func008C() then
        udg_IG_ItemValue[5] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 5, 5))
        udg_IG_ItemValue[7] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 7, 7))
        udg_IG_ItemValue[8] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 8, 8))
        udg_IG_ItemValue[9] = S2I(SubStringBJ(I2S(GetItemUserData(udg_IG_InfoItem)), 9, 9))
        if Trig_IG_Text_Func008Func006C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Стойкость +" + I2S(udg_IG_ItemValue[1]))
        endif
        if Trig_IG_Text_Func008Func007C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Ловкость +" + I2S(udg_IG_ItemValue[2]))
        endif
        if Trig_IG_Text_Func008Func008C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Мудрость +" + I2S(udg_IG_ItemValue[3]))
        endif
        if Trig_IG_Text_Func008Func009C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Шанс блока +" + (I2S(udg_IG_ItemValue[4]) + "%"))
        endif
        if Trig_IG_Text_Func008Func010C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Шанс разгрома +" + (I2S(udg_IG_ItemValue[5]) + "%"))
        endif
        if Trig_IG_Text_Func008Func011C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Здоровье +" + I2S(udg_IG_ItemValue[6] * 30))
        endif
        if Trig_IG_Text_Func008Func012C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Энергия +" + I2S(udg_IG_ItemValue[7] * 10))
        endif
        if Trig_IG_Text_Func008Func013C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Регенерация здоровья +" + I2S(udg_IG_ItemValue[8]))
        endif
        if Trig_IG_Text_Func008Func014C() then
            if Trig_IG_Text_Func008Func014Func001C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6758")
            else
                if Trig_IG_Text_Func008Func014Func001Func001C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6765")
                else
                    if Trig_IG_Text_Func008Func014Func001Func001Func001C() then
                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6783")
                    else
                        if Trig_IG_Text_Func008Func014Func001Func001Func001Func001C() then
                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6784")
                        else
                            if Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001C() then
                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6785")
                            else
                                if Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001C() then
                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6786")
                                else
                                    if Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001Func001C() then
                                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6787")
                                    else
                                        if Trig_IG_Text_Func008Func014Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6788")
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    else
        if Trig_IG_Text_Func008Func001C() then
            if Trig_IG_Text_Func008Func001Func003C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Атака +" + I2S(udg_IG_ItemValue[1] * 2))
            endif
            if Trig_IG_Text_Func008Func001Func004C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Шанс разгрома +" + (I2S(udg_IG_ItemValue[2]) + "%"))
            endif
            if Trig_IG_Text_Func008Func001Func005C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Скорость атаки +" + (I2S(udg_IG_ItemValue[3] * 3) + "%"))
            endif
            if Trig_IG_Text_Func008Func001Func006C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Ловкость +" + I2S(udg_IG_ItemValue[4]))
            endif
            if Trig_IG_Text_Func008Func001Func007C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5180")
            else
                if Trig_IG_Text_Func008Func001Func007Func001C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5181")
                else
                    if Trig_IG_Text_Func008Func001Func007Func001Func001C() then
                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5185")
                    else
                        if Trig_IG_Text_Func008Func001Func007Func001Func001Func001C() then
                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5182")
                        else
                            if Trig_IG_Text_Func008Func001Func007Func001Func001Func001Func001C() then
                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5184")
                            endif
                        endif
                    endif
                endif
            endif
        else
            if Trig_IG_Text_Func008Func001Func001C() then
                if Trig_IG_Text_Func008Func001Func001Func002C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Броня +" + I2S(udg_IG_ItemValue[1] * 2))
                endif
                if Trig_IG_Text_Func008Func001Func001Func003C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Шанс блока +" + (I2S(udg_IG_ItemValue[2]) + "%"))
                endif
                if Trig_IG_Text_Func008Func001Func001Func004C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Здоровье +" + I2S(udg_IG_ItemValue[3] * 30))
                endif
                if Trig_IG_Text_Func008Func001Func001Func005C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "Стойкость +" + I2S(udg_IG_ItemValue[4]))
                endif
                if Trig_IG_Text_Func008Func001Func001Func006C() then
                    if Trig_IG_Text_Func008Func001Func001Func006Func001C() then
                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6745")
                    else
                        if Trig_IG_Text_Func008Func001Func001Func006Func001Func001C() then
                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6752")
                        else
                            if Trig_IG_Text_Func008Func001Func001Func006Func001Func001Func001C() then
                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6753")
                            else
                                if Trig_IG_Text_Func008Func001Func001Func006Func001Func001Func001Func001C() then
                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6764")
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_IG_Text
    gg_trg_IG_Text = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_IG_Text, gg_unit_H000_0004, EVENT_UNIT_USE_ITEM)
    TriggerAddCondition(gg_trg_IG_Text, Condition(function Trig_IG_Text_Conditions))
    TriggerAddAction(gg_trg_IG_Text, function Trig_IG_Text_Actions)
endfunction
function Trig_Core_Select_Conditions returns boolean
    if not (GetTriggerUnit() == gg_unit_h00F_0003) then
        return false
    endif
    return true
endfunction
function Trig_Core_Select_Func009Func001C returns boolean
    if not (udg_CC_Ingredient[GetForLoopIndexA()] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Core_Select_Actions
    UnitRemoveAbilityBJ(0x4130344A, GetTriggerUnit())
    UnitRemoveAbilityBJ(0x41303449, GetTriggerUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromAllStock(udg_CC_IngredientItem[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_CC_Ingredient[GetForLoopIndexA()] + udg_CC_IngredientAdded[GetForLoopIndexA()]
        udg_CC_IngredientAdded[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(GetPlayersAll())
    UnitAddAbilityBJ(0x4130344A, GetTriggerUnit())
    UnitAddAbilityBJ(0x41303449, GetTriggerUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 10
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if Trig_Core_Select_Func009Func001C() then
            AddItemToStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003, udg_CC_Ingredient[GetForLoopIndexA()], udg_CC_Ingredient[GetForLoopIndexA()])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction
function InitTrig_Core_Select
    gg_trg_Core_Select = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Core_Select, Player(0), true)
    TriggerAddCondition(gg_trg_Core_Select, Condition(function Trig_Core_Select_Conditions))
    TriggerAddAction(gg_trg_Core_Select, function Trig_Core_Select_Actions)
endfunction
function Trig_Core_Secret_Select_Conditions returns boolean
    if not IsUnitInGroup(GetTriggerUnit(), udg_SecretGroup) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01G_0027) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01F_0026) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01E_0025) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01D_0024) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01C_0023) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01B_0022) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h01A_0021) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h019_0020) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h018_0019) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h017_0018) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h016_0017) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h015_0016) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00U_0015) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h003_0014) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h002_0010) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h010_0008) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h011_0009) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00Z_0007) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00H_0002) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Func003C returns boolean
    if not (GetTriggerUnit() == gg_unit_h00Y_0005) then
        return false
    endif
    return true
endfunction
function Trig_Core_Secret_Select_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    if Trig_Core_Secret_Select_Func003C() then
        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5910")
    else
        if Trig_Core_Secret_Select_Func003Func001C() then
            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5350")
        else
            if Trig_Core_Secret_Select_Func003Func001Func001C() then
                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5911")
            else
                if Trig_Core_Secret_Select_Func003Func001Func001Func001C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5912")
                else
                    if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001C() then
                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5913")
                    else
                        if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001C() then
                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5914")
                        else
                            if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001C() then
                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5915")
                            else
                                if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001C() then
                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5916")
                                else
                                    if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5917")
                                    else
                                        if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5918")
                                        else
                                            if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5919")
                                            else
                                                if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5920")
                                                else
                                                    if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5922")
                                                    else
                                                        if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5923")
                                                        else
                                                            if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5924")
                                                            else
                                                                if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5925")
                                                                else
                                                                    if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5926")
                                                                    else
                                                                        if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                            DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5927")
                                                                        else
                                                                            if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                                DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5928")
                                                                            else
                                                                                if Trig_Core_Secret_Select_Func003Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                                    DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_5929")
                                                                                endif
                                                                            endif
                                                                        endif
                                                                    endif
                                                                endif
                                                            endif
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Core_Secret_Select
    gg_trg_Core_Secret_Select = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Core_Secret_Select, Player(0), true)
    TriggerAddCondition(gg_trg_Core_Secret_Select, Condition(function Trig_Core_Secret_Select_Conditions))
    TriggerAddAction(gg_trg_Core_Secret_Select, function Trig_Core_Secret_Select_Actions)
endfunction
function Trig_Core_Put_Ingredient_Conditions returns boolean
    if not (GetItemType(GetSoldItem()) == ITEM_TYPE_CAMPAIGN) then
        return false
    endif
    return true
endfunction
function Trig_Core_Put_Ingredient_Func005Func002C returns boolean
    if not (udg_CC_Ingredient[GetForLoopIndexA()] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Core_Put_Ingredient_Func007Func001C returns boolean
    if not (udg_CC_IngredientAdded[GetForLoopIndexA()] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Core_Put_Ingredient_Actions
    udg_CC_ItemLevel = GetItemLevel(GetSoldItem())
    udg_CC_Ingredient[udg_CC_ItemLevel] = udg_CC_Ingredient[udg_CC_ItemLevel] - 1
    udg_CC_IngredientAdded[udg_CC_ItemLevel] = udg_CC_IngredientAdded[udg_CC_ItemLevel] + 1
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003)
        if Trig_Core_Put_Ingredient_Func005Func002C() then
            AddItemToStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003, udg_CC_Ingredient[GetForLoopIndexA()], udg_CC_Ingredient[GetForLoopIndexA()])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(GetPlayersAll())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if Trig_Core_Put_Ingredient_Func007Func001C() then
            DisplayTimedTextToForce(GetPlayersAll(), 999.00, udg_CC_IngredientName[GetForLoopIndexA()] + (": " + I2S(udg_CC_IngredientAdded[GetForLoopIndexA()])))
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    RemoveItem(GetSoldItem())
endfunction
function InitTrig_Core_Put_Ingredient
    gg_trg_Core_Put_Ingredient = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Core_Put_Ingredient, gg_unit_h00F_0003, EVENT_UNIT_SELL_ITEM)
    TriggerAddCondition(gg_trg_Core_Put_Ingredient, Condition(function Trig_Core_Put_Ingredient_Conditions))
    TriggerAddAction(gg_trg_Core_Put_Ingredient, function Trig_Core_Put_Ingredient_Actions)
endfunction
function Trig_Core_Recycle_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x4130344A) then
        return false
    endif
    return true
endfunction
function Trig_Core_Recycle_Func003Func002C returns boolean
    if not (udg_CC_Ingredient[GetForLoopIndexA()] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Core_Recycle_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_CC_Ingredient[GetForLoopIndexA()] + udg_CC_IngredientAdded[GetForLoopIndexA()]
        udg_CC_IngredientAdded[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003)
        if Trig_Core_Recycle_Func003Func002C() then
            AddItemToStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003, udg_CC_Ingredient[GetForLoopIndexA()], udg_CC_Ingredient[GetForLoopIndexA()])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction
function InitTrig_Core_Recycle
    gg_trg_Core_Recycle = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Core_Recycle, gg_unit_h00F_0003, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Core_Recycle, Condition(function Trig_Core_Recycle_Conditions))
    TriggerAddAction(gg_trg_Core_Recycle, function Trig_Core_Recycle_Actions)
endfunction
function Trig_Core_Create_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303449) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[1] == 2) then
        return false
    endif
    if not (udg_CC_IngredientAdded[2] == 2) then
        return false
    endif
    if not (udg_CC_IngredientAdded[3] == 2) then
        return false
    endif
    if not (udg_CC_IngredientAdded[4] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[4] == 6) then
        return false
    endif
    if not (udg_CC_IngredientAdded[7] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[8] == 3) then
        return false
    endif
    if not (udg_CC_IngredientAdded[9] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[6] == 7) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[1] == 5) then
        return false
    endif
    if not (udg_CC_IngredientAdded[5] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[6] == 6) then
        return false
    endif
    if not (udg_CC_IngredientAdded[7] == 6) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[5] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[4] == 10) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[7] == 3) then
        return false
    endif
    if not (udg_CC_IngredientAdded[8] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[3] == 2) then
        return false
    endif
    if not (udg_CC_IngredientAdded[7] == 6) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[4] == 8) then
        return false
    endif
    if not (udg_CC_IngredientAdded[6] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001C returns boolean
    if not (udg_CC_IngredientAdded[8] == 4) then
        return false
    endif
    if not (udg_CC_IngredientAdded[9] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001C returns boolean
    if not (udg_CC_IngredientAdded[2] == 5) then
        return false
    endif
    if not (udg_CC_IngredientAdded[3] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005C returns boolean
    if not (udg_CC_IngredientAdded[4] == 10) then
        return false
    endif
    if not (udg_CC_IngredientAdded[5] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003Func003C returns boolean
    if not (udg_CC_IngredientAdded[3] == 3) then
        return false
    endif
    if not (udg_CC_IngredientAdded[4] == 8) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001Func003C returns boolean
    if not (udg_CC_IngredientAdded[2] == 4) then
        return false
    endif
    if not (udg_CC_IngredientAdded[3] == 4) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003Func001C returns boolean
    if not (udg_CC_IngredientAdded[1] == 1) then
        return false
    endif
    if not (udg_CC_IngredientAdded[3] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003Func003C returns boolean
    if not (udg_CC_IngredientAdded[1] == 5) then
        return false
    endif
    if not (udg_CC_IngredientAdded[2] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002Func003C returns boolean
    if not (udg_CC_IngredientAdded[1] == 3) then
        return false
    endif
    if not (udg_CC_IngredientAdded[2] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func002C returns boolean
    if not (udg_CC_IngredientAdded[1] == 3) then
        return false
    endif
    if not (udg_CC_IngredientAdded[2] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Func004C returns boolean
    if not (not udg_CC_SecretUnlocked[udg_CC_SecretNumber]) then
        return false
    endif
    return true
endfunction
function Trig_Core_Create_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    if Trig_Core_Create_Func002C() then
        ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
        udg_CC_SecretNumber = GetUnitUserData(gg_unit_h00Y_0005)
    else
        if Trig_Core_Create_Func002Func003C() then
            ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
            udg_CC_SecretNumber = GetUnitUserData(gg_unit_h00H_0002)
        else
            if Trig_Core_Create_Func002Func003Func003C() then
                ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                udg_CC_SecretNumber = GetUnitUserData(gg_unit_h00Z_0007)
            else
                if Trig_Core_Create_Func002Func003Func003Func001C() then
                    ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                    udg_CC_SecretNumber = GetUnitUserData(gg_unit_h011_0009)
                else
                    if Trig_Core_Create_Func002Func003Func003Func001Func003C() then
                        ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                        udg_CC_SecretNumber = GetUnitUserData(gg_unit_h010_0008)
                    else
                        if Trig_Core_Create_Func002Func003Func003Func001Func003Func003C() then
                            ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                            udg_CC_SecretNumber = GetUnitUserData(gg_unit_h002_0010)
                        else
                            if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005C() then
                                ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                udg_CC_SecretNumber = GetUnitUserData(gg_unit_h003_0014)
                            else
                                if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001C() then
                                    ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                    udg_CC_SecretNumber = GetUnitUserData(gg_unit_h00U_0015)
                                else
                                    if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001C() then
                                        ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                        udg_CC_SecretNumber = GetUnitUserData(gg_unit_h015_0016)
                                    else
                                        if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001C() then
                                            ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                            udg_CC_SecretNumber = GetUnitUserData(gg_unit_h016_0017)
                                        else
                                            if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001C() then
                                                ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                udg_CC_SecretNumber = GetUnitUserData(gg_unit_h017_0018)
                                            else
                                                if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001C() then
                                                    ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                    udg_CC_SecretNumber = GetUnitUserData(gg_unit_h018_0019)
                                                else
                                                    if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001C() then
                                                        ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                        udg_CC_SecretNumber = GetUnitUserData(gg_unit_h019_0020)
                                                    else
                                                        if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001C() then
                                                            ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                            udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01A_0021)
                                                        else
                                                            if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01B_0022)
                                                            else
                                                                if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                    ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                    udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01C_0023)
                                                                else
                                                                    if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                        ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                        udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01D_0024)
                                                                    else
                                                                        if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                            ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                            udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01E_0025)
                                                                        else
                                                                            if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                                ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                                udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01F_0026)
                                                                            else
                                                                                if Trig_Core_Create_Func002Func003Func003Func001Func003Func003Func005Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                                                    ConditionalTriggerExecute(gg_trg_Core_Start_Timer)
                                                                                    udg_CC_SecretNumber = GetUnitUserData(gg_unit_h01G_0027)
                                                                                else
                                                                                    CreateTextTagUnitBJ("TRIGSTR_6047", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                                                                                    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                                                                                    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                                                                                    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
                                                                                    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
                                                                                endif
                                                                            endif
                                                                        endif
                                                                    endif
                                                                endif
                                                            endif
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_IngredientAdded[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_Core_Create_Func004C() then
        udg_CC_SecretUnlocked[udg_CC_SecretNumber] = true
        ShowUnitShow(udg_CC_SecretUnit[udg_CC_SecretNumber])
    endif
endfunction
function InitTrig_Core_Create
    gg_trg_Core_Create = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Core_Create, gg_unit_h00F_0003, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Core_Create, Condition(function Trig_Core_Create_Conditions))
    TriggerAddAction(gg_trg_Core_Create, function Trig_Core_Create_Actions)
endfunction
function Trig_Core_Start_Timer_Actions
    ShowUnitHide(gg_unit_h00F_0003)
    StartTimerBJ(udg_CC_Timer, false, 3.00)
    udg_Point = GetUnitLoc(gg_unit_h00F_0003)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\CoreCraft.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\LaserStrike.mdx")
    udg_CC_Effect = GetLastCreatedEffectBJ()
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Core_Start_Timer
    gg_trg_Core_Start_Timer = CreateTrigger()
    TriggerAddAction(gg_trg_Core_Start_Timer, function Trig_Core_Start_Timer_Actions)
endfunction
function Trig_Core_Timer_Func010C returns boolean
    if not (udg_CC_SecretNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Core_Timer_Func011C returns boolean
    if not (udg_CC_SecretNumber == 12) then
        return false
    endif
    return true
endfunction
function Trig_Core_Timer_Func012C returns boolean
    if not (udg_CC_SecretNumber == 16) then
        return false
    endif
    return true
endfunction
function Trig_Core_Timer_Actions
    udg_ART[udg_CC_SecretNumber] = udg_ART[udg_CC_SecretNumber] + 1
    udg_QG_Count[8] = udg_QG_Count[8] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    DestroyTextTagBJ(udg_CC_SecretLevel[udg_CC_SecretNumber])
    udg_Point = GetUnitLoc(udg_CC_SecretUnit[udg_CC_SecretNumber])
    CreateTextTagLocBJ(I2S(udg_ART[udg_CC_SecretNumber]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[udg_CC_SecretNumber]) + 40.00, 10, 100, 100, 100, 0)
    RemoveLocation(udg_Point)
    udg_CC_SecretLevel[udg_CC_SecretNumber] = GetLastCreatedTextTag()
    if Trig_Core_Timer_Func010C() then
        udg_ChanceCrit = udg_ChanceCrit + 1
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    endif
    if Trig_Core_Timer_Func011C() then
        udg_ChanceBlock = udg_ChanceBlock + 1
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
    endif
    if Trig_Core_Timer_Func012C() then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
    endif
    ShowUnitShow(gg_unit_h00F_0003)
    DestroyEffectBJ(udg_CC_Effect)
    udg_Point = GetRectCenter(gg_rct_Core_Create)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    udg_AutosaveBool = true
endfunction
function InitTrig_Core_Timer
    gg_trg_Core_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Core_Timer, udg_CC_Timer)
    TriggerAddAction(gg_trg_Core_Timer, function Trig_Core_Timer_Actions)
endfunction
function Trig_Core_Item_Pickup_Func001C returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_CAMPAIGN) then
        return false
    endif
    return true
endfunction
function Trig_Core_Item_Pickup_Func002C returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_PURCHASABLE) then
        return false
    endif
    return true
endfunction
function Trig_Core_Item_Pickup_Actions
    if Trig_Core_Item_Pickup_Func001C() then
        udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] = udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] + 1
        RemoveItem(GetManipulatedItem())
    endif
    if Trig_Core_Item_Pickup_Func002C() then
        ShowUnitShow(udg_CC_SecretUnit[GetItemLevel(GetManipulatedItem())])
        udg_CC_SecretUnlocked[GetItemLevel(GetManipulatedItem())] = true
        RemoveItem(GetManipulatedItem())
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        AddSpecialEffectTargetUnitBJ("overhead", gg_unit_H000_0004, "war3mapImported\\SoundEffect3.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        CreateTextTagUnitBJ("TRIGSTR_6197", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
    endif
endfunction
function InitTrig_Core_Item_Pickup
    gg_trg_Core_Item_Pickup = CreateTrigger()
    DisableTrigger(gg_trg_Core_Item_Pickup)
    TriggerRegisterUnitEvent(gg_trg_Core_Item_Pickup, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddAction(gg_trg_Core_Item_Pickup, function Trig_Core_Item_Pickup_Actions)
endfunction
function Trig_Talent_Kill_Func001C returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(11)) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x68303039) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x68303133) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x68303134) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x7567686F) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x6F737031) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x6E303039) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Kill_Conditions returns boolean
    if not Trig_Talent_Kill_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Talent_Kill_Func002C returns boolean
    if not (udg_ART[4] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Kill_Func003Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 3 * udg_ART[5]) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Kill_Func003C returns boolean
    if not (udg_ART[5] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Kill_Actions
    if Trig_Talent_Kill_Func002C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * (2.00 * I2R(udg_ART[4]))
        udg_AbilityPower = udg_AbilityPower / 100.00
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    endif
    if Trig_Talent_Kill_Func003C() then
        if Trig_Talent_Kill_Func003Func001C() then
            udg_AS_SeriesNumber = GetRandomInt(1, 4)
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
    endif
endfunction
function InitTrig_Talent_Kill
    gg_trg_Talent_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Talent_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Talent_Kill, Condition(function Trig_Talent_Kill_Conditions))
    TriggerAddAction(gg_trg_Talent_Kill, function Trig_Talent_Kill_Actions)
endfunction
function Trig_Talent_Periodic_Func001Func001Func002C returns boolean
    if not (udg_ARTInteger[1] == 10) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func001Func001C returns boolean
    if not udg_Combat then
        return false
    endif
    if not (not udg_Artefactorium) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func001C returns boolean
    if not (udg_ART[2] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func002Func001Func011Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    if not IsUnitAliveBJ(GetEnumUnit()) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func002Func001Func011A
    if Trig_Talent_Periodic_Func002Func001Func011Func001C() then
        udg_Point = GetUnitLoc(GetEnumUnit())
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Blue Lightning.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    endif
endfunction
function Trig_Talent_Periodic_Func002Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 5) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func002C returns boolean
    if not (udg_ART[8] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func003Func001Func002C returns boolean
    if not (udg_ARTInteger[2] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func003Func001C returns boolean
    if not udg_Combat then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func003C returns boolean
    if not (udg_ART[9] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func004Func003Func001C returns boolean
    if not (udg_ARTInteger[4] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func004Func003C returns boolean
    if not (udg_AbilityPower > GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct)) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Func004C returns boolean
    if not (udg_ART[14] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Talent_Periodic_Actions
    if Trig_Talent_Periodic_Func001C() then
        if Trig_Talent_Periodic_Func001Func001C() then
            udg_ARTInteger[1] = udg_ARTInteger[1] + 1
            if Trig_Talent_Periodic_Func001Func001Func002C() then
                udg_ARTInteger[1] = 0
                udg_RandomNumber = udg_ART[GetUnitUserData(gg_unit_h00H_0002)] + 1
                udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                EnableTrigger(gg_trg_Orbs_Spawn)
            endif
        endif
    endif
    if Trig_Talent_Periodic_Func002C() then
        if Trig_Talent_Periodic_Func002Func001C() then
            udg_AbilityPower = I2R(udg_ART[8]) * 50.00
            udg_Point = GetUnitLoc(udg_Arct)
            udg_UnitGroup = GetUnitsInRangeOfLocAll(500.00, udg_Point)
            RemoveLocation(udg_Point)
            udg_UnitGroupPlayer = GetUnitsOfPlayerAll(Player(0))
            GroupRemoveGroup(udg_UnitGroupPlayer, udg_UnitGroup)
            DestroyGroup(udg_UnitGroupPlayer)
            udg_UnitGroupPlayer = GetUnitsOfPlayerAll(Player(1))
            GroupRemoveGroup(udg_UnitGroupPlayer, udg_UnitGroup)
            DestroyGroup(udg_UnitGroupPlayer)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Talent_Periodic_Func002Func001Func011A)
            DestroyGroup(udg_UnitGroup)
        endif
    endif
    if Trig_Talent_Periodic_Func003C() then
        if Trig_Talent_Periodic_Func003Func001C() then
            udg_ARTInteger[2] = udg_ARTInteger[2] + 1
            if Trig_Talent_Periodic_Func003Func001Func002C() then
                udg_ARTInteger[2] = 0
                udg_CO_Combo = udg_CO_Combo + 1 * udg_ART[9]
                LeaderboardSetLabelBJ(udg_CO_ComboBoard, "Серия ударов: " + I2S(udg_CO_Combo))
            endif
        endif
    endif
    if Trig_Talent_Periodic_Func004C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00
        udg_AbilityPower = udg_AbilityPower / 100.00
        if Trig_Talent_Periodic_Func004Func003C() then
            if Trig_Talent_Periodic_Func004Func003Func001C() then
                udg_ARTInteger[4] = 1
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + 100.00 * I2R(udg_ART[14]))
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
            endif
        endif
    endif
endfunction
function InitTrig_Talent_Periodic
    gg_trg_Talent_Periodic = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Talent_Periodic, 1.00)
    TriggerAddAction(gg_trg_Talent_Periodic, function Trig_Talent_Periodic_Actions)
endfunction
function Trig_Combo_Ability_Use_Func001C returns boolean
    if GetSpellAbilityId() == 0x41303138 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303537 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303530 then
        return true
    endif
    return false
endfunction
function Trig_Combo_Ability_Use_Conditions returns boolean
    if not Trig_Combo_Ability_Use_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func005C returns boolean
    if not (GetSpellAbilityId() == 0x41303138) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func006C returns boolean
    if not (GetSpellAbilityId() == 0x41303537) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func007C returns boolean
    if not (GetSpellAbilityId() == 0x41303530) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func005C returns boolean
    if not udg_CO_LeftWeapon then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004Func004C returns boolean
    if not (udg_CO_ComboSeries[1] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004Func005C returns boolean
    if not (udg_CO_ComboSeries[2] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004Func006C returns boolean
    if not (udg_CO_ComboSeries[3] == 7) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004Func007C returns boolean
    if not (udg_CO_ComboSeries[4] == 9) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004Func009C returns boolean
    if udg_CO_ComboSeries[1] == 3 then
        return true
    endif
    if udg_CO_ComboSeries[2] == 5 then
        return true
    endif
    if udg_CO_ComboSeries[3] == 7 then
        return true
    endif
    if udg_CO_ComboSeries[4] == 9 then
        return true
    endif
    return false
endfunction
function Trig_Combo_Ability_Use_Func010Func018Func004C returns boolean
    if not Trig_Combo_Ability_Use_Func010Func018Func004Func009C() then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func018A
    udg_AS_EnemyTarget = udg_CO_AttackingUnit[GetUnitUserData(GetEnumUnit())]
    UnitAddAbilityBJ(0x41303445, GetTriggerUnit())
    StartTimerBJ(udg_CO_CombatTimer2, false, 0.40)
    if Trig_Combo_Ability_Use_Func010Func018Func004C() then
        if Trig_Combo_Ability_Use_Func010Func018Func004Func004C() then
            udg_CO_ComboSeries[1] = 0
            udg_AS_SeriesNumber = 1
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if Trig_Combo_Ability_Use_Func010Func018Func004Func005C() then
            udg_CO_ComboSeries[2] = 0
            udg_AS_SeriesNumber = 2
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if Trig_Combo_Ability_Use_Func010Func018Func004Func006C() then
            udg_CO_ComboSeries[3] = 0
            udg_AS_SeriesNumber = 3
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        if Trig_Combo_Ability_Use_Func010Func018Func004Func007C() then
            udg_CO_ComboSeries[4] = 0
            udg_AS_SeriesNumber = 4
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
        RemoveUnit(GetEnumUnit())
    else
        udg_CO_Damage = true
        ConditionalTriggerExecute(gg_trg_Combat_Damage)
        RemoveUnit(GetEnumUnit())
    endif
endfunction
function Trig_Combo_Ability_Use_Func010Func019Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 5 * udg_ART[11]) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010Func019C returns boolean
    if not (udg_ART[11] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Func010C returns boolean
    if not (CountUnitsInGroup(udg_CO_UnitGroup2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Ability_Use_Actions
    GroupClear(udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup)
    if Trig_Combo_Ability_Use_Func005C() then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x6830304F)
        udg_CO_Ability = 0x41303138
    endif
    if Trig_Combo_Ability_Use_Func006C() then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x68303050)
        udg_CO_Ability = 0x41303537
    endif
    if Trig_Combo_Ability_Use_Func007C() then
        udg_CO_UnitGroup = GetUnitsOfTypeIdAll(0x68303051)
        udg_CO_Ability = 0x41303530
    endif
    udg_CO_UnitGroup2 = GetRandomSubGroup(1, udg_CO_UnitGroup)
    if Trig_Combo_Ability_Use_Func010C() then
        DestroyEffectBJ(udg_CO_SweapEffect[1])
        DestroyEffectBJ(udg_CO_SweapEffect[2])
        AddSpecialEffectTargetUnitBJ("weapon", udg_Arct, "war3mapImported\\Sweep_Holy_Large.mdx")
        udg_CO_SweapEffect[1] = GetLastCreatedEffectBJ()
        if Trig_Combo_Ability_Use_Func010Func005C() then
            AddSpecialEffectTargetUnitBJ("foot, left", udg_Arct, "war3mapImported\\Sweep_Holy_Large.mdx")
            udg_CO_SweapEffect[2] = GetLastCreatedEffectBJ()
        endif
        udg_CO_Combo = udg_CO_Combo + 1
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_CO_ComboSeries[GetForLoopIndexA()] = udg_CO_ComboSeries[GetForLoopIndexA()] + 1
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        udg_CO_ComboSeries[5] = 0
        ForGroupBJ(udg_CO_UnitGroup2, function Trig_Combo_Ability_Use_Func010Func018A)
        if Trig_Combo_Ability_Use_Func010Func019C() then
            if Trig_Combo_Ability_Use_Func010Func019Func001C() then
                udg_Point = GetUnitLoc(udg_Arct)
                udg_Point2 = GetUnitLoc(udg_AS_EnemyTarget)
                CreateNUnitsAtLoc(1, 0x68303149, Player(0), udg_Point, bj_UNIT_FACING)
                UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
                IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
                RemoveLocation(udg_Point)
                RemoveLocation(udg_Point2)
            endif
        endif
    else
        udg_CO_Combo = 0
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_CO_ComboSeries[GetForLoopIndexA()] = 0
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 1)
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - 2.00)
        CreateTextTagUnitBJ("TRIGSTR_6228", udg_Arct, 0, 20.00, 80.00, 0.00, 0.00, 10.00)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 200.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.60)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.45)
    endif
    LeaderboardSetLabelBJ(udg_CO_ComboBoard, "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    GroupClear(udg_CO_UnitGroup2)
    DestroyGroup(udg_CO_UnitGroup2)
endfunction
function InitTrig_Combo_Ability_Use
    gg_trg_Combo_Ability_Use = CreateTrigger()
    DisableTrigger(gg_trg_Combo_Ability_Use)
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Combo_Ability_Use, Player(0), EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Combo_Ability_Use, Condition(function Trig_Combo_Ability_Use_Conditions))
    TriggerAddAction(gg_trg_Combo_Ability_Use, function Trig_Combo_Ability_Use_Actions)
endfunction
function Trig_Combo_Spawn_Creeps_Conditions returns boolean
    if not (GetUnitTypeId(GetAttacker()) != 0x6F687764) then
        return false
    endif
    if not (GetUnitTypeId(GetAttacker()) != 0x6E303038) then
        return false
    endif
    if not udg_ComboSpawnAllowed then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Func006Func004C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303559, GetAttacker()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Func006Func006C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Func006Func007C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Func006Func008C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Func006C returns boolean
    if not (DistanceBetweenPoints(udg_CO_Point, udg_CO_Point2) <= 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Creeps_Actions
    udg_CO_Point = GetUnitLoc(GetAttacker())
    udg_CO_Point2 = GetUnitLoc(GetAttackedUnitBJ())
    if Trig_Combo_Spawn_Creeps_Func006C() then
        RemoveLocation(udg_CO_Point)
        RemoveLocation(udg_CO_Point2)
        udg_CO_Point = GetUnitLoc(GetAttacker())
        if Trig_Combo_Spawn_Creeps_Func006Func004C() then
            udg_RandomNumber = GetRandomInt(2, 3)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetAttacker())])
        if Trig_Combo_Spawn_Creeps_Func006Func006C() then
            CreateNUnitsAtLoc(1, 0x6830304F, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if Trig_Combo_Spawn_Creeps_Func006Func007C() then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if Trig_Combo_Spawn_Creeps_Func006Func008C() then
            CreateNUnitsAtLoc(1, 0x68303051, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        SetUnitUserData(GetLastCreatedUnit(), GetUnitUserData(GetAttacker()))
        UnitApplyTimedLifeBJ(udg_CO_Time, 0x42544C46, GetLastCreatedUnit())
        udg_CO_AttackingUnit[GetUnitUserData(GetLastCreatedUnit())] = GetAttacker()
        udg_CO_OpportunityUnit[GetUnitUserData(GetLastCreatedUnit())] = GetLastCreatedUnit()
        RemoveLocation(udg_CO_Point)
    endif
endfunction
function InitTrig_Combo_Spawn_Creeps
    gg_trg_Combo_Spawn_Creeps = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Combo_Spawn_Creeps, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Combo_Spawn_Creeps, Condition(function Trig_Combo_Spawn_Creeps_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Creeps, function Trig_Combo_Spawn_Creeps_Actions)
endfunction
function Trig_Combo_Spawn_Hero_Conditions returns boolean
    if not (udg_DamageEventSource == udg_Arct) then
        return false
    endif
    if not (GetUnitAbilityLevelSwapped(0x41303559, udg_DamageEventTarget) == 1) then
        return false
    endif
    if not udg_ComboSpawnAllowed then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Func006Func005C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303559, udg_DamageEventTarget) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Func006Func006C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Func006Func007C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Func006Func008C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Func006C returns boolean
    if not (DistanceBetweenPoints(udg_CO_Point, udg_CO_Point2) <= 250.00) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Hero_Actions
    udg_CO_Point = GetUnitLoc(udg_DamageEventSource)
    udg_CO_Point2 = GetUnitLoc(udg_DamageEventTarget)
    if Trig_Combo_Spawn_Hero_Func006C() then
        RemoveLocation(udg_CO_Point)
        RemoveLocation(udg_CO_Point2)
        udg_CO_Point = GetUnitLoc(udg_DamageEventSource)
        RemoveUnit(udg_CO_OpportunityUnit[71])
        if Trig_Combo_Spawn_Hero_Func006Func005C() then
            udg_RandomNumber = GetRandomInt(1, 3)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        if Trig_Combo_Spawn_Hero_Func006Func006C() then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if Trig_Combo_Spawn_Hero_Func006Func007C() then
            CreateNUnitsAtLoc(1, 0x68303050, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        if Trig_Combo_Spawn_Hero_Func006Func008C() then
            CreateNUnitsAtLoc(1, 0x68303051, Player(9), udg_CO_Point, bj_UNIT_FACING)
        endif
        SetUnitUserData(GetLastCreatedUnit(), 71)
        UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
        udg_CO_AttackingUnit[71] = udg_DamageEventTarget
        udg_CO_OpportunityUnit[71] = GetLastCreatedUnit()
        RemoveLocation(udg_CO_Point)
    endif
    StartTimerBJ(udg_CO_Timer, false, 2.00)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Combo_Spawn_Hero
    gg_trg_Combo_Spawn_Hero = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Combo_Spawn_Hero, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Combo_Spawn_Hero, Condition(function Trig_Combo_Spawn_Hero_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Hero, function Trig_Combo_Spawn_Hero_Actions)
endfunction
function Trig_Combo_Spawn_Timer_Conditions returns boolean
    if not (GetAttacker() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Spawn_Timer_Actions
    udg_ComboSpawnAllowed = true
    StartTimerBJ(udg_ComboSpawnTimer, false, 3.00)
endfunction
function InitTrig_Combo_Spawn_Timer
    gg_trg_Combo_Spawn_Timer = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Spawn_Timer, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Combo_Spawn_Timer, Condition(function Trig_Combo_Spawn_Timer_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Timer, function Trig_Combo_Spawn_Timer_Actions)
endfunction
function Trig_Combo_Spawn_Timer_Expires_Actions
    udg_ComboSpawnAllowed = false
endfunction
function InitTrig_Combo_Spawn_Timer_Expires
    gg_trg_Combo_Spawn_Timer_Expires = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combo_Spawn_Timer_Expires, udg_ComboSpawnTimer)
    TriggerAddAction(gg_trg_Combo_Spawn_Timer_Expires, function Trig_Combo_Spawn_Timer_Expires_Actions)
endfunction
function Trig_Combo_Spawn_Hero_Timer_Actions
    EnableTrigger(gg_trg_Combo_Spawn_Hero)
endfunction
function InitTrig_Combo_Spawn_Hero_Timer
    gg_trg_Combo_Spawn_Hero_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combo_Spawn_Hero_Timer, udg_CO_Timer)
    TriggerAddAction(gg_trg_Combo_Spawn_Hero_Timer, function Trig_Combo_Spawn_Hero_Timer_Actions)
endfunction
function Trig_Combo_Disappear_Conditions returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(9)) then
        return false
    endif
    return true
endfunction
function Trig_Combo_Disappear_Actions
    RemoveUnit(GetTriggerUnit())
endfunction
function InitTrig_Combo_Disappear
    gg_trg_Combo_Disappear = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Disappear, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Combo_Disappear, Condition(function Trig_Combo_Disappear_Conditions))
    TriggerAddAction(gg_trg_Combo_Disappear, function Trig_Combo_Disappear_Actions)
endfunction
function Trig_Combat_Start_Func001C returns boolean
    if not (not udg_Combat) then
        return false
    endif
    if not (udg_ART[20] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Combat_Start_Actions
    if Trig_Combat_Start_Func001C() then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = PolarProjectionBJ(udg_Point, 200.00, GetRandomDirectionDeg())
        CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point2, bj_UNIT_FACING)
        UnitApplyTimedLifeBJ(15.00, 0x42544C46, GetLastCreatedUnit())
        SetHeroLevelBJ(GetLastCreatedUnit(), udg_ART[20], false)
        SuspendHeroXPBJ(false, GetLastCreatedUnit())
        AddSpecialEffectTargetUnitBJ("origin", GetLastCreatedUnit(), "war3mapImported\\Flash.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 40.00)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
    udg_Combat = true
    StartTimerBJ(udg_CO_CombatTimer, false, 6.50)
    EnableTrigger(gg_trg_Combo_Ability_Use)
endfunction
function InitTrig_Combat_Start
    gg_trg_Combat_Start = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Combat_Start, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Combat_Start, function Trig_Combat_Start_Actions)
endfunction
function Trig_Combat_Damage_Func001C returns boolean
    if not udg_CO_Damage then
        return false
    endif
    return true
endfunction
function Trig_Combat_Damage_Actions
    if Trig_Combat_Damage_Func001C() then
        udg_CO_Damage = false
        udg_CO_Power = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        udg_CO_Power = udg_CO_Power / 3
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        UnitDamageTargetBJ(udg_Arct, udg_AS_EnemyTarget, udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        udg_AbilityPower = udg_AbilityPower / 2.00
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    endif
endfunction
function InitTrig_Combat_Damage
    gg_trg_Combat_Damage = CreateTrigger()
    TriggerAddAction(gg_trg_Combat_Damage, function Trig_Combat_Damage_Actions)
endfunction
function Trig_Combat_Timer_Actions
    udg_Combat = false
    udg_CO_Combo = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CO_ComboSeries[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    LeaderboardSetLabelBJ(udg_CO_ComboBoard, "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    CreateTextTagUnitBJ("TRIGSTR_5315", udg_Arct, 0, 20.00, 80.00, 0.00, 0.00, 10.00)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 200.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.50)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.25)
    DisableTrigger(gg_trg_Combo_Ability_Use)
endfunction
function InitTrig_Combat_Timer
    gg_trg_Combat_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combat_Timer, udg_CO_CombatTimer)
    TriggerAddAction(gg_trg_Combat_Timer, function Trig_Combat_Timer_Actions)
endfunction
function Trig_Combat_Timer_2_Actions
    UnitRemoveAbilityBJ(0x41303445, udg_Arct)
    DestroyEffectBJ(udg_CO_SweapEffect[1])
    DestroyEffectBJ(udg_CO_SweapEffect[2])
endfunction
function InitTrig_Combat_Timer_2
    gg_trg_Combat_Timer_2 = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combat_Timer_2, udg_CO_CombatTimer2)
    TriggerAddAction(gg_trg_Combat_Timer_2, function Trig_Combat_Timer_2_Actions)
endfunction
function Trig_Secret_Search_Func001C returns boolean
    if not UnitHasBuffBJ(udg_Arct, 0x42303039) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Search_Actions
    if Trig_Secret_Search_Func001C() then
        UnitAddAbilityBJ(0x4130335A, udg_Arct)
    else
        UnitRemoveAbilityBJ(0x4130335A, udg_Arct)
    endif
endfunction
function InitTrig_Secret_Search
    gg_trg_Secret_Search = CreateTrigger()
    DisableTrigger(gg_trg_Secret_Search)
    TriggerRegisterTimerEventPeriodic(gg_trg_Secret_Search, 0.30)
    TriggerAddAction(gg_trg_Secret_Search, function Trig_Secret_Search_Actions)
endfunction
function Trig_Secret_Found_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x4130335A) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Found_Func003Func001Func002Func011Func005C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Found_Func003Func001Func002Func011C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Found_Func003Func001Func002C returns boolean
    if not (DistanceBetweenPoints(udg_Point, udg_D_Point1) <= 200.00) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Found_Func003Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x68303044) then
        return false
    endif
    return true
endfunction
function Trig_Secret_Found_Func003A
    if Trig_Secret_Found_Func003Func001C() then
        udg_Point = GetUnitLoc(GetEnumUnit())
        if Trig_Secret_Found_Func003Func001Func002C() then
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            RemoveUnit(GetEnumUnit())
            UnitRemoveBuffBJ(0x42303039, udg_Arct)
            udg_RandomNumber = GetRandomInt(1, 2)
            if Trig_Secret_Found_Func003Func001Func002Func011C() then
                udg_RandomNumber = GetRandomInt(6, 10)
                udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + GetRandomInt(6, 10)
                EnableTrigger(gg_trg_Orbs_Spawn)
            else
                if Trig_Secret_Found_Func003Func001Func002Func011Func005C() then
                    udg_RandomNumber = GetRandomInt(1, 2)
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = udg_RandomNumber
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        CreateItemLoc(0x4930304D, udg_Point)
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                endif
            endif
        else
            CreateTextTagUnitBJ("TRIGSTR_6499", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
        endif
        UnitRemoveAbilityBJ(0x4130335A, udg_Arct)
        RemoveLocation(udg_Point)
    endif
endfunction
function Trig_Secret_Found_Actions
    udg_D_Point1 = GetUnitLoc(udg_Arct)
    udg_D_Pick = GetUnitsInRangeOfLocAll(450.00, udg_D_Point1)
    ForGroupBJ(udg_D_Pick, function Trig_Secret_Found_Func003A)
    RemoveLocation(udg_D_Point1)
    DestroyGroup(udg_D_Pick)
endfunction
function InitTrig_Secret_Found
    gg_trg_Secret_Found = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Secret_Found, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Secret_Found, Condition(function Trig_Secret_Found_Conditions))
    TriggerAddAction(gg_trg_Secret_Found, function Trig_Secret_Found_Actions)
endfunction
function Trig_Enter_Dialog_Conditions returns boolean
    if not (GetEnteringUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Func001Func011Func001Func001Func001C returns boolean
    if not (udg_Difficulty == 4) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Func001Func011Func001Func001C returns boolean
    if not (udg_Difficulty == 3) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Func001Func011Func001C returns boolean
    if not (udg_Difficulty == 2) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Func001Func011C returns boolean
    if not (udg_Difficulty == 1) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Func001C returns boolean
    if not (not udg_Tutorial[5]) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Dialog_Actions
    if Trig_Enter_Dialog_Func001C() then
        DialogClearBJ(udg_TeleportDialog)
        DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_4885")
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4886")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        if Trig_Enter_Dialog_Func001Func011C() then
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4891")
        else
            if Trig_Enter_Dialog_Func001Func011Func001C() then
                DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4890")
            else
                if Trig_Enter_Dialog_Func001Func011Func001Func001C() then
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4889")
                else
                    if Trig_Enter_Dialog_Func001Func011Func001Func001Func001C() then
                        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4888")
                    else
                        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4887")
                    endif
                endif
            endif
        endif
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_4892")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
    else
        udg_Tutorial[5] = false
        DisableTrigger(gg_trg_Camera_Fix)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 1.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0)
        TriggerSleepAction(1.00)
        TriggerExecute(gg_trg_Tutorial_Cinematic)
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Enter_Dialog
    gg_trg_Enter_Dialog = CreateTrigger()
    DisableTrigger(gg_trg_Enter_Dialog)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Dialog, gg_rct_Edemium)
    TriggerAddCondition(gg_trg_Enter_Dialog, Condition(function Trig_Enter_Dialog_Conditions))
    TriggerAddAction(gg_trg_Enter_Dialog, function Trig_Enter_Dialog_Actions)
endfunction
function Trig_Escape_Initiate_Conditions returns boolean
    if not (GetTriggerUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Escape_Initiate_Actions
    udg_D_Point1 = GetUnitLoc(udg_D_Exit)
    CreateNUnitsAtLocFacingLocBJ(1, 0x6E303042, Player(11), udg_D_Point1, GetUnitLoc(GetTriggerUnit()))
    udg_D_Guardian = GetLastCreatedUnit()
    PlaySoundAtPointBJ(gg_snd_HPitLordYes3, 100, udg_D_Point1, 0)
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Exit)
    SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    AddSpecialEffectTargetUnitBJ("origin", udg_D_Guardian, "Abilities\\Spells\\Other\\HowlOfTerror\\HowlCaster.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Escape_Initiate
    gg_trg_Escape_Initiate = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Initiate)
    TriggerRegisterUnitInRangeSimple(gg_trg_Escape_Initiate, 256.00, gg_unit_h00N_0045)
    TriggerAddCondition(gg_trg_Escape_Initiate, Condition(function Trig_Escape_Initiate_Conditions))
    TriggerAddAction(gg_trg_Escape_Initiate, function Trig_Escape_Initiate_Actions)
endfunction
function Trig_Escape_Guardian_Kill_Conditions returns boolean
    if not (GetTriggerUnit() == udg_D_Guardian) then
        return false
    endif
    return true
endfunction
function Trig_Escape_Guardian_Kill_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    EnableWeatherEffect(GetLastCreatedWeatherEffect(), true)
    DisableTrigger(gg_trg_Dungeon_Dark)
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    DestroyTimerDialogBJ(udg_DungeonDarkTimerWindow)
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOff()
    FogMaskEnableOff()
    CreateFogModifierRectBJ(true, Player(0), FOG_OF_WAR_VISIBLE, GetPlayableMapRect())
    DisplayTimedTextToForce(GetPlayersAll(), 30.00, "TRIGSTR_4945")
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    EnableTrigger(gg_trg_Escape_Dialog_Dummy)
    EnableTrigger(gg_trg_Escape_Dialog)
endfunction
function InitTrig_Escape_Guardian_Kill
    gg_trg_Escape_Guardian_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Escape_Guardian_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Escape_Guardian_Kill, Condition(function Trig_Escape_Guardian_Kill_Conditions))
    TriggerAddAction(gg_trg_Escape_Guardian_Kill, function Trig_Escape_Guardian_Kill_Actions)
endfunction
function Trig_Escape_Dialog_Dummy_Actions
    IssueImmediateOrderBJ(gg_unit_h009_0006, "berserk")
endfunction
function InitTrig_Escape_Dialog_Dummy
    gg_trg_Escape_Dialog_Dummy = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    TriggerRegisterPlayerEventEndCinematic(gg_trg_Escape_Dialog_Dummy, Player(0))
    TriggerAddAction(gg_trg_Escape_Dialog_Dummy, function Trig_Escape_Dialog_Dummy_Actions)
endfunction
function Trig_Escape_Dialog_Func005Func001C returns boolean
    if not (not udg_EnchantingRoom) then
        return false
    endif
    if not (not udg_ER_Logic) then
        return false
    endif
    if not (not udg_OnkieRoom) then
        return false
    endif
    if not (not udg_CS_Bool) then
        return false
    endif
    return true
endfunction
function Trig_Escape_Dialog_Func005C returns boolean
    if not Trig_Escape_Dialog_Func005Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Escape_Dialog_Actions
    DestroyGroup(udg_UnitGroup)
    DialogClearBJ(udg_LeaveDialog)
    DialogSetMessageBJ(udg_LeaveDialog, "TRIGSTR_3868")
    DialogAddButtonBJ(udg_LeaveDialog, "TRIGSTR_3869")
    if Trig_Escape_Dialog_Func005C() then
        udg_LeaveButton = GetLastCreatedButtonBJ()
    else
        udg_LeaveButton2 = GetLastCreatedButtonBJ()
    endif
    DialogAddButtonBJ(udg_LeaveDialog, "TRIGSTR_3870")
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_LeaveDialog, Player(0))
endfunction
function InitTrig_Escape_Dialog
    gg_trg_Escape_Dialog = CreateTrigger()
    DisableTrigger(gg_trg_Escape_Dialog)
    TriggerRegisterUnitEvent(gg_trg_Escape_Dialog, gg_unit_h009_0006, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddAction(gg_trg_Escape_Dialog, function Trig_Escape_Dialog_Actions)
endfunction
function Trig_Dungeon_Room_Leave_Conditions returns boolean
    if not (GetClickedButtonBJ() == udg_LeaveButton2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Room_Leave_Func004Func001C returns boolean
    if udg_ER_Logic then
        return true
    endif
    if udg_CS_Bool then
        return true
    endif
    return false
endfunction
function Trig_Dungeon_Room_Leave_Func004Func006002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Dungeon_Room_Leave_Func004C returns boolean
    if not Trig_Dungeon_Room_Leave_Func004Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Room_Leave_Func007Func001Func002Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Room_Leave_Func007Func001Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Room_Leave_Func007C returns boolean
    if not (udg_EX_LevelUp > 0) then
        return false
    endif
    return true
endfunction
function Trig_Dungeon_Room_Leave_Actions
    udg_EM_EncounterChance = 0
    udg_EnchantingRoom = false
    udg_OnkieRoom = false
    if Trig_Dungeon_Room_Leave_Func004C() then
        udg_ER_Logic = false
        udg_CS_Bool = false
        udg_D_Pick = GetUnitsInRectAll(gg_rct_Coliseum)
        GroupRemoveUnitSimple(gg_unit_n006_0028, udg_D_Pick)
        ForGroupBJ(udg_D_Pick, function Trig_Dungeon_Room_Leave_Func004Func006002)
        GroupClear(udg_D_Pick)
        DestroyGroup(udg_D_Pick)
        DisableTrigger(gg_trg_Keeper_Look)
        ConditionalTriggerExecute(gg_trg_Edemor_Exit)
    endif
    ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    if Trig_Dungeon_Room_Leave_Func007C() then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = udg_EX_LevelUp
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_RandomNumber = GetRandomInt(1, 3)
            if Trig_Dungeon_Room_Leave_Func007Func001Func002C() then
                udg_Target = gg_unit_h012_0011
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
            else
                if Trig_Dungeon_Room_Leave_Func007Func001Func002Func002C() then
                    udg_Target = gg_unit_h012_0012
                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                else
                    udg_Target = gg_unit_h012_0013
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                endif
            endif
            udg_AugmentValue = GetUnitUserData(udg_Target)
            udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
            udg_Point = GetUnitLoc(udg_Target)
            DestroyTextTagBJ(udg_GiftText[udg_AugmentValue])
            CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
            udg_GiftText[udg_AugmentValue] = GetLastCreatedTextTag()
            RemoveLocation(udg_Point)
            udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
            udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        udg_EX_LevelUp = 0
    endif
    ExecuteFunc("Autosave")
endfunction
function InitTrig_Dungeon_Room_Leave
    gg_trg_Dungeon_Room_Leave = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Dungeon_Room_Leave, udg_LeaveDialog)
    TriggerAddCondition(gg_trg_Dungeon_Room_Leave, Condition(function Trig_Dungeon_Room_Leave_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Room_Leave, function Trig_Dungeon_Room_Leave_Actions)
endfunction
function Trig_Edemium_Portals_Func001C returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303049) then
        return false
    endif
    if not (GetTriggerUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Portals_Conditions returns boolean
    if not Trig_Edemium_Portals_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Portals_Func006Func008Func004A
    SetUnitPositionLoc(GetEnumUnit(), udg_D_Point1)
endfunction
function Trig_Edemium_Portals_Func006Func008A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    PanCameraToTimedLocForPlayer(Player(0), udg_D_Point1, 0)
    SetUnitPositionLoc(udg_Arct, udg_D_Point1)
    ForGroupBJ(udg_FollowersGroup, function Trig_Edemium_Portals_Func006Func008Func004A)
    RemoveLocation(udg_D_Point1)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0.00, 50.00, 100.00, 0)
    PlaySoundBJ(gg_snd_CatapultDeath1)
    StartTimerBJ(udg_D_TimerPortals, false, 3.00)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function Trig_Edemium_Portals_Func006C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Portals_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6E303049)
    GroupRemoveUnitSimple(GetOrderTargetUnit(), udg_D_Pick)
    udg_D_Point1 = GetUnitLoc(udg_Arct)
    udg_D_Point2 = GetUnitLoc(GetOrderTargetUnit())
    if Trig_Edemium_Portals_Func006C() then
        RemoveLocation(udg_D_Point1)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Edemium_Portals_Func006Func008A)
    else
        CreateTextTagUnitBJ("TRIGSTR_4095", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
    DestroyGroup(udg_D_Pick)
endfunction
function InitTrig_Edemium_Portals
    gg_trg_Edemium_Portals = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Edemium_Portals, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Edemium_Portals, Condition(function Trig_Edemium_Portals_Conditions))
    TriggerAddAction(gg_trg_Edemium_Portals, function Trig_Edemium_Portals_Actions)
endfunction
function Trig_Edemium_Portals_Cooldown_Actions
    EnableTrigger(gg_trg_Edemium_Portals)
endfunction
function InitTrig_Edemium_Portals_Cooldown
    gg_trg_Edemium_Portals_Cooldown = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Edemium_Portals_Cooldown, udg_D_TimerPortals)
    TriggerAddAction(gg_trg_Edemium_Portals_Cooldown, function Trig_Edemium_Portals_Cooldown_Actions)
endfunction
function Trig_Edemium_Difficulty_Dialog_Conditions returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[2]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Dialog_Func009C returns boolean
    if not udg_Difficulty_Unlocked[1] then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Dialog_Func010C returns boolean
    if not udg_Difficulty_Unlocked[2] then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Dialog_Actions
    DialogClearBJ(udg_DifficultyDialog)
    DialogSetMessageBJ(udg_DifficultyDialog, "TRIGSTR_3171")
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3172")
    udg_DialogButton[3] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3175")
    udg_DialogButton[4] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3176")
    udg_DialogButton[5] = GetLastCreatedButtonBJ()
    if Trig_Edemium_Difficulty_Dialog_Func009C() then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3177")
        udg_DialogButton[6] = GetLastCreatedButtonBJ()
    endif
    if Trig_Edemium_Difficulty_Dialog_Func010C() then
        DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_5120")
        udg_DialogButton[7] = GetLastCreatedButtonBJ()
    endif
    DialogAddButtonBJ(udg_DifficultyDialog, "TRIGSTR_3174")
    udg_DialogButton[8] = GetLastCreatedButtonBJ()
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_DifficultyDialog, Player(0))
endfunction
function InitTrig_Edemium_Difficulty_Dialog
    gg_trg_Edemium_Difficulty_Dialog = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Edemium_Difficulty_Dialog, udg_TeleportDialog)
    TriggerAddCondition(gg_trg_Edemium_Difficulty_Dialog, Condition(function Trig_Edemium_Difficulty_Dialog_Conditions))
    TriggerAddAction(gg_trg_Edemium_Difficulty_Dialog, function Trig_Edemium_Difficulty_Dialog_Actions)
endfunction
function Trig_Edemium_Difficulty_Buttons_Func001Func001Func001Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[7]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func001Func001Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[6]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func001Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[5]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[4]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[3]) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func006Func001Func001Func001C returns boolean
    if not (udg_Difficulty == 4) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func006Func001Func001C returns boolean
    if not (udg_Difficulty == 3) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func006Func001C returns boolean
    if not (udg_Difficulty == 2) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Func006C returns boolean
    if not (udg_Difficulty == 1) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Difficulty_Buttons_Actions
    if Trig_Edemium_Difficulty_Buttons_Func001C() then
        udg_Difficulty = 1
        udg_DifficultyRate = 1.00
        udg_CO_Time = 2.00
    else
        if Trig_Edemium_Difficulty_Buttons_Func001Func001C() then
            udg_Difficulty = 2
            udg_DifficultyRate = 1.50
            udg_CO_Time = 1.75
        else
            if Trig_Edemium_Difficulty_Buttons_Func001Func001Func001C() then
                udg_Difficulty = 3
                udg_DifficultyRate = 2.00
                udg_CO_Time = 1.50
            else
                if Trig_Edemium_Difficulty_Buttons_Func001Func001Func001Func001C() then
                    udg_Difficulty = 4
                    udg_DifficultyRate = 2.50
                    udg_CO_Time = 1.25
                else
                    if Trig_Edemium_Difficulty_Buttons_Func001Func001Func001Func001Func001C() then
                        udg_Difficulty = 5
                        udg_DifficultyRate = 3.00
                        udg_CO_Time = 1.00
                    endif
                endif
            endif
        endif
    endif
    DialogClearBJ(udg_TeleportDialog)
    DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_3194")
    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3195")
    udg_DialogButton[1] = GetLastCreatedButtonBJ()
    if Trig_Edemium_Difficulty_Buttons_Func006C() then
        DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3202")
    else
        if Trig_Edemium_Difficulty_Buttons_Func006Func001C() then
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3203")
        else
            if Trig_Edemium_Difficulty_Buttons_Func006Func001Func001C() then
                DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3204")
            else
                if Trig_Edemium_Difficulty_Buttons_Func006Func001Func001Func001C() then
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3205")
                else
                    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3206")
                endif
            endif
        endif
    endif
    udg_DialogButton[2] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_3197")
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
endfunction
function InitTrig_Edemium_Difficulty_Buttons
    gg_trg_Edemium_Difficulty_Buttons = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Edemium_Difficulty_Buttons, udg_DifficultyDialog)
    TriggerAddAction(gg_trg_Edemium_Difficulty_Buttons, function Trig_Edemium_Difficulty_Buttons_Actions)
endfunction
function Trig_Edemium_Hero_Dies_Func013C returns boolean
    if not udg_AS_Effect2 then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Hero_Dies_Func014C returns boolean
    if not udg_AS_Effect11 then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Hero_Dies_Func029C returns boolean
    if not udg_MeditationLogic then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Hero_Dies_Func030C returns boolean
    if not udg_SprintLogic then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Hero_Dies_Func035C returns boolean
    if not udg_ER_Logic then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Hero_Dies_Actions
    udg_Dead = true
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 2.50, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 0)
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    DisableTrigger(gg_trg_Escape_Dialog)
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    DisableTrigger(gg_trg_Edemor_Check)
    DisableTrigger(gg_trg_Boss_II_Phase_2_Init)
    StopMusicBJ(true)
    RemoveUnit(udg_AS_Effect10Unit)
    udg_AS_Effect10 = false
    AdjustPlayerStateBJ(1, Player(0), PLAYER_STATE_RESOURCE_FOOD_USED)
    SetUnitLifePercentBJ(udg_EM_BossUnit, 100)
    if Trig_Edemium_Hero_Dies_Func013C() then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
    endif
    if Trig_Edemium_Hero_Dies_Func014C() then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityLVL[GetForLoopIndexA()] = udg_AS_AbilityLVL_Base[GetForLoopIndexA()]
        udg_AS_AbilityEXP[GetForLoopIndexA()] = udg_AS_AbilityEXP_Base[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL = udg_AS_AbilityCountLVL_Base
    udg_AS_Points = udg_AS_Points_Base
    SetHeroLevelBJ(udg_Arct, udg_EX_Level_Base, false)
    SetHeroXP(udg_Arct, udg_EX_Exp_Base, false)
    udg_EX_LevelUp = 0
    if Trig_Edemium_Hero_Dies_Func029C() then
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
        SetUnitMoveSpeed(gg_unit_H000_0004, GetUnitDefaultMoveSpeed(gg_unit_H000_0004))
        SetUnitTurnSpeedBJ(gg_unit_H000_0004, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        DisableTrigger(gg_trg_Meditation_Heal)
        DisableTrigger(gg_trg_Meditation_Cast)
        DisableTrigger(gg_trg_Meditation_Turn_Off)
    endif
    if Trig_Edemium_Hero_Dies_Func030C() then
        udg_SprintLogic = false
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        DisableTrigger(gg_trg_Sprint_Energy)
    endif
    TriggerSleepAction(5.00)
    udg_RewardDustReal = 0.00
    udg_EM_EncounterChance = -4
    udg_EM_Encounter = false
    if Trig_Edemium_Hero_Dies_Func035C() then
        udg_ER_Logic = false
        TriggerExecute(gg_trg_Edemor_Exit)
    else
        TriggerExecute(gg_trg_Gen_Exit)
    endif
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.50, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 0)
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Edemium_Hero_Dies
    gg_trg_Edemium_Hero_Dies = CreateTrigger()
    DisableTrigger(gg_trg_Edemium_Hero_Dies)
    TriggerRegisterUnitEvent(gg_trg_Edemium_Hero_Dies, gg_unit_H000_0004, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Edemium_Hero_Dies, function Trig_Edemium_Hero_Dies_Actions)
endfunction
function Trig_Creep_Lead_Timer_Actions
    DestroyLightningBJ(udg_Lead)
endfunction
function InitTrig_Creep_Lead_Timer
    gg_trg_Creep_Lead_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Creep_Lead_Timer, udg_TimerLead)
    TriggerAddAction(gg_trg_Creep_Lead_Timer, function Trig_Creep_Lead_Timer_Actions)
endfunction
function Trig_Trap_Periodic_Explosion_Conditions returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303057) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Explosion_Func002Func001Func005Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(0)) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Explosion_Func002Func001Func005A
    if Trig_Trap_Periodic_Explosion_Func002Func001Func005Func001C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct)
        udg_AbilityPower = udg_AbilityPower / 3.00
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
    endif
endfunction
function Trig_Trap_Periodic_Explosion_Func002Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303051) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Explosion_Func002Func006Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(0)) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Explosion_Func002Func006A
    if Trig_Trap_Periodic_Explosion_Func002Func006Func001C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct)
        udg_AbilityPower = udg_AbilityPower / 3.00
        SetUnitManaBJ(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetEnumUnit()) - udg_AbilityPower)
    endif
endfunction
function Trig_Trap_Periodic_Explosion_Func002C returns boolean
    if not (GetSpellAbilityId() == 0x41303052) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Explosion_Actions
    if Trig_Trap_Periodic_Explosion_Func002C() then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        udg_UnitGroup = GetUnitsInRangeOfLocAll(380.00, udg_Point)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Ground Slam Blue.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Explosion_Func002Func006A)
        DestroyGroup(udg_UnitGroup)
        RemoveLocation(udg_Point)
    else
        if Trig_Trap_Periodic_Explosion_Func002Func001C() then
            udg_Point = GetUnitLoc(GetTriggerUnit())
            udg_UnitGroup = GetUnitsInRangeOfLocAll(380.00, udg_Point)
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Ground Slam Fire.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Explosion_Func002Func001Func005A)
            DestroyGroup(udg_UnitGroup)
            RemoveLocation(udg_Point)
        endif
    endif
endfunction
function InitTrig_Trap_Periodic_Explosion
    gg_trg_Trap_Periodic_Explosion = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Trap_Periodic_Explosion, Player(1), EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Trap_Periodic_Explosion, Condition(function Trig_Trap_Periodic_Explosion_Conditions))
    TriggerAddAction(gg_trg_Trap_Periodic_Explosion, function Trig_Trap_Periodic_Explosion_Actions)
endfunction
function Trig_Trap_Periodic_Func002Func001C returns boolean
    if not (GetUnitTypeId(GetEnumUnit()) == 0x68303057) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Periodic_Func002A
    if Trig_Trap_Periodic_Func002Func001C() then
        IssueImmediateOrderBJ(GetEnumUnit(), "roar")
    endif
endfunction
function Trig_Trap_Periodic_Actions
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(1))
    ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Trap_Periodic
    gg_trg_Trap_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Trap_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Trap_Periodic, 3.20)
    TriggerAddAction(gg_trg_Trap_Periodic, function Trig_Trap_Periodic_Actions)
endfunction
function Trig_Decorations_Click_Func001C returns boolean
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053 then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303156 then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230314B then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230314C then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230315A then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303159 then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303231 then
        return true
    endif
    return false
endfunction
function Trig_Decorations_Click_Conditions returns boolean
    if not Trig_Decorations_Click_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001Func002C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001Func008Func001Func003Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001Func008Func001Func003C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001Func008Func001C returns boolean
    if not (GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303231) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001Func008Func013C returns boolean
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230315A then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303159 then
        return true
    endif
    return false
endfunction
function Trig_Decorations_Click_Func004Func001Func008C returns boolean
    if not Trig_Decorations_Click_Func004Func001Func008Func013C() then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func001C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func002Func003Func005C returns boolean
    if not (GetRandomInt(1, 10) <= 8) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func002Func003C returns boolean
    if not (GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func002Func004C returns boolean
    if not (GetRandomInt(1, 20) == 20) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func002C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Func004Func003C returns boolean
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053 then
        return true
    endif
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303156 then
        return true
    endif
    return false
endfunction
function Trig_Decorations_Click_Func004C returns boolean
    if not Trig_Decorations_Click_Func004Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Decorations_Click_Actions
    udg_D_Point1 = GetUnitLoc(GetTriggerUnit())
    udg_D_Point2 = GetDestructableLoc(GetOrderTargetDestructable())
    if Trig_Decorations_Click_Func004C() then
        if Trig_Decorations_Click_Func004Func002C() then
            KillDestructable(GetOrderTargetDestructable())
            if Trig_Decorations_Click_Func004Func002Func003C() then
                udg_RandomNumber = GetRandomInt(2, 4)
                udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                EnableTrigger(gg_trg_Orbs_Spawn)
            else
                if Trig_Decorations_Click_Func004Func002Func003Func005C() then
                    CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_D_Point2)
                endif
            endif
            if Trig_Decorations_Click_Func004Func002Func004C() then
                CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_D_Point2, GetRandomReal(0, 360.00))
            endif
        else
            IssuePointOrderLocBJ(udg_Arct, "move", udg_D_Point2)
            CreateTextTagUnitBJ("TRIGSTR_5370", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
        endif
    else
        if Trig_Decorations_Click_Func004Func001C() then
            ModifyGateBJ(bj_GATEOPERATION_OPEN, GetOrderTargetDestructable())
            if Trig_Decorations_Click_Func004Func001Func008C() then
                CreateTextTagUnitBJ("TRIGSTR_5514", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
                udg_Point = GetDestructableLoc(GetOrderTargetDestructable())
                CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbilityBJ(0x4130344C, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(2.50, 0x42544C46, GetLastCreatedUnit())
                IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
            else
                if Trig_Decorations_Click_Func004Func001Func008Func001C() then
                    udg_Point = GetUnitLoc(udg_Arct)
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if Trig_Decorations_Click_Func004Func001Func008Func001Func003C() then
                        CreateItemLoc(0x49303131, udg_Point)
                    else
                        if Trig_Decorations_Click_Func004Func001Func008Func001Func003Func001C() then
                            CreateItemLoc(0x49303055, udg_Point)
                        else
                            CreateItemLoc(0x49303143, udg_Point)
                        endif
                    endif
                    PlaySoundAtPointBJ(gg_snd_FrogWhat1, 100.00, udg_Point, 150.00)
                    RemoveLocation(udg_Point)
                endif
            endif
        else
            IssuePointOrderLocBJ(udg_Arct, "move", udg_D_Point2)
            if Trig_Decorations_Click_Func004Func001Func002C() then
                CreateTextTagUnitBJ("TRIGSTR_6500", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            else
                CreateTextTagUnitBJ("TRIGSTR_6502", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            endif
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
        endif
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction
function InitTrig_Decorations_Click
    gg_trg_Decorations_Click = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Decorations_Click, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Decorations_Click, Condition(function Trig_Decorations_Click_Conditions))
    TriggerAddAction(gg_trg_Decorations_Click, function Trig_Decorations_Click_Actions)
endfunction
function Trig_Chest_Unlock_Func007C returns boolean
    if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303044 then
        return true
    endif
    if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303045 then
        return true
    endif
    if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303046 then
        return true
    endif
    return false
endfunction
function Trig_Chest_Unlock_Conditions returns boolean
    if not Trig_Chest_Unlock_Func007C() then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Func004Func001Func001C returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303045) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Func004Func001Func002C returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303046) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Func004Func001C returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303044) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Func004C returns boolean
    if not (DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Actions
    udg_D_Point1 = GetUnitLoc(GetTriggerUnit())
    udg_D_Point2 = GetUnitLoc(GetOrderTargetUnit())
    udg_Chest = GetOrderTargetUnit()
    if Trig_Chest_Unlock_Func004C() then
        if Trig_Chest_Unlock_Func004Func001C() then
            udg_ChestEnergy = 10
        else
            if Trig_Chest_Unlock_Func004Func001Func001C() then
                udg_ChestEnergy = 20
            endif
            if Trig_Chest_Unlock_Func004Func001Func002C() then
                udg_ChestEnergy = 30
            endif
        endif
        udg_Chest = GetOrderTargetUnit()
        DialogClearBJ(udg_ChestDialog)
        DialogSetMessageBJ(udg_ChestDialog, GetUnitName(udg_Chest))
        DialogAddButtonBJ(udg_ChestDialog, "Открыть потратив |cFF449EFF" + (I2S(udg_ChestEnergy) + " |rэнергии."))
        udg_ChestButtonEnergy = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_ChestDialog, "TRIGSTR_5267")
        udg_ChestButtonKey = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_ChestDialog, "TRIGSTR_5268")
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_ChestDialog, Player(0))
    else
        CreateTextTagUnitBJ("TRIGSTR_5269", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction
function InitTrig_Chest_Unlock
    gg_trg_Chest_Unlock = CreateTrigger()
    DisableTrigger(gg_trg_Chest_Unlock)
    TriggerRegisterUnitEvent(gg_trg_Chest_Unlock, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Chest_Unlock, Condition(function Trig_Chest_Unlock_Conditions))
    TriggerAddAction(gg_trg_Chest_Unlock, function Trig_Chest_Unlock_Actions)
endfunction
function Trig_Chest_Unlock_Button_Func001Func001Func001C returns boolean
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Button_Func001Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_ChestButtonKey) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Button_Func001Func002Func002C returns boolean
    if not (GetRandomInt(1, 10) <= 8) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Button_Func001Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) >= I2R(udg_ChestEnergy)) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Button_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_ChestButtonEnergy) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Unlock_Button_Actions
    if Trig_Chest_Unlock_Button_Func001C() then
        if Trig_Chest_Unlock_Button_Func001Func002C() then
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - I2R(udg_ChestEnergy))
            if Trig_Chest_Unlock_Button_Func001Func002Func002C() then
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5257", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
            endif
        else
            CreateTextTagUnitBJ("TRIGSTR_5253", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
        endif
    else
        if Trig_Chest_Unlock_Button_Func001Func001C() then
            if Trig_Chest_Unlock_Button_Func001Func001Func001C() then
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
                ConditionalTriggerExecute(gg_trg_Chest_Reward)
            else
                CreateTextTagUnitBJ("TRIGSTR_5265", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 3.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 2.50)
            endif
        endif
    endif
    DialogDisplayBJ(false, udg_ChestDialog, Player(0))
endfunction
function InitTrig_Chest_Unlock_Button
    gg_trg_Chest_Unlock_Button = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Chest_Unlock_Button, udg_ChestDialog)
    TriggerAddAction(gg_trg_Chest_Unlock_Button, function Trig_Chest_Unlock_Button_Actions)
endfunction
function Trig_Chest_Reward_Func007C returns boolean
    if not (GetUnitUserData(udg_Chest) == 10) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func008C returns boolean
    if not (udg_ART[10] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func009Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func009Func004Func007C returns boolean
    if not (GetUnitTypeId(udg_Chest) == 0x6E303046) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func009Func004C returns boolean
    if not (GetUnitTypeId(udg_Chest) == 0x6E303045) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func009C returns boolean
    if not (GetUnitTypeId(udg_Chest) == 0x6E303044) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func010Func001C returns boolean
    if not (not udg_CC_SecretUnlocked[13]) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func010C returns boolean
    if not (GetRandomInt(1, 100) <= 5) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func011Func001C returns boolean
    if not (not udg_CC_SecretUnlocked[17]) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Func011C returns boolean
    if not (GetRandomInt(1, 100) <= 5) then
        return false
    endif
    return true
endfunction
function Trig_Chest_Reward_Actions
    udg_QG_Count[4] = udg_QG_Count[4] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    udg_IG_Point = GetUnitLoc(udg_Chest)
    KillUnit(udg_Chest)
    AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\GoldCoinBuffLargeV.015.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    if Trig_Chest_Reward_Func007C() then
        CreateTextTagUnitBJ("TRIGSTR_5520", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_IG_Point, bj_UNIT_FACING)
        UnitAddAbilityBJ(0x4130344C, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.70, 0x42544C46, GetLastCreatedUnit())
        IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
    endif
    if Trig_Chest_Reward_Func008C() then
        CreateNUnitsAtLoc(1, 0x48303148, Player(1), udg_IG_Point, bj_UNIT_FACING)
        GroupAddUnitSimple(GetLastCreatedUnit(), udg_FollowersGroup)
        SetHeroLevelBJ(GetLastCreatedUnit(), udg_ART[10], false)
        SuspendHeroXPBJ(false, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(60.00, 0x42544C46, GetLastCreatedUnit())
        EnableTrigger(gg_trg_Follower_Movement)
    endif
    if Trig_Chest_Reward_Func009C() then
        if Trig_Chest_Reward_Func009Func001C() then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        udg_RandomNumber = GetRandomInt(2, 4)
        udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
        udg_ChestDust = udg_RandomNumber
        udg_IG_ItemQuality = 1
        ConditionalTriggerExecute(gg_trg_IG_Generate)
    else
        if Trig_Chest_Reward_Func009Func004C() then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            udg_RandomNumber = GetRandomInt(4, 8)
            udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
            udg_ChestDust = udg_RandomNumber
            udg_IG_ItemQuality = 2
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if Trig_Chest_Reward_Func009Func004Func007C() then
                bj_forLoopAIndex = 2
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_IG_Point)
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_RandomNumber = GetRandomInt(4, 6)
                udg_LightOrbs[3] = udg_LightOrbs[3] + udg_RandomNumber
                udg_ChestDust = udg_RandomNumber
                udg_IG_ItemQuality = 3
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
    endif
    if Trig_Chest_Reward_Func010C() then
        if Trig_Chest_Reward_Func010Func001C() then
            CreateItemLoc(0x49303046, udg_IG_Point)
        endif
    endif
    if Trig_Chest_Reward_Func011C() then
        if Trig_Chest_Reward_Func011Func001C() then
            CreateItemLoc(0x4930304B, udg_IG_Point)
        endif
    endif
    udg_LightIterations = udg_LightIterations + udg_ChestDust
    EnableTrigger(gg_trg_Orbs_Spawn)
    RemoveLocation(udg_IG_Point)
endfunction
function InitTrig_Chest_Reward
    gg_trg_Chest_Reward = CreateTrigger()
    TriggerAddAction(gg_trg_Chest_Reward, function Trig_Chest_Reward_Actions)
endfunction
function Trig_Trap_Effect_Conditions returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303039) then
        return false
    endif
    if not (GetSpellAbilityId() == 0x4130344C) then
        return false
    endif
    return true
endfunction
function Trig_Trap_Effect_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Thunder Slam.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Trap_Effect
    gg_trg_Trap_Effect = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Trap_Effect, Player(11), EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Trap_Effect, Condition(function Trig_Trap_Effect_Conditions))
    TriggerAddAction(gg_trg_Trap_Effect, function Trig_Trap_Effect_Actions)
endfunction
function Trig_QG_Generate_Func003Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func003Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func003Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func003C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func005Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func005Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func005Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Func005C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_QG_Generate_Actions
    udg_RandomNumber = GetRandomInt(1, 4)
    if Trig_QG_Generate_Func003C() then
        udg_QG_Count[1] = 0
        udg_RandomNumber = GetRandomInt(40, 80)
        udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
        udg_QG_ObjectiveState[1] = 1
        udg_QG_CountMax[1] = udg_RandomNumber
        udg_QG_ObjectiveName[1] = "Убито монстров "
        udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
    else
        if Trig_QG_Generate_Func003Func001C() then
            udg_QG_Count[2] = 0
            udg_RandomNumber = GetRandomInt(1, 2)
            udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
            udg_QG_ObjectiveState[1] = 2
            udg_QG_CountMax[2] = udg_RandomNumber
            udg_QG_ObjectiveName[1] = "Пройдено подземелий "
            udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
        else
            if Trig_QG_Generate_Func003Func001Func001C() then
                udg_QG_Count[3] = 0
                udg_RandomNumber = GetRandomInt(2, 4)
                udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
                udg_QG_ObjectiveState[1] = 3
                udg_QG_CountMax[3] = udg_RandomNumber
                udg_QG_ObjectiveName[1] = "Пройдено арен Эдемора "
                udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
            else
                if Trig_QG_Generate_Func003Func001Func001Func001C() then
                    udg_QG_Count[4] = 0
                    udg_RandomNumber = GetRandomInt(2, 6)
                    udg_QG_ObjectiveStateMax[1] = udg_RandomNumber
                    udg_QG_ObjectiveState[1] = 4
                    udg_QG_CountMax[4] = udg_RandomNumber
                    udg_QG_ObjectiveName[1] = "Открыто сундуков "
                    udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
                endif
            endif
        endif
    endif
    udg_RandomNumber = GetRandomInt(1, 4)
    if Trig_QG_Generate_Func005C() then
        udg_QG_Count[5] = 0
        udg_RandomNumber = GetRandomInt(1, 2)
        udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
        udg_QG_ObjectiveState[2] = 5
        udg_QG_CountMax[5] = udg_RandomNumber
        udg_QG_ObjectiveName[2] = "Убито боссов "
        udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
    else
        if Trig_QG_Generate_Func005Func001C() then
            udg_QG_Count[6] = 0
            udg_RandomNumber = GetRandomInt(5, 10)
            udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
            udg_QG_ObjectiveState[2] = 6
            udg_QG_CountMax[6] = udg_RandomNumber
            udg_QG_ObjectiveName[2] = "Распылено предметов "
            udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
        else
            if Trig_QG_Generate_Func005Func001Func001C() then
                udg_QG_Count[7] = 0
                udg_RandomNumber = GetRandomInt(40, 80)
                udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
                udg_QG_ObjectiveState[2] = 7
                udg_QG_CountMax[7] = udg_RandomNumber
                udg_QG_ObjectiveName[2] = "Применено навыков "
                udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
            else
                if Trig_QG_Generate_Func005Func001Func001Func001C() then
                    udg_QG_Count[8] = 0
                    udg_RandomNumber = GetRandomInt(2, 4)
                    udg_QG_ObjectiveStateMax[2] = udg_RandomNumber
                    udg_QG_ObjectiveState[2] = 8
                    udg_QG_CountMax[8] = udg_RandomNumber
                    udg_QG_ObjectiveName[2] = "Изучено секретов "
                    udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
                endif
            endif
        endif
    endif
    PlaySoundBJ(gg_snd_NewQuest)
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6810", "Текущий коэффициент получения опыта и Света: |cFF00FF00" + R2SW(udg_EX_Rate, 1, 1), "ReplaceableTextures\\CommandButtons\\BTNArcturus.blp")
    CreateQuestItemBJ(GetLastCreatedQuestBJ(), udg_QG_Objective[1])
    udg_QG_Requirement[1] = GetLastCreatedQuestItemBJ()
    CreateQuestItemBJ(GetLastCreatedQuestBJ(), udg_QG_Objective[2])
    udg_QG_Requirement[2] = GetLastCreatedQuestItemBJ()
    DisplayTimedTextToForce(GetPlayersAll(), 10.00, udg_QG_Objective[1])
    DisplayTimedTextToForce(GetPlayersAll(), 10.00, udg_QG_Objective[2])
    EnableTrigger(gg_trg_QG_Completion_Check)
endfunction
function InitTrig_QG_Generate
    gg_trg_QG_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_QG_Generate, function Trig_QG_Generate_Actions)
endfunction
function Trig_QG_Completion_Check_Func001C returns boolean
    if not (udg_QG_Count[udg_QG_ObjectiveState[1]] >= udg_QG_ObjectiveStateMax[1]) then
        return false
    endif
    if not (udg_QG_Count[udg_QG_ObjectiveState[2]] >= udg_QG_ObjectiveStateMax[2]) then
        return false
    endif
    return true
endfunction
function Trig_QG_Completion_Check_Actions
    if Trig_QG_Completion_Check_Func001C() then
        DestroyQuestBJ(GetLastCreatedQuestBJ())
        DisplayTimedTextToForce(GetPlayersAll(), 10.00, "TRIGSTR_6809")
        udg_EX_Rate = udg_EX_Rate + 0.10
        udg_QG_QuestCompleted = udg_QG_QuestCompleted + 1
        ConditionalTriggerExecute(gg_trg_QG_Generate)
    endif
endfunction
function InitTrig_QG_Completion_Check
    gg_trg_QG_Completion_Check = CreateTrigger()
    DisableTrigger(gg_trg_QG_Completion_Check)
    TriggerRegisterTimerEventPeriodic(gg_trg_QG_Completion_Check, 1.00)
    TriggerAddAction(gg_trg_QG_Completion_Check, function Trig_QG_Completion_Check_Actions)
endfunction
function Trig_QG_Change_Text_Actions
    udg_QG_Objective[1] = udg_QG_ObjectiveName[1] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[1]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[1]])))
    udg_QG_Objective[2] = udg_QG_ObjectiveName[2] + (I2S(udg_QG_Count[udg_QG_ObjectiveState[2]]) + ("/" + I2S(udg_QG_CountMax[udg_QG_ObjectiveState[2]])))
    QuestItemSetDescriptionBJ(udg_QG_Requirement[1], udg_QG_Objective[1])
    QuestItemSetDescriptionBJ(udg_QG_Requirement[2], udg_QG_Objective[2])
endfunction
function InitTrig_QG_Change_Text
    gg_trg_QG_Change_Text = CreateTrigger()
    TriggerAddAction(gg_trg_QG_Change_Text, function Trig_QG_Change_Text_Actions)
endfunction
function Trig_Creep_Kill_Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x48303148) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func002C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x48303030) then
        return false
    endif
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(1)) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func002Func001C returns boolean
    if GetOwningPlayer(GetTriggerUnit()) == Player(11) then
        return true
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Func003Func002Func002C returns boolean
    if GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1 then
        return true
    endif
    if GetUnitAbilityLevelSwapped(0x41303559, GetTriggerUnit()) == 1 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Func003Func002C returns boolean
    if not Trig_Creep_Kill_Func003Func002Func001C() then
        return false
    endif
    if not Trig_Creep_Kill_Func003Func002Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func001C returns boolean
    if not (GetRandomInt(1, 5) == 1) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x6E303038) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func002Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303034) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func002C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303035) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func002C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303038) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005Func002C returns boolean
    if not (not udg_Difficulty_Unlocked[1]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005Func003Func001C returns boolean
    if not (not udg_Difficulty_Unlocked[2]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005Func003Func002C returns boolean
    if not (not udg_CC_SecretUnlocked[20]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005Func003C returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005Func004C returns boolean
    if not (not udg_CC_SecretUnlocked[5]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func005C returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E30304C) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func018Func003C returns boolean
    if not GetBooleanAnd(udg_RandomNumber >= 2, udg_RandomNumber <= 4) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003Func018C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func003C returns boolean
    if not (GetTriggerUnit() == udg_EM_BossUnit) then
        return false
    endif
    if not (GetUnitTypeId(udg_EM_BossUnit) != 0x6E303038) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func004Func001C returns boolean
    if not (not udg_EM_BossRoom) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func004Func002Func002C returns boolean
    if not (not udg_EM_BossRoom) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func004Func002C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func004Func003C returns boolean
    if not (GetRandomInt(1, 100) >= 80 - 1 * udg_ART[3]) then
        return false
    endif
    if not (GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func004C returns boolean
    if not Trig_Creep_Kill_Func003Func012Func004Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012Func006Func004C returns boolean
    if GetTriggerUnit() == udg_ChestKeyOwner[1] then
        return true
    endif
    if GetTriggerUnit() == udg_ChestKeyOwner[2] then
        return true
    endif
    if GetTriggerUnit() == udg_ChestKeyOwner[3] then
        return true
    endif
    if GetTriggerUnit() == udg_ChestKeyOwner[4] then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Func003Func012Func006C returns boolean
    if not Trig_Creep_Kill_Func003Func012Func006Func004C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003Func012C returns boolean
    if not (not udg_Artefactorium) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Func003C returns boolean
    if not Trig_Creep_Kill_Func003Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Actions
    if Trig_Creep_Kill_Func001C() then
        GroupRemoveUnitSimple(GetTriggerUnit(), udg_FollowersGroup)
        RemoveUnit(GetTriggerUnit())
        udg_Point = GetUnitLoc(GetTriggerUnit())
        AddSpecialEffectLocBJ(udg_Point, "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    endif
    if Trig_Creep_Kill_Func002C() then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        AddSpecialEffectLocBJ(udg_Point, "Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
        RemoveUnit(GetTriggerUnit())
    endif
    if Trig_Creep_Kill_Func003C() then
        udg_FadeUnitKey = GetHandleId(GetTriggerUnit())
        GroupAddUnitSimple(GetTriggerUnit(), udg_FadeSystemGroup)
        SaveRealBJ(0.00, udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
        SaveRealBJ(100.00, udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)
        SaveRealBJ(2.50, udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash)
        SaveBooleanBJ(false, udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
        EnableTrigger(gg_trg_Fade_Loop)
        RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetDyingUnit())])
        DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
        if Trig_Creep_Kill_Func003Func012C() then
            if Trig_Creep_Kill_Func003Func012Func001C() then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateItemLoc(udg_CC_IngredientItem[GetUnitLevel(GetTriggerUnit())], udg_Point)
                RemoveLocation(udg_Point)
            endif
            if Trig_Creep_Kill_Func003Func012Func002C() then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbilityBJ(0x41303356, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(2.00, 0x42544C46, GetLastCreatedUnit())
                IssueImmediateOrderBJ(GetLastCreatedUnit(), "roar")
            else
                if Trig_Creep_Kill_Func003Func012Func002Func001C() then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    CreateNUnitsAtLoc(3, 0x6E30304D, Player(11), udg_Point, bj_UNIT_FACING)
                    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Small.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    RemoveLocation(udg_Point)
                endif
            endif
            if Trig_Creep_Kill_Func003Func012Func003C() then
                DisableTrigger(gg_trg_Boss_Creep_Spawn)
                if Trig_Creep_Kill_Func003Func012Func003Func005C() then
                    if Trig_Creep_Kill_Func003Func012Func003Func005Func002C() then
                        udg_Difficulty_Unlocked[1] = true
                        udg_TierUnlocked = 1
                        DisplayTimedTextToForce(GetPlayersAll(), 30, "TRIGSTR_6053")
                        udg_IG_Point = GetUnitLoc(udg_IG_Monster)
                        udg_IG_ItemQuality = 3
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    endif
                    if Trig_Creep_Kill_Func003Func012Func003Func005Func004C() then
                        udg_Point = GetUnitLoc(udg_Arct)
                        CreateItemLoc(0x49303135, udg_Point)
                        RemoveLocation(udg_Point)
                    endif
                else
                    if Trig_Creep_Kill_Func003Func012Func003Func005Func003C() then
                        if Trig_Creep_Kill_Func003Func012Func003Func005Func003Func001C() then
                            udg_Difficulty_Unlocked[2] = true
                            udg_Difficulty_Unlocked[3] = true
                            udg_TierUnlocked = 2
                            DisplayTimedTextToForce(GetPlayersAll(), 30, "TRIGSTR_6049")
                            udg_IG_Point = GetUnitLoc(udg_IG_Monster)
                            udg_IG_ItemQuality = 3
                            ConditionalTriggerExecute(gg_trg_IG_Generate)
                        endif
                        if Trig_Creep_Kill_Func003Func012Func003Func005Func003Func002C() then
                            udg_Point = GetUnitLoc(udg_Arct)
                            CreateItemLoc(0x49303050, udg_Point)
                            RemoveLocation(udg_Point)
                        endif
                    endif
                endif
                DisplayTimedTextToForce(GetPlayersAll(), 30.00, "TRIGSTR_5339")
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 4
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_EM_BossDead[GetForLoopIndexA()] = true
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                ConditionalTriggerExecute(gg_trg_Boss_Kill_Check)
                EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                EnableTrigger(gg_trg_Escape_Dialog)
                AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                udg_IG_Point = GetUnitLoc(udg_Arct)
                udg_RandomNumber = GetRandomInt(1, 10)
                AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                if Trig_Creep_Kill_Func003Func012Func003Func018C() then
                    udg_IG_ItemQuality = 3
                    ConditionalTriggerExecute(gg_trg_IG_Generate)
                else
                    if Trig_Creep_Kill_Func003Func012Func003Func018Func003C() then
                        udg_IG_ItemQuality = 2
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    else
                        udg_IG_ItemQuality = 1
                        ConditionalTriggerExecute(gg_trg_IG_Generate)
                    endif
                endif
                RemoveLocation(udg_Point)
            else
                if Trig_Creep_Kill_Func003Func012Func003Func002C() then
                    ConditionalTriggerExecute(gg_trg_Ending_Init)
                endif
            endif
            if Trig_Creep_Kill_Func003Func012Func004C() then
                if Trig_Creep_Kill_Func003Func012Func004Func001C() then
                    udg_IG_Monster = GetTriggerUnit()
                    ConditionalTriggerExecute(gg_trg_Creep_Kill_Reward)
                endif
            else
                if Trig_Creep_Kill_Func003Func012Func004Func002C() then
                    if Trig_Creep_Kill_Func003Func012Func004Func002Func002C() then
                        udg_RewardDustReal = udg_RewardDustReal + 1.00
                        ConditionalTriggerExecute(gg_trg_Creep_Kill_Recipes)
                        udg_QG_Count[1] = udg_QG_Count[1] + 1
                        ConditionalTriggerExecute(gg_trg_QG_Change_Text)
                    endif
                endif
            endif
            if Trig_Creep_Kill_Func003Func012Func006C() then
                udg_Point = GetUnitLoc(GetTriggerUnit())
                CreateItemLoc(0x4930304D, udg_Point)
                RemoveLocation(udg_Point)
            endif
        endif
    endif
endfunction
function InitTrig_Creep_Kill
    gg_trg_Creep_Kill = CreateTrigger()
    DisableTrigger(gg_trg_Creep_Kill)
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddAction(gg_trg_Creep_Kill, function Trig_Creep_Kill_Actions)
endfunction
function Trig_Creep_Exp_Func001Func001C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303559, GetTriggerUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Exp_Func001C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Exp_Actions
    if Trig_Creep_Exp_Func001C() then
        AddHeroXPSwapped(R2I(10.00 * udg_EX_Rate), udg_Arct, false)
    else
        if Trig_Creep_Exp_Func001Func001C() then
            AddHeroXPSwapped(R2I(20.00 * udg_EX_Rate), udg_Arct, false)
        endif
    endif
endfunction
function InitTrig_Creep_Exp
    gg_trg_Creep_Exp = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Exp, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddAction(gg_trg_Creep_Exp, function Trig_Creep_Exp_Actions)
endfunction
function Trig_Creep_Kill_Reward_Func001Func003Func001C returns boolean
    if not GetBooleanAnd(udg_IG_RandomNumber > 85, udg_IG_RandomNumber < 94) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Reward_Func001Func003C returns boolean
    if not (udg_IG_RandomNumber <= 85) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Reward_Func001C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Reward_Actions
    if Trig_Creep_Kill_Reward_Func001C() then
        udg_RandomNumber = GetRandomInt(2, 4)
        udg_RewardDustReal = udg_RewardDustReal + I2R(udg_RandomNumber)
        udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
        udg_LightIterations = udg_LightIterations + udg_RandomNumber
        EnableTrigger(gg_trg_Orbs_Spawn)
    else
        udg_IG_RandomNumber = GetRandomInt(1, 100)
        udg_IG_Point = GetUnitLoc(udg_IG_Monster)
        if Trig_Creep_Kill_Reward_Func001Func003C() then
            udg_IG_ItemQuality = 1
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if Trig_Creep_Kill_Reward_Func001Func003Func001C() then
                udg_IG_ItemQuality = 2
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            else
                udg_IG_ItemQuality = 3
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
        AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
endfunction
function InitTrig_Creep_Kill_Reward
    gg_trg_Creep_Kill_Reward = CreateTrigger()
    TriggerAddAction(gg_trg_Creep_Kill_Reward, function Trig_Creep_Kill_Reward_Actions)
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func001C returns boolean
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303032 then
        return true
    endif
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303033 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func001C returns boolean
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303031 then
        return true
    endif
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303030 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303054) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[19]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303056) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[18]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303050) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[16]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E30305A) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[15]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E30304F) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[14]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303052) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[12]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303041) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[11]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303051) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[10]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303055) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[9]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E30304B) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[8]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E303043) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[7]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E30304E) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[6]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func002C returns boolean
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303035 then
        return true
    endif
    if GetUnitTypeId(GetDyingUnit()) == 0x6E303034 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003C returns boolean
    if not Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func002C() then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[4]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003Func003C returns boolean
    if not Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func001C() then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[3]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002Func003C returns boolean
    if not (GetUnitTypeId(GetDyingUnit()) == 0x6E30304A) then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[2]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001Func002C returns boolean
    if not Trig_Creep_Kill_Recipes_Func001Func002Func001C() then
        return false
    endif
    if not (not udg_CC_SecretUnlocked[1]) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 2) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Kill_Recipes_Actions
    if Trig_Creep_Kill_Recipes_Func001C() then
        udg_Point = GetUnitLoc(GetDyingUnit())
        if Trig_Creep_Kill_Recipes_Func001Func002C() then
            CreateItemLoc(0x49303137, udg_Point)
        else
            if Trig_Creep_Kill_Recipes_Func001Func002Func003C() then
                CreateItemLoc(0x49303132, udg_Point)
            else
                if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003C() then
                    CreateItemLoc(0x49303134, udg_Point)
                else
                    if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003C() then
                        CreateItemLoc(0x49303136, udg_Point)
                    else
                        if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001C() then
                            CreateItemLoc(0x49303037, udg_Point)
                        else
                            if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001C() then
                                CreateItemLoc(0x49303038, udg_Point)
                            else
                                if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001C() then
                                    CreateItemLoc(0x49303039, udg_Point)
                                else
                                    if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001C() then
                                        CreateItemLoc(0x49303041, udg_Point)
                                    else
                                        if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001C() then
                                            CreateItemLoc(0x49303042, udg_Point)
                                        else
                                            if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001C() then
                                                CreateItemLoc(0x49303043, udg_Point)
                                            else
                                                if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001C() then
                                                    CreateItemLoc(0x49303044, udg_Point)
                                                else
                                                    if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004C() then
                                                        CreateItemLoc(0x49303048, udg_Point)
                                                    else
                                                        if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001C() then
                                                            CreateItemLoc(0x49303049, udg_Point)
                                                        else
                                                            if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001C() then
                                                                CreateItemLoc(0x4930304A, udg_Point)
                                                            else
                                                                if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001Func001C() then
                                                                    CreateItemLoc(0x4930304E, udg_Point)
                                                                else
                                                                    if Trig_Creep_Kill_Recipes_Func001Func002Func003Func003Func003Func001Func001Func001Func001Func001Func001Func001Func004Func001Func001Func001Func001C() then
                                                                        CreateItemLoc(0x4930304F, udg_Point)
                                                                    endif
                                                                endif
                                                            endif
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
        RemoveLocation(udg_Point)
    endif
endfunction
function InitTrig_Creep_Kill_Recipes
    gg_trg_Creep_Kill_Recipes = CreateTrigger()
    TriggerAddAction(gg_trg_Creep_Kill_Recipes, function Trig_Creep_Kill_Recipes_Actions)
endfunction
function Trig_Creep_Skills_Cast_Func004C returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(11)) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x68303039) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x6E303053) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) != 0x68303134) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Conditions returns boolean
    if not Trig_Creep_Skills_Cast_Func004C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func003Func006C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E30305A) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func003C returns boolean
    if not (GetTerrainTypeBJ(udg_Point2) != 0x4972626B) then
        return false
    endif
    if not (GetTerrainTypeBJ(udg_Point2) != 0x58626C6D) then
        return false
    endif
    if not (GetTerrainTypeBJ(udg_Point2) != 0x56737470) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007Func001Func007C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303054) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303551) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007C returns boolean
    if not (GetSpellAbilityId() == 0x41303231) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303639) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001Func007C returns boolean
    if not (GetSpellAbilityId() == 0x4130354A) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303232) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Func005Func002C returns boolean
    if GetSpellAbilityId() == 0x41303139 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303456 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Cast_Func005C returns boolean
    if not Trig_Creep_Skills_Cast_Func005Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Cast_Actions
    udg_Combat = true
    StartTimerBJ(udg_CO_CombatTimer, false, 6.50)
    EnableTrigger(gg_trg_Combo_Ability_Use)
    if Trig_Creep_Skills_Cast_Func005C() then
        RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())] = GetUnitLoc(GetSpellTargetUnit())
        DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
        AddSpecialEffectTargetUnitBJ("hand right", GetTriggerUnit(), "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
        udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())] = GetLastCreatedEffectBJ()
    else
        if Trig_Creep_Skills_Cast_Func005Func001C() then
            RemoveLocation(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())] = GetUnitLoc(GetSpellTargetUnit())
            DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
            AddSpecialEffectTargetUnitBJ("hand right", GetTriggerUnit(), "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
            udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())] = GetLastCreatedEffectBJ()
        else
            if Trig_Creep_Skills_Cast_Func005Func001Func007C() then
                IssueImmediateOrderBJ(GetTriggerUnit(), "whirlwind")
                IssueTargetOrderBJ(GetTriggerUnit(), "smart", udg_Arct)
            else
                if Trig_Creep_Skills_Cast_Func005Func001Func007Func001C() then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    udg_Point2 = PolarProjectionBJ(udg_Point, 350.00, GetRandomDirectionDeg())
                    if Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func003C() then
                        SetUnitPositionLoc(GetTriggerUnit(), udg_Point2)
                        AddSpecialEffectLocBJ(udg_Point2, "Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl")
                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                        if Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func003Func006C() then
                            CreateNUnitsAtLoc(1, 0x6830314B, Player(11), udg_Point, bj_UNIT_FACING)
                        else
                            CreateNUnitsAtLoc(1, 0x6830314C, Player(11), udg_Point, bj_UNIT_FACING)
                        endif
                        UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
                        IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
                    else
                        UnitResetCooldown(GetTriggerUnit())
                        IssuePointOrderLocBJ(GetTriggerUnit(), "move", udg_Point)
                    endif
                    RemoveLocation(udg_Point)
                    RemoveLocation(udg_Point2)
                else
                    if Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007C() then
                        GroupAddUnitSimple(GetTriggerUnit(), udg_FallenGroup)
                        EnableTrigger(gg_trg_Creep_Fallen_Spawn)
                    else
                        if Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007Func001C() then
                            udg_CO_Point = GetUnitLoc(GetSpellAbilityUnit())
                            udg_CO_Point2 = PolarProjectionBJ(udg_CO_Point, 70.00, GetRandomDirectionDeg())
                            CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_CO_Point2, bj_UNIT_FACING)
                            UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
                            RemoveLocation(udg_CO_Point)
                            RemoveLocation(udg_CO_Point2)
                            if Trig_Creep_Skills_Cast_Func005Func001Func007Func001Func007Func001Func007C() then
                                SetUnitManaBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) + 15.00)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    CreateTextTagUnitBJ("TRIGSTR_6394", GetTriggerUnit(), 0, 16.00, 100.00, 0.00, 0.00, 0)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 30.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.80)
endfunction
function InitTrig_Creep_Skills_Cast
    gg_trg_Creep_Skills_Cast = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Skills_Cast, EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Creep_Skills_Cast, Condition(function Trig_Creep_Skills_Cast_Conditions))
    TriggerAddAction(gg_trg_Creep_Skills_Cast, function Trig_Creep_Skills_Cast_Actions)
endfunction
function Trig_Creep_Skills_Conditions returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func005Func001C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303035 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E30304A then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func005Func002Func001Func001C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E30304E then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x4E303133 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func005Func002Func001Func002C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303041) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func005Func002Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func005Func002Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func005Func002C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303033) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func005C returns boolean
    if not Trig_Creep_Skills_Func003Func005Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func008Func004Func004Func001C returns boolean
    if not (udg_CreepSpellType == 1) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func008Func004Func004C returns boolean
    if not (udg_CreepSpellType == 2) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func008Func004C returns boolean
    if not (udg_CreepSpellType == 4) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func008C returns boolean
    if not (udg_CreepSpellType == 3) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func010Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func010Func001Func002C returns boolean
    if not (udg_CreepSpellType == 4) then
        return false
    endif
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func010Func001Func005C returns boolean
    if not (udg_CreepSpellType == 3) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func010Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func010Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func010A
    if Trig_Creep_Skills_Func003Func010Func001C() then
        udg_AbilityPower = 40.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
        if Trig_Creep_Skills_Func003Func010Func001Func005C() then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303143, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "entanglingroots", udg_Arct)
            RemoveLocation(udg_Point)
        endif
    else
        if Trig_Creep_Skills_Func003Func010Func001Func002C() then
            udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
            SetUnitLifeBJ(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()) + udg_AbilityPower)
        endif
    endif
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001Func002Func003C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 73) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001Func002C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 72) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001C returns boolean
    if not (GetUnitUserData(GetTriggerUnit()) == 71) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A
    if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003Func001C() then
        udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
    endif
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303641) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007A
    if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007Func001C() then
        udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
    endif
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002C returns boolean
    if not (GetSpellAbilityId() == 0x41303356) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303541) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func002C returns boolean
    if GetSpellAbilityId() == 0x4130354C then
        return true
    endif
    if GetSpellAbilityId() == 0x41303546 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001Func011C returns boolean
    if not (GetSpellAbilityId() == 0x41303546) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func001Func001Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func006Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func006Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func001Func006Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func001Func006A
    if Trig_Creep_Skills_Func003Func012Func001Func006Func001C() then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], bj_UNIT_FACING)
        UnitAddAbilityBJ(0x41303457, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        IssueImmediateOrderBJ(GetLastCreatedUnit(), "roar")
    endif
endfunction
function Trig_Creep_Skills_Func003Func012Func001C returns boolean
    if not (GetSpellAbilityId() == 0x41303456) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func004Func001C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303030 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303052 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func004Func007C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(0)) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func004C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func006Func001Func004Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func005Func007C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303050 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x4E303132 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001Func005C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func006Func001Func005Func007C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func006Func001C returns boolean
    if not Trig_Creep_Skills_Func003Func012Func006Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003Func012Func006A
    if Trig_Creep_Skills_Func003Func012Func006Func001C() then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        if Trig_Creep_Skills_Func003Func012Func006Func001Func004C() then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303230, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", GetEnumUnit())
            if Trig_Creep_Skills_Func003Func012Func006Func001Func004Func007C() then
                CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0.00, 70.00, 100.00, 0.00)
            endif
            RemoveLocation(udg_Point)
        endif
        if Trig_Creep_Skills_Func003Func012Func006Func001Func005C() then
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbilityBJ(0x41303637, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
        endif
    endif
endfunction
function Trig_Creep_Skills_Func003Func012C returns boolean
    if not (GetSpellAbilityId() == 0x41303232) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Func003C returns boolean
    if not (GetSpellAbilityId() == 0x41303139) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Skills_Actions
    DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
    if Trig_Creep_Skills_Func003C() then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        RemoveLocation(udg_Point)
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        if Trig_Creep_Skills_Func003Func005C() then
            UnitAddAbilityBJ(0x41303355, GetLastCreatedUnit())
            udg_CreepSpellType = 1
        else
            if Trig_Creep_Skills_Func003Func005Func002C() then
                UnitAddAbilityBJ(0x4130334E, GetLastCreatedUnit())
                udg_CreepSpellType = 2
            else
                if Trig_Creep_Skills_Func003Func005Func002Func001C() then
                    UnitAddAbilityBJ(0x41303142, GetLastCreatedUnit())
                    udg_CreepSpellType = 3
                else
                    if Trig_Creep_Skills_Func003Func005Func002Func001Func002C() then
                        UnitAddAbilityBJ(0x41303545, GetLastCreatedUnit())
                        udg_CreepSpellType = 4
                    endif
                endif
            endif
        endif
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        TriggerSleepAction(0.70)
        if Trig_Creep_Skills_Func003Func008C() then
            udg_UnitGroup = GetUnitsInRangeOfLocAll(140.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        else
            udg_UnitGroup = GetUnitsInRangeOfLocAll(250.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
            if Trig_Creep_Skills_Func003Func008Func004C() then
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
            else
                if Trig_Creep_Skills_Func003Func008Func004Func004C() then
                    AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "war3mapImported\\ShadowAssault.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                else
                    if Trig_Creep_Skills_Func003Func008Func004Func004Func001C() then
                        SetTerrainTypeBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], 0x43706F73, -1, 1, 0)
                    endif
                endif
            endif
        endif
        RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func010A)
        DestroyGroup(udg_UnitGroup)
    else
        if Trig_Creep_Skills_Func003Func012C() then
            udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            AddSpecialEffectLocBJ(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            RemoveLocation(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func006A)
            DestroyGroup(udg_UnitGroup)
        else
            if Trig_Creep_Skills_Func003Func012Func001C() then
                udg_UnitGroup = GetUnitsInRangeOfLocAll(120.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                SetUnitPositionLoc(GetTriggerUnit(), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
                ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func006A)
                RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
            else
                if Trig_Creep_Skills_Func003Func012Func001Func001C() then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
                    UnitApplyTimedLifeBJ(3.00, 0x42544C46, GetLastCreatedUnit())
                    udg_Point2 = GetUnitLoc(GetSpellTargetUnit())
                    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
                    RemoveLocation(udg_Point)
                    RemoveLocation(udg_Point2)
                    if Trig_Creep_Skills_Func003Func012Func001Func001Func011C() then
                        udg_BL_Idol = true
                    else
                        udg_BL_Idol = false
                    endif
                else
                    if Trig_Creep_Skills_Func003Func012Func001Func001Func001C() then
                        if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001C() then
                            SetUnitUserData(GetTriggerUnit(), 72)
                            UnitAddAbilityBJ(0x41303535, GetTriggerUnit())
                        else
                            if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001Func002C() then
                                SetUnitUserData(GetTriggerUnit(), 73)
                                UnitRemoveAbilityBJ(0x41303535, GetTriggerUnit())
                                UnitAddAbilityBJ(0x41303536, GetTriggerUnit())
                            else
                                if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func001Func002Func003C() then
                                    UnitRemoveAbilityBJ(0x41303536, GetTriggerUnit())
                                    UnitAddAbilityBJ(0x41303539, GetTriggerUnit())
                                endif
                            endif
                        endif
                    else
                        if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002C() then
                            udg_Point = GetUnitLoc(GetTriggerUnit())
                            SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, 2, 0)
                            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Blight Missile.mdx")
                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                            udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Point)
                            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func007A)
                            RemoveLocation(udg_Point)
                        else
                            if Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001C() then
                                udg_Point = GetUnitLoc(GetTriggerUnit())
                                udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Point)
                                ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A)
                                RemoveLocation(udg_Point)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Creep_Skills
    gg_trg_Creep_Skills = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Skills, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Creep_Skills, Condition(function Trig_Creep_Skills_Conditions))
    TriggerAddAction(gg_trg_Creep_Skills, function Trig_Creep_Skills_Actions)
endfunction
function Trig_Creep_Attacked_Func001Func001Func001C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E30305A then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x4E303133 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Attacked_Func001Func001C returns boolean
    if not Trig_Creep_Attacked_Func001Func001Func001C() then
        return false
    endif
    if not (GetRandomInt(1, 3) == 1) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) > 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Attacked_Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x6E303055) then
        return false
    endif
    if not (GetRandomInt(1, 5) == 1) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) > 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Attacked_Actions
    if Trig_Creep_Attacked_Func001C() then
        IssueImmediateOrderBJ(GetTriggerUnit(), "tranquility")
    else
        if Trig_Creep_Attacked_Func001Func001C() then
            IssueTargetOrderBJ(GetTriggerUnit(), "heal", GetTriggerUnit())
        endif
    endif
endfunction
function InitTrig_Creep_Attacked
    gg_trg_Creep_Attacked = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Creep_Attacked, Player(11), EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Creep_Attacked, function Trig_Creep_Attacked_Actions)
endfunction
function Trig_Creep_Attacking_Func001Func004C returns boolean
    if not (GetUnitTypeId(GetAttacker()) == 0x6E303047) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Attacking_Func001Func010C returns boolean
    if GetUnitTypeId(GetAttacker()) == 0x6E303056 then
        return true
    endif
    if GetUnitTypeId(GetAttacker()) == 0x6E303047 then
        return true
    endif
    return false
endfunction
function Trig_Creep_Attacking_Func001C returns boolean
    if not Trig_Creep_Attacking_Func001Func010C() then
        return false
    endif
    return true
endfunction
function Trig_Creep_Attacking_Actions
    if Trig_Creep_Attacking_Func001C() then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = GetUnitLoc(GetAttacker())
        CreateNUnitsAtLoc(1, 0x68303134, Player(11), udg_Point2, bj_UNIT_FACING)
        if Trig_Creep_Attacking_Func001Func004C() then
            SetUnitUserData(GetLastCreatedUnit(), 22)
        endif
        UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
endfunction
function InitTrig_Creep_Attacking
    gg_trg_Creep_Attacking = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Creep_Attacking, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Creep_Attacking, function Trig_Creep_Attacking_Actions)
endfunction
function Trig_Creep_Fallen_End_Cast_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303231) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Fallen_End_Cast_Actions
    GroupRemoveUnitSimple(GetTriggerUnit(), udg_FallenGroup)
endfunction
function InitTrig_Creep_Fallen_End_Cast
    gg_trg_Creep_Fallen_End_Cast = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Fallen_End_Cast, EVENT_PLAYER_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Creep_Fallen_End_Cast, Condition(function Trig_Creep_Fallen_End_Cast_Conditions))
    TriggerAddAction(gg_trg_Creep_Fallen_End_Cast, function Trig_Creep_Fallen_End_Cast_Actions)
endfunction
function Trig_Creep_Fallen_Spawn_Func001A
    udg_Point = GetUnitLoc(GetEnumUnit())
    udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(100.00, 200.00), GetRandomDirectionDeg())
    CreateNUnitsAtLoc(1, 0x68303133, Player(11), udg_Point2, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    udg_Point = GetUnitLoc(udg_Arct)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
    RemoveLocation(udg_Point)
endfunction
function Trig_Creep_Fallen_Spawn_Func002C returns boolean
    if not (CountUnitsInGroup(udg_FallenGroup) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Creep_Fallen_Spawn_Actions
    ForGroupBJ(udg_FallenGroup, function Trig_Creep_Fallen_Spawn_Func001A)
    if Trig_Creep_Fallen_Spawn_Func002C() then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Creep_Fallen_Spawn
    gg_trg_Creep_Fallen_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Creep_Fallen_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Creep_Fallen_Spawn, 0.50)
    TriggerAddAction(gg_trg_Creep_Fallen_Spawn, function Trig_Creep_Fallen_Spawn_Actions)
endfunction
function Trig_Izurods_Damage_Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_LIFE, GetTriggerUnit()) <= I2R(udg_RandomNumber)) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) == 70) then
        return false
    endif
    return true
endfunction
function Trig_Izurods_Damage_Func001C returns boolean
    if not (GetUnitTypeId(udg_DamageEventTarget) == 0x6E30304F) then
        return false
    endif
    return true
endfunction
function Trig_Izurods_Damage_Func002C returns boolean
    if not UnitHasBuffBJ(GetTriggerUnit(), 0x42486162) then
        return false
    endif
    return true
endfunction
function Trig_Izurods_Damage_Actions
    if Trig_Izurods_Damage_Func001C() then
        udg_RandomNumber = R2I(GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetTriggerUnit())) * 85
        udg_RandomNumber = udg_RandomNumber / 100
        if Trig_Izurods_Damage_Func001Func003C() then
            SetUnitUserData(GetTriggerUnit(), 71)
            UnitRemoveBuffBJ(0x42303045, GetTriggerUnit())
            ResetUnitAnimation(GetTriggerUnit())
            AddSpecialEffectTargetUnitBJ("chest", GetTriggerUnit(), "war3mapImported\\StompRed.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
        endif
    endif
    if Trig_Izurods_Damage_Func002C() then
        SetUnitManaBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) + 10.00)
    endif
endfunction
function InitTrig_Izurods_Damage
    gg_trg_Izurods_Damage = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Izurods_Damage, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddAction(gg_trg_Izurods_Damage, function Trig_Izurods_Damage_Actions)
endfunction
function Trig_Flying_Missile_Setings_Conditions returns boolean
    if not (0x4130354B == GetSpellAbilityId()) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func003C returns boolean
    if not (udg_BL_Skip == 0) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019Func001Func001Func001Func009Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303149) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019Func001Func001Func001Func009C returns boolean
    if not udg_BL_Idol then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019Func001Func001Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303039) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) == 33) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019Func001Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303134) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) == 22) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303134) then
        return false
    endif
    if not (GetUnitUserData(GetTriggerUnit()) != 22) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Func019C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303133) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Setings_Actions
    if Trig_Flying_Missile_Setings_Func003C() then
        EnableTrigger(gg_trg_Flying_Missile_Loop)
    endif
    udg_BL_Skip = udg_BL_Skip + 1
    udg_BL_Times = udg_BL_Times + 1
    udg_BL_Off[udg_BL_Times] = true
    udg_BL_Hero[udg_BL_Times] = GetSpellAbilityUnit()
    udg_BL_Point[0] = GetUnitLoc(GetSpellAbilityUnit())
    udg_BL_Point[1] = GetSpellTargetLoc()
    udg_BL_Angle[udg_BL_Times] = AngleBetweenPoints(udg_BL_Point[0], udg_BL_Point[1])
    udg_BL_Distance[udg_BL_Times] = 1000.00
    udg_BL_Speed[udg_BL_Times] = 11.25
    udg_BL_AoE[udg_BL_Times] = 100.00
    udg_BL_Collision[udg_BL_Times] = 50.00
    CreateNUnitsAtLoc(1, 0x6E303053, GetOwningPlayer(udg_BL_Hero[udg_BL_Times]), udg_BL_Point[0], udg_BL_Angle[udg_BL_Times])
    udg_BL_Missile[udg_BL_Times] = GetLastCreatedUnit()
    SetUnitFlyHeightBJ(udg_BL_Missile[udg_BL_Times], 30.00, 0.00)
    if Trig_Flying_Missile_Setings_Func019C() then
        udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\LordofFlameMissile\\LordofFlameMissile.mdl")
        udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
        udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
    else
        if Trig_Flying_Missile_Setings_Func019Func001C() then
            udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl")
            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl")
            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
        else
            if Trig_Flying_Missile_Setings_Func019Func001Func001C() then
                udg_BL_Dmg[udg_BL_Times] = 120.00 * I2R(udg_Difficulty)
                AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\GreenDragonMissile\\GreenDragonMissile.mdl")
                udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\ChimaeraAcidMissile\\ChimaeraAcidMissile.mdl")
                udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
            else
                if Trig_Flying_Missile_Setings_Func019Func001Func001Func001C() then
                    udg_BL_Dmg[udg_BL_Times] = 200.00 * I2R(udg_Difficulty)
                    AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "war3mapImported\\Black Missile.mdx")
                    udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                    AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
                    udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                    udg_BL_Speed[udg_BL_Times] = 14.00 + I2R(udg_Difficulty)
                else
                    if Trig_Flying_Missile_Setings_Func019Func001Func001Func001Func009C() then
                        udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
                        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AncestralGuardianMissile\\AncestralGuardianMissile.mdl")
                        udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
                        udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                    else
                        if Trig_Flying_Missile_Setings_Func019Func001Func001Func001Func009Func001C() then
                            udg_BL_Dmg[udg_BL_Times] = I2R(udg_CO_Power) * 3.00
                            udg_BL_Dmg[udg_BL_Times] = udg_BL_Dmg[udg_BL_Times] + I2R(udg_CO_Combo)
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\PriestMissile\\PriestMissile.mdl")
                            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\FaerieDragonMissile\\FaerieDragonMissile.mdl")
                            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                        else
                            udg_BL_Dmg[udg_BL_Times] = 100.00 * I2R(udg_Difficulty)
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\CryptFiendMissile\\CryptFiendMissile.mdl")
                            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilMissile.mdl")
                            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_BL_Point[0])
    RemoveLocation(udg_BL_Point[1])
endfunction
function InitTrig_Flying_Missile_Setings
    gg_trg_Flying_Missile_Setings = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Flying_Missile_Setings, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Flying_Missile_Setings, Condition(function Trig_Flying_Missile_Setings_Conditions))
    TriggerAddAction(gg_trg_Flying_Missile_Setings, function Trig_Flying_Missile_Setings_Actions)
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func005002003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL)), GetBooleanAnd(GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE), not IsUnitDeadBJ(GetFilterUnit())), GetBooleanAnd(not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_BL_Hero[udg_BL])), not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING))))
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func006Func002002003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL)), GetBooleanAnd(GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE), not IsUnitDeadBJ(GetFilterUnit())), GetBooleanAnd(not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_BL_Hero[udg_BL])), not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING))))
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func006Func003A
    UnitDamageTargetBJ(udg_BL_Hero[udg_BL], GetEnumUnit(), udg_BL_Dmg[udg_BL], ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
    udg_BL_Distance[udg_BL] = 0.00
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func006C returns boolean
    if not (CountUnitsInGroup(udg_BL_Group) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func010Func006C returns boolean
    if not (udg_BL_Skip == 0) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Loop_Func002Func001Func010C returns boolean
    if not (udg_BL_Distance[udg_BL] <= 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Loop_Func002Func001C returns boolean
    if not udg_BL_Off[udg_BL] then
        return false
    endif
    return true
endfunction
function Trig_Flying_Missile_Loop_Actions
    udg_BL = 1
    loop
        exitwhen udg_BL > udg_BL_Times
        if Trig_Flying_Missile_Loop_Func002Func001C() then
            udg_BL_Point[2] = GetUnitLoc(udg_BL_Missile[udg_BL])
            udg_BL_Point[3] = PolarProjectionBJ(udg_BL_Point[2], udg_BL_Speed[udg_BL], udg_BL_Angle[udg_BL])
            SetUnitPositionLoc(udg_BL_Missile[udg_BL], udg_BL_Point[3])
            udg_BL_Distance[udg_BL] = udg_BL_Distance[udg_BL] - udg_BL_Speed[udg_BL]
            udg_BL_Group = GetUnitsInRangeOfLocMatching(udg_BL_Collision[udg_BL], udg_BL_Point[3], Condition(function Trig_Flying_Missile_Loop_Func002Func001Func005002003))
            if Trig_Flying_Missile_Loop_Func002Func001Func006C() then
                DestroyGroup(udg_BL_Group)
                udg_BL_Group = GetUnitsInRangeOfLocMatching(udg_BL_AoE[udg_BL], udg_BL_Point[3], Condition(function Trig_Flying_Missile_Loop_Func002Func001Func006Func002002003))
                ForGroupBJ(udg_BL_Group, function Trig_Flying_Missile_Loop_Func002Func001Func006Func003A)
            endif
            RemoveLocation(udg_BL_Point[2])
            RemoveLocation(udg_BL_Point[3])
            DestroyGroup(udg_BL_Group)
            if Trig_Flying_Missile_Loop_Func002Func001Func010C() then
                DestroyEffectBJ(udg_BL_Effect1[udg_BL])
                DestroyEffectBJ(udg_BL_Effect2[udg_BL])
                KillUnit(udg_BL_Missile[udg_BL])
                udg_BL_Skip = udg_BL_Skip - 1
                udg_BL_Off[udg_BL] = false
                if Trig_Flying_Missile_Loop_Func002Func001Func010Func006C() then
                    udg_BL_Times = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
        udg_BL = udg_BL + 1
    endloop
endfunction
function InitTrig_Flying_Missile_Loop
    gg_trg_Flying_Missile_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Flying_Missile_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Flying_Missile_Loop, 0.03)
    TriggerAddAction(gg_trg_Flying_Missile_Loop, function Trig_Flying_Missile_Loop_Actions)
endfunction
function Trig_Boss_Creep_Spawn_Func003Func001Func001Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Func003Func001Func001C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Func003Func001C returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Func003Func002Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Func003Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Func003C returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E30304C) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Creep_Spawn_Actions
    udg_RandomNumber = GetRandomInt(1, 3)
    udg_CustomValues = udg_CustomValues + 1
    if Trig_Boss_Creep_Spawn_Func003C() then
        if Trig_Boss_Creep_Spawn_Func003Func002C() then
            udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_1)
        else
            if Trig_Boss_Creep_Spawn_Func003Func002Func002C() then
                udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_2)
            else
                udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_3)
            endif
        endif
    else
        if Trig_Boss_Creep_Spawn_Func003Func001C() then
            if Trig_Boss_Creep_Spawn_Func003Func001Func001C() then
                udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn)
            else
                if Trig_Boss_Creep_Spawn_Func003Func001Func001Func002C() then
                    udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn_2)
                else
                    udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn_3)
                endif
            endif
        endif
    endif
    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(11), udg_CO_Point, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    RemoveLocation(udg_CO_Point)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
endfunction
function InitTrig_Boss_Creep_Spawn
    gg_trg_Boss_Creep_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_Creep_Spawn, 6.00)
    TriggerAddAction(gg_trg_Boss_Creep_Spawn, function Trig_Boss_Creep_Spawn_Actions)
endfunction
function Trig_Boss_Kill_Check_Func008Func001Func001C returns boolean
    if not (not udg_EM_Boss[3]) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Kill_Check_Func008Func001Func002C returns boolean
    if not (not udg_EM_Boss[2]) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Kill_Check_Func008Func001C returns boolean
    if not (udg_EM_BossLevel == gg_unit_h00K_0123) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Kill_Check_Func008Func002C returns boolean
    if not (not udg_EM_Boss[1]) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Kill_Check_Func008C returns boolean
    if not (udg_EM_BossLevel == gg_unit_h00K_0105) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Kill_Check_Actions
    udg_QG_Count[5] = udg_QG_Count[5] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    udg_Point = GetRectCenter(gg_rct_Boss_Zone_1)
    SetTerrainTypeBJ(udg_Point, 0x51647272, -1, 6, 1)
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Point = GetRandomLocInRect(gg_rct_Boss_Zone_1)
        SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if Trig_Boss_Kill_Check_Func008C() then
        if Trig_Boss_Kill_Check_Func008Func002C() then
            udg_EM_Generate = 2
            udg_EM_Boss[1] = true
            ConditionalTriggerExecute(gg_trg_Map_Generate)
        endif
    else
        if Trig_Boss_Kill_Check_Func008Func001C() then
            if Trig_Boss_Kill_Check_Func008Func001Func002C() then
                udg_EM_Generate = 3
                udg_EM_Boss[2] = true
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            endif
        else
            if Trig_Boss_Kill_Check_Func008Func001Func001C() then
                udg_EM_Boss[3] = true
            endif
        endif
    endif
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    udg_RandomNumber = 10 * udg_Difficulty
    udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
    udg_LightIterations = udg_LightIterations + udg_RandomNumber
    EnableTrigger(gg_trg_Orbs_Spawn)
    StopMusicBJ(true)
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
    DisableTrigger(gg_trg_Boss_II_Channel_Init)
    UnitAddAbilityBJ(0x4176756C, udg_Arct)
    ConditionalTriggerExecute(gg_trg_Boss_Units_Remove)
endfunction
function InitTrig_Boss_Kill_Check
    gg_trg_Boss_Kill_Check = CreateTrigger()
    TriggerAddAction(gg_trg_Boss_Kill_Check, function Trig_Boss_Kill_Check_Actions)
endfunction
function Trig_Boss_Units_Remove_Func002002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Boss_Units_Remove_Func005002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Boss_Units_Remove_Func008002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Boss_Units_Remove_Func011002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Boss_Units_Remove_Func014002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Boss_Units_Remove_Actions
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function Trig_Boss_Units_Remove_Func002002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_2_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function Trig_Boss_Units_Remove_Func005002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(11))
    ForGroupBJ(udg_D_Pick, function Trig_Boss_Units_Remove_Func008002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function Trig_Boss_Units_Remove_Func011002)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(1))
    ForGroupBJ(udg_D_Pick, function Trig_Boss_Units_Remove_Func014002)
    DestroyGroup(udg_D_Pick)
endfunction
function InitTrig_Boss_Units_Remove
    gg_trg_Boss_Units_Remove = CreateTrigger()
    TriggerAddAction(gg_trg_Boss_Units_Remove, function Trig_Boss_Units_Remove_Actions)
endfunction
function Trig_Boss_Casts_Conditions returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Casts_Func001Func001C returns boolean
    if GetSpellAbilityId() == 0x41303053 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303130 then
        return true
    endif
    return false
endfunction
function Trig_Boss_Casts_Func001Func002C returns boolean
    if not (GetSpellAbilityId() == 0x4130354F) then
        return false
    endif
    return true
endfunction
function Trig_Boss_Casts_Func001C returns boolean
    if not Trig_Boss_Casts_Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Boss_Casts_Actions
    if Trig_Boss_Casts_Func001C() then
        udg_Boss_Ability_Point = GetUnitLoc(GetSpellTargetUnit())
        CreateTextTagUnitBJ("TRIGSTR_6055", GetTriggerUnit(), 0, 12.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 30.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
    else
        if Trig_Boss_Casts_Func001Func002C() then
            SetUnitLifeBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, GetTriggerUnit()) + GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetSpellTargetUnit()))
        endif
    endif
endfunction
function InitTrig_Boss_Casts
    gg_trg_Boss_Casts = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_Casts, EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Boss_Casts, Condition(function Trig_Boss_Casts_Conditions))
    TriggerAddAction(gg_trg_Boss_Casts, function Trig_Boss_Casts_Actions)
endfunction
function Trig_Boss_I_Throw_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303053) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func007Func002Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func007Func002Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func007Func002Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func007Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func007C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008A
    if Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008Func001C() then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "bloodlust", GetEnumUnit())
    endif
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(0)) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013A
    if Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013Func001C() then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "bloodlust", GetEnumUnit())
    endif
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001Func005A
    UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), 80.00 * I2R(udg_Difficulty), ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
endfunction
function Trig_Boss_I_Throw_Func010Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func009Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func009A
    if Trig_Boss_I_Throw_Func010Func001Func009Func001C() then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "rejuvination", GetEnumUnit())
    endif
endfunction
function Trig_Boss_I_Throw_Func010Func001Func014Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(0)) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010Func001Func014A
    if Trig_Boss_I_Throw_Func010Func001Func014Func001C() then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "rejuvination", GetEnumUnit())
    endif
endfunction
function Trig_Boss_I_Throw_Func010Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Func010C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_I_Throw_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x4130305A, GetLastCreatedUnit())
    SetUnitAbilityLevelSwapped(0x4130305A, GetLastCreatedUnit(), 1)
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Boss_Ability_Point)
    if Trig_Boss_I_Throw_Func007C() then
        udg_RandomNumber = GetRandomInt(1, 5)
        if Trig_Boss_I_Throw_Func007Func002C() then
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6082", gg_snd_HeroAlchemistYesAttack1, "TRIGSTR_6083", bj_TIMETYPE_ADD, 0, false)
        else
            if Trig_Boss_I_Throw_Func007Func002Func001C() then
                TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6086", gg_snd_HeroAlchemistYesAttack2, "TRIGSTR_6087", bj_TIMETYPE_ADD, 0, false)
            else
                if Trig_Boss_I_Throw_Func007Func002Func001Func001C() then
                    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6088", gg_snd_HeroAlchemistWhat4, "TRIGSTR_6089", bj_TIMETYPE_ADD, 0, false)
                else
                    if Trig_Boss_I_Throw_Func007Func002Func001Func001Func001C() then
                        TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6090", gg_snd_GoblinZeppelinYes4, "TRIGSTR_6091", bj_TIMETYPE_ADD, 0, false)
                    else
                        TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6092", gg_snd_GoblinZeppelinYes3, "TRIGSTR_6093", bj_TIMETYPE_ADD, 0, false)
                    endif
                endif
            endif
        endif
    endif
    TriggerSleepAction(0.60)
    udg_RandomNumber = GetRandomInt(1, 5)
    if Trig_Boss_I_Throw_Func010C() then
        SetTerrainTypeBJ(udg_Boss_Ability_Point, 0x43706F73, -1, 3, 0)
        AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\GreatElderHydraAcidSpewV.153.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    else
        if Trig_Boss_I_Throw_Func010Func001C() then
            AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\HolyAwakening.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Boss_Ability_Point)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303131, GetLastCreatedUnit())
            SetUnitAbilityLevelSwapped(0x4130305A, GetLastCreatedUnit(), 1)
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func009A)
            CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Boss_Ability_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303131, GetLastCreatedUnit())
            SetUnitAbilityLevelSwapped(0x4130305A, GetLastCreatedUnit(), 1)
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func014A)
            DestroyGroup(udg_UnitGroup)
        else
            if Trig_Boss_I_Throw_Func010Func001Func001C() then
                AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\Holy_Fire_Slam.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                udg_UnitGroup = GetUnitsInRangeOfLocAll(350.00, udg_Boss_Ability_Point)
                ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func005A)
            else
                if Trig_Boss_I_Throw_Func010Func001Func001Func001C() then
                    AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\Arcane Nova.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(4, 6)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(10, 10)], Player(11), udg_Boss_Ability_Point, GetRandomReal(0, 360.00))
                else
                    if Trig_Boss_I_Throw_Func010Func001Func001Func001Func001C() then
                        AddSpecialEffectLocBJ(udg_Boss_Ability_Point, "war3mapImported\\BloodEX-Special-2.mdx")
                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                        udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Boss_Ability_Point)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
                        UnitAddAbilityBJ(0x41303132, GetLastCreatedUnit())
                        SetUnitAbilityLevelSwapped(0x41303132, GetLastCreatedUnit(), 1)
                        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                        ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func008A)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Boss_Ability_Point, bj_UNIT_FACING)
                        UnitAddAbilityBJ(0x41303132, GetLastCreatedUnit())
                        SetUnitAbilityLevelSwapped(0x41303132, GetLastCreatedUnit(), 1)
                        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                        ForGroupBJ(udg_UnitGroup, function Trig_Boss_I_Throw_Func010Func001Func001Func001Func001Func013A)
                        DestroyGroup(udg_UnitGroup)
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_Boss_Ability_Point)
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Boss_I_Throw
    gg_trg_Boss_I_Throw = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_I_Throw, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_I_Throw, Condition(function Trig_Boss_I_Throw_Conditions))
    TriggerAddAction(gg_trg_Boss_I_Throw, function Trig_Boss_I_Throw_Actions)
endfunction
function Trig_Boss_II_Throw_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303130) then
        return false
    endif
    return true
endfunction
function Trig_Boss_II_Throw_Func011Func001C returns boolean
    if not (GetEnumUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Boss_II_Throw_Func011A
    if Trig_Boss_II_Throw_Func011Func001C() then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", udg_Arct)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0.00, 70.00, 100.00, 0.00)
    endif
endfunction
function Trig_Boss_II_Throw_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303550, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Boss_Ability_Point)
    TriggerSleepAction(0.60)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303552, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    udg_UnitGroup = GetUnitsInRangeOfLocAll(220.00, udg_Boss_Ability_Point)
    ForGroupBJ(udg_UnitGroup, function Trig_Boss_II_Throw_Func011A)
    GroupClear(udg_UnitGroup)
    DestroyGroup(udg_UnitGroup)
    RemoveLocation(udg_Boss_Ability_Point)
endfunction
function InitTrig_Boss_II_Throw
    gg_trg_Boss_II_Throw = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_II_Throw, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_II_Throw, Condition(function Trig_Boss_II_Throw_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Throw, function Trig_Boss_II_Throw_Actions)
endfunction
function Trig_Boss_II_Phase_2_Init_Conditions returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047) then
        return false
    endif
    if not (GetUnitLifePercent(udg_EM_BossUnit) < 50.00) then
        return false
    endif
    return true
endfunction
function Trig_Boss_II_Phase_2_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6076", gg_snd_HPitLordYesAttack2, "TRIGSTR_6077", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbilityBJ(0x41303553, GetTriggerUnit())
    UnitRemoveAbilityBJ(0x4130354F, GetTriggerUnit())
    EnableTrigger(gg_trg_Boss_II_Channel_Init)
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Boss_II_Phase_2_Init
    gg_trg_Boss_II_Phase_2_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Phase_2_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_II_Phase_2_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_II_Phase_2_Init, Condition(function Trig_Boss_II_Phase_2_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Phase_2_Init, function Trig_Boss_II_Phase_2_Init_Actions)
endfunction
function Trig_Boss_II_Channel_Init_Conditions returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047) then
        return false
    endif
    return true
endfunction
function Trig_Boss_II_Channel_Init_Func004C returns boolean
    if not (GetRandomInt(1, 2) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_II_Channel_Init_Actions
    EnableTrigger(gg_trg_Boss_II_Channel_Periodic)
    StartTimerBJ(udg_Boss2Timer, false, 5.00)
    if Trig_Boss_II_Channel_Init_Func004C() then
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6078", gg_snd_PitLordYesAttack1, "TRIGSTR_6079", bj_TIMETYPE_ADD, 0, false)
    else
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6080", gg_snd_PitLordWhat1, "TRIGSTR_6081", bj_TIMETYPE_ADD, 0, false)
    endif
endfunction
function InitTrig_Boss_II_Channel_Init
    gg_trg_Boss_II_Channel_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Channel_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_II_Channel_Init, 10.00)
    TriggerAddCondition(gg_trg_Boss_II_Channel_Init, Condition(function Trig_Boss_II_Channel_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Channel_Init, function Trig_Boss_II_Channel_Init_Actions)
endfunction
function Trig_Boss_II_Channel_Periodic_Actions
    udg_Point = GetRectCenter(gg_rct_Boss_2_Zone)
    udg_Point2 = PolarProjectionBJ(udg_Point, 700.00, GetRandomDirectionDeg())
    CreateNUnitsAtLoc(1, 0x68303134, Player(11), udg_Point2, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), 22)
    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(5.00, 0x42544C46, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    udg_Point = GetUnitLoc(udg_Arct)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Boss_II_Channel_Periodic
    gg_trg_Boss_II_Channel_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_II_Channel_Periodic, 0.50)
    TriggerAddAction(gg_trg_Boss_II_Channel_Periodic, function Trig_Boss_II_Channel_Periodic_Actions)
endfunction
function Trig_Boss_II_Channel_Timer_Actions
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
endfunction
function InitTrig_Boss_II_Channel_Timer
    gg_trg_Boss_II_Channel_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_II_Channel_Timer, udg_Boss2Timer)
    TriggerAddAction(gg_trg_Boss_II_Channel_Timer, function Trig_Boss_II_Channel_Timer_Actions)
endfunction
function Trig_Boss_III_Creep_Spawn_Func003Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Creep_Spawn_Func003C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Creep_Spawn_Actions
    udg_RandomNumber = GetRandomInt(1, 3)
    udg_CustomValues = udg_CustomValues + 1
    if Trig_Boss_III_Creep_Spawn_Func003C() then
        udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
    else
        if Trig_Boss_III_Creep_Spawn_Func003Func002C() then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
        else
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
        endif
    endif
    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 4)], Player(11), udg_CO_Point, bj_UNIT_FACING)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
    AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_CO_Point)
endfunction
function InitTrig_Boss_III_Creep_Spawn
    gg_trg_Boss_III_Creep_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Creep_Spawn, 6.00)
    TriggerAddAction(gg_trg_Boss_III_Creep_Spawn, function Trig_Boss_III_Creep_Spawn_Actions)
endfunction
function Trig_Boss_III_Portal_Spawn_Func001Func002Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Spawn_Func001Func002C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Spawn_Func001C returns boolean
    if not (udg_Boss3PortalCounter == 0) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Spawn_Actions
    if Trig_Boss_III_Portal_Spawn_Func001C() then
        udg_RandomNumber = GetRandomInt(1, 3)
        if Trig_Boss_III_Portal_Spawn_Func001Func002C() then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
        else
            if Trig_Boss_III_Portal_Spawn_Func001Func002Func002C() then
                udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
            else
                udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
            endif
        endif
        CreateNUnitsAtLoc(1, 0x6E303048, Player(PLAYER_NEUTRAL_PASSIVE), udg_CO_Point, bj_UNIT_FACING)
        udg_Boss3PortalCounter = udg_Boss3PortalCounter + 1
        AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 4)], Player(11), udg_CO_Point, bj_UNIT_FACING)
        IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
        SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
        RemoveLocation(udg_CO_Point)
    endif
endfunction
function InitTrig_Boss_III_Portal_Spawn
    gg_trg_Boss_III_Portal_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Portal_Spawn, 15.00)
    TriggerAddAction(gg_trg_Boss_III_Portal_Spawn, function Trig_Boss_III_Portal_Spawn_Actions)
endfunction
function Trig_Boss_III_Portal_Use_Conditions returns boolean
    if not (GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303048) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Use_Func003C returns boolean
    if not (DistanceBetweenPoints(udg_Point, udg_Point2) < 400.00) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Use_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    udg_Point2 = GetUnitLoc(GetOrderTargetUnit())
    if Trig_Boss_III_Portal_Use_Func003C() then
        udg_Boss3Portal = GetOrderTargetUnit()
        StartTimerBJ(udg_Boss3Timer, false, 2.00)
        UnitAddAbilityBJ(0x41303631, gg_unit_H000_0004)
        IssueImmediateOrderBJ(gg_unit_H000_0004, "tranquility")
        SetUnitFacingToFaceUnitTimed(udg_Arct, GetOrderTargetUnit(), 0)
        StartTimerBJ(udg_Boss3TimerOrder, false, 0.01)
        EnableTrigger(gg_trg_Boss_III_Portal_Timer)
        DestroyLightningBJ(udg_Boss3PortalEffect)
        AddLightningLoc("HWSB", udg_Point, udg_Point2)
        udg_Boss3PortalEffect = GetLastCreatedLightningBJ()
    else
        IssuePointOrderLocBJ(udg_Arct, "move", udg_Point2)
        CreateTextTagUnitBJ("TRIGSTR_6240", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction
function InitTrig_Boss_III_Portal_Use
    gg_trg_Boss_III_Portal_Use = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Use)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Use, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Boss_III_Portal_Use, Condition(function Trig_Boss_III_Portal_Use_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Portal_Use, function Trig_Boss_III_Portal_Use_Actions)
endfunction
function Trig_Boss_III_Portal_Abort_Actions
    UnitRemoveAbilityBJ(0x41303631, gg_unit_H000_0004)
    DestroyLightningBJ(udg_Boss3PortalEffect)
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Boss_III_Portal_Abort
    gg_trg_Boss_III_Portal_Abort = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Abort)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_POINT_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_ORDER)
    TriggerAddAction(gg_trg_Boss_III_Portal_Abort, function Trig_Boss_III_Portal_Abort_Actions)
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 7) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 6) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 5) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001C returns boolean
    if not (udg_RandomNumber == 4) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Func012C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Timer_Actions
    udg_Point = GetUnitLoc(udg_Boss3Portal)
    CreateNUnitsAtLoc(1, 0x4830314A, Player(1), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 40.00)
    SetHeroLevelBJ(GetLastCreatedUnit(), GetHeroLevel(udg_Arct), false)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_EM_BossUnit)
    UnitRemoveAbilityBJ(0x41303631, gg_unit_H000_0004)
    RemoveUnit(udg_Boss3Portal)
    udg_Boss3PortalCounter = udg_Boss3PortalCounter - 1
    DestroyLightningBJ(udg_Boss3PortalEffect)
    udg_RandomNumber = GetRandomInt(1, 10)
    if Trig_Boss_III_Portal_Timer_Func012C() then
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandeWarcry1, "TRIGSTR_6249", bj_TIMETYPE_ADD, 0, false)
    else
        if Trig_Boss_III_Portal_Timer_Func012Func001C() then
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandePissed1, "TRIGSTR_6250", bj_TIMETYPE_ADD, 0, false)
        else
            if Trig_Boss_III_Portal_Timer_Func012Func001Func001C() then
                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandePissed4, "TRIGSTR_6251", bj_TIMETYPE_ADD, 0, false)
            else
                if Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001C() then
                    TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandeYes4, "TRIGSTR_6252", bj_TIMETYPE_ADD, 0, false)
                else
                    if Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001C() then
                        TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_ArcherYesAttack4, "TRIGSTR_6253", bj_TIMETYPE_ADD, 0, false)
                    else
                        if Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001Func001C() then
                            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroWardenYesAttack2, "TRIGSTR_6254", bj_TIMETYPE_ADD, 0, false)
                        else
                            if Trig_Boss_III_Portal_Timer_Func012Func001Func001Func001Func001Func001Func001C() then
                                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroWardenYesAttack1, "TRIGSTR_6255", bj_TIMETYPE_ADD, 0, false)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbilityBJ(0x41303545, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
    udg_Point = GetUnitLoc(udg_EM_BossUnit)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Point)
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Boss_III_Portal_Timer
    gg_trg_Boss_III_Portal_Timer = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_III_Portal_Timer, udg_Boss3Timer)
    TriggerAddAction(gg_trg_Boss_III_Portal_Timer, function Trig_Boss_III_Portal_Timer_Actions)
endfunction
function Trig_Boss_III_Portal_Damage_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303545) then
        return false
    endif
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303039) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Portal_Damage_Actions
    TriggerSleepAction(0.70)
    udg_AbilityPower = 100.00 * I2R(udg_Difficulty)
    UnitDamageTargetBJ(udg_Arct, udg_EM_BossUnit, udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
endfunction
function InitTrig_Boss_III_Portal_Damage
    gg_trg_Boss_III_Portal_Damage = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Portal_Damage, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_III_Portal_Damage, Condition(function Trig_Boss_III_Portal_Damage_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Portal_Damage, function Trig_Boss_III_Portal_Damage_Actions)
endfunction
function Trig_Boss_III_Attacks_Conditions returns boolean
    if not (GetUnitTypeId(GetAttacker()) == 0x6E303038) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Attacks_Func007Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Attacks_Func007C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Attacks_Actions
    udg_Point = GetUnitLoc(GetAttacker())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303634, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    udg_RandomNumber = GetRandomInt(1, 3)
    if Trig_Boss_III_Attacks_Func007C() then
        udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
    else
        if Trig_Boss_III_Attacks_Func007Func002C() then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
        else
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
        endif
    endif
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_CO_Point)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_CO_Point, bj_UNIT_FACING)
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    UnitAddAbilityBJ(0x41303635, GetLastCreatedUnit())
    IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
    RemoveLocation(udg_CO_Point)
endfunction
function InitTrig_Boss_III_Attacks
    gg_trg_Boss_III_Attacks = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Attacks, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Boss_III_Attacks, Condition(function Trig_Boss_III_Attacks_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Attacks, function Trig_Boss_III_Attacks_Actions)
endfunction
function Trig_Boss_III_Puke_Rain_Init_Actions
    udg_Boss3Pukes = 0
    EnableTrigger(gg_trg_Boss_III_Puke_Rain)
endfunction
function InitTrig_Boss_III_Puke_Rain_Init
    gg_trg_Boss_III_Puke_Rain_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Puke_Rain_Init, 20.00)
    TriggerAddAction(gg_trg_Boss_III_Puke_Rain_Init, function Trig_Boss_III_Puke_Rain_Init_Actions)
endfunction
function Trig_Boss_III_Phase_2_Init_Conditions returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038) then
        return false
    endif
    if not (GetUnitLifePercent(udg_EM_BossUnit) < 50.00) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Phase_2_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6256", gg_snd_AbominationYesAttack2, "TRIGSTR_6257", bj_TIMETYPE_ADD, 0, false)
    udg_Boss3Pukes = 0
    EnableTrigger(gg_trg_Boss_III_Phase_3_Init)
    EnableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Boss_III_Phase_2_Init
    gg_trg_Boss_III_Phase_2_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Phase_2_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Phase_2_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_III_Phase_2_Init, Condition(function Trig_Boss_III_Phase_2_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Phase_2_Init, function Trig_Boss_III_Phase_2_Init_Actions)
endfunction
function Trig_Boss_III_Phase_3_Init_Conditions returns boolean
    if not (GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038) then
        return false
    endif
    if not (GetUnitLifePercent(udg_EM_BossUnit) < 25.00) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Phase_3_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6260", gg_snd_AbominationYesAttack1, "TRIGSTR_6261", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbilityBJ(0x41303553, GetTriggerUnit())
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Boss_III_Phase_3_Init
    gg_trg_Boss_III_Phase_3_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Phase_3_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Phase_3_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_III_Phase_3_Init, Condition(function Trig_Boss_III_Phase_3_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Phase_3_Init, function Trig_Boss_III_Phase_3_Init_Actions)
endfunction
function Trig_Boss_III_Puke_Rain_Func001Func011Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Puke_Rain_Func001Func011C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Puke_Rain_Func001C returns boolean
    if not (udg_Boss3Pukes < 20) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Puke_Rain_Actions
    if Trig_Boss_III_Puke_Rain_Func001C() then
        udg_Boss3Pukes = udg_Boss3Pukes + 1
        udg_Point = GetRectCenter(gg_rct_Boss_3_Spawn)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        SetUnitUserData(GetLastCreatedUnit(), 33)
        UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(3.00, 0x42544C46, GetLastCreatedUnit())
        udg_RandomNumber = GetRandomInt(1, 3)
        if Trig_Boss_III_Puke_Rain_Func001Func011C() then
            udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
        else
            if Trig_Boss_III_Puke_Rain_Func001Func011Func001C() then
                udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
            else
                udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
            endif
        endif
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    else
        EnableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
        udg_Boss3Pukes = 0
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Boss_III_Puke_Rain
    gg_trg_Boss_III_Puke_Rain = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Puke_Rain, 0.30)
    TriggerAddAction(gg_trg_Boss_III_Puke_Rain, function Trig_Boss_III_Puke_Rain_Actions)
endfunction
function Trig_Boss_III_Explode_Damage_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303635) then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Explode_Damage_Func002Func001Func001C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        return true
    endif
    return false
endfunction
function Trig_Boss_III_Explode_Damage_Func002Func001C returns boolean
    if not Trig_Boss_III_Explode_Damage_Func002Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Boss_III_Explode_Damage_Func002A
    if Trig_Boss_III_Explode_Damage_Func002Func001C() then
        udg_AbilityPower = 100.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
    endif
endfunction
function Trig_Boss_III_Explode_Damage_Actions
    udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, GetUnitLoc(GetTriggerUnit()))
    ForGroupBJ(udg_UnitGroup, function Trig_Boss_III_Explode_Damage_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Boss_III_Explode_Damage
    gg_trg_Boss_III_Explode_Damage = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Explode_Damage, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_III_Explode_Damage, Condition(function Trig_Boss_III_Explode_Damage_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Explode_Damage, function Trig_Boss_III_Explode_Damage_Actions)
endfunction
function Trig_Boss_III_Portal_Timer_Order_Actions
    EnableTrigger(gg_trg_Boss_III_Portal_Abort)
endfunction
function InitTrig_Boss_III_Portal_Timer_Order
    gg_trg_Boss_III_Portal_Timer_Order = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_III_Portal_Timer_Order, udg_Boss3TimerOrder)
    TriggerAddAction(gg_trg_Boss_III_Portal_Timer_Order, function Trig_Boss_III_Portal_Timer_Order_Actions)
endfunction
function Trig_Meditation_Cast_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303147) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Cast_Func001Func002C returns boolean
    if not (not IsTriggerEnabled(gg_trg_Combo_Ability_Use)) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Cast_Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Cast_Actions
    if Trig_Meditation_Cast_Func001C() then
        CreateTextTagUnitBJ("TRIGSTR_6360", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
    else
        udg_MeditationPower = GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        if Trig_Meditation_Cast_Func001Func002C() then
            udg_MeditationLogic = true
            AddUnitAnimationPropertiesBJ(true, "gold", gg_unit_H000_0004)
            SetUnitMoveSpeed(GetTriggerUnit(), 0.00)
            SetUnitTurnSpeedBJ(GetTriggerUnit(), 0.00)
            AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl")
            udg_MeditationEffect = GetLastCreatedEffectBJ()
            udg_SprintLogic = false
            DisableTrigger(gg_trg_Sprint_Energy)
            EnableTrigger(gg_trg_Meditation_Heal)
            EnableTrigger(gg_trg_Meditation_Turn_Off)
            SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
            SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
            DisableTrigger(gg_trg_Camera_Hero)
            DisableTrigger(gg_trg_Camera_Angle_Increase)
            DisableTrigger(gg_trg_Camera_Angle_Decrease)
            DisableTrigger(gg_trg_Camera_Increase)
            DisableTrigger(gg_trg_Camera_Decrease)
            udg_Point = GetUnitLoc(udg_Arct)
            PanCameraToTimedLocForPlayer(Player(0), udg_Point, 0)
            RemoveLocation(udg_Point)
        else
            CreateTextTagUnitBJ("TRIGSTR_6359", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
        endif
    endif
endfunction
function InitTrig_Meditation_Cast
    gg_trg_Meditation_Cast = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Meditation_Cast, gg_unit_H000_0004, EVENT_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Meditation_Cast, Condition(function Trig_Meditation_Cast_Conditions))
    TriggerAddAction(gg_trg_Meditation_Cast, function Trig_Meditation_Cast_Actions)
endfunction
function Trig_Meditation_Turn_Off_Actions
    udg_MeditationLogic = false
    AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitTurnSpeedBJ(GetTriggerUnit(), 1.00)
    DestroyEffectBJ(udg_MeditationEffect)
    DisableTrigger(gg_trg_Meditation_Heal)
    SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
    EnableTrigger(gg_trg_Camera_Hero)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Meditation_Turn_Off
    gg_trg_Meditation_Turn_Off = CreateTrigger()
    DisableTrigger(gg_trg_Meditation_Turn_Off)
    TriggerRegisterUnitEvent(gg_trg_Meditation_Turn_Off, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Meditation_Turn_Off, gg_unit_H000_0004, EVENT_UNIT_ISSUED_POINT_ORDER)
    TriggerAddAction(gg_trg_Meditation_Turn_Off, function Trig_Meditation_Turn_Off_Actions)
endfunction
function Trig_Meditation_Heal_Func001Func001Func001C returns boolean
    if not (GetRandomInt(1, 100) <= GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Heal_Func001Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) != GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct)) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Heal_Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Meditation_Heal_Actions
    if Trig_Meditation_Heal_Func001C() then
        if Trig_Meditation_Heal_Func001Func001C() then
            if Trig_Meditation_Heal_Func001Func001Func001C() then
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + I2R(udg_MeditationPower) * 3.00)
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                CreateTextTagUnitBJ("+" + I2S(udg_MeditationPower * 3), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
            else
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + I2R(udg_MeditationPower))
                CreateTextTagUnitBJ("+" + I2S(udg_MeditationPower), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
            endif
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 1.50)
        endif
    else
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
        SetUnitMoveSpeed(gg_unit_H000_0004, GetUnitDefaultMoveSpeed(gg_unit_H000_0004))
        SetUnitTurnSpeedBJ(gg_unit_H000_0004, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
        SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
        EnableTrigger(gg_trg_Camera_Hero)
        EnableTrigger(gg_trg_Camera_Angle_Increase)
        EnableTrigger(gg_trg_Camera_Angle_Decrease)
        EnableTrigger(gg_trg_Camera_Increase)
        EnableTrigger(gg_trg_Camera_Decrease)
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Meditation_Heal
    gg_trg_Meditation_Heal = CreateTrigger()
    DisableTrigger(gg_trg_Meditation_Heal)
    TriggerRegisterTimerEventPeriodic(gg_trg_Meditation_Heal, 1.00)
    TriggerAddAction(gg_trg_Meditation_Heal, function Trig_Meditation_Heal_Actions)
endfunction
function Trig_Sprint_Cast_Func001C returns boolean
    if GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldon") then
        return true
    endif
    if GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldoff") then
        return true
    endif
    return false
endfunction
function Trig_Sprint_Cast_Conditions returns boolean
    if not Trig_Sprint_Cast_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Func002Func001Func001Func005C returns boolean
    if not (udg_ART[19] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Func002Func001Func001C returns boolean
    if not (GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldoff")) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Func002Func001Func006C returns boolean
    if not (udg_ART[19] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Func002Func001C returns boolean
    if not (GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldon")) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Cast_Actions
    if Trig_Sprint_Cast_Func002C() then
        CreateTextTagUnitBJ("TRIGSTR_4133", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
        StartTimerBJ(udg_SprintTimer, false, 0.00)
    else
        if Trig_Sprint_Cast_Func002Func001C() then
            udg_SprintLogic = true
            SetUnitMoveSpeed(GetTriggerUnit(), GetUnitMoveSpeed(GetTriggerUnit()) + 120.00)
            EnableTrigger(gg_trg_Sprint_Energy)
            SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
            if Trig_Sprint_Cast_Func002Func001Func006C() then
                udg_ChanceBlock = udg_ChanceBlock + 3.00 * I2R(udg_ART[19])
            endif
        else
            if Trig_Sprint_Cast_Func002Func001Func001C() then
                udg_SprintLogic = false
                SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
                DisableTrigger(gg_trg_Sprint_Energy)
                SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
                if Trig_Sprint_Cast_Func002Func001Func001Func005C() then
                    udg_ChanceBlock = udg_ChanceBlock - 3.00 * I2R(udg_ART[19])
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Sprint_Cast
    gg_trg_Sprint_Cast = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Sprint_Cast, gg_unit_H000_0004, EVENT_UNIT_ISSUED_ORDER)
    TriggerAddCondition(gg_trg_Sprint_Cast, Condition(function Trig_Sprint_Cast_Conditions))
    TriggerAddAction(gg_trg_Sprint_Cast, function Trig_Sprint_Cast_Actions)
endfunction
function Trig_Sprint_Timer_Actions
    IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
endfunction
function InitTrig_Sprint_Timer
    gg_trg_Sprint_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Sprint_Timer, udg_SprintTimer)
    TriggerAddAction(gg_trg_Sprint_Timer, function Trig_Sprint_Timer_Actions)
endfunction
function Trig_Sprint_Energy_Func001C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Sprint_Energy_Actions
    if Trig_Sprint_Energy_Func001C() then
        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 2.00)
        CreateTextTagUnitBJ(I2S(R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct))), udg_Arct, 0, 10.00, 0.00, 80.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
    else
        udg_SprintLogic = false
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Sprint_Energy
    gg_trg_Sprint_Energy = CreateTrigger()
    DisableTrigger(gg_trg_Sprint_Energy)
    TriggerRegisterTimerEventPeriodic(gg_trg_Sprint_Energy, 2.00)
    TriggerAddAction(gg_trg_Sprint_Energy, function Trig_Sprint_Energy_Actions)
endfunction
function Trig_Abilities_Info_Conditions returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303036) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func007C returns boolean
    if not (GetTriggerUnit() != gg_unit_h006_0035) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0067) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0073) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0069) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0071) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0080) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0078) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0076) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0082) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0079) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0077) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0075) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Func008C returns boolean
    if not (GetTriggerUnit() == gg_unit_h006_0081) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Info_Actions
    udg_Target = GetTriggerUnit()
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    ClearTextMessagesBJ(GetPlayersAll())
    if Trig_Abilities_Info_Func007C() then
        DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "|cFFBFBFC2\"" + (udg_AS_Name[GetUnitUserData(udg_Target)] + "\"|r"))
        DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "Уровень/опыт: " + (I2S(udg_AS_AbilityLVL[GetUnitUserData(udg_Target)]) + ("/" + I2S(udg_AS_AbilityEXP[GetUnitUserData(udg_Target)]))))
    endif
    if Trig_Abilities_Info_Func008C() then
        DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3921")
    else
        if Trig_Abilities_Info_Func008Func001C() then
            DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3957")
        else
            if Trig_Abilities_Info_Func008Func001Func001C() then
                DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3958")
            else
                if Trig_Abilities_Info_Func008Func001Func001Func001C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3959")
                else
                    if Trig_Abilities_Info_Func008Func001Func001Func001Func001C() then
                        DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3977")
                    else
                        if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001C() then
                            DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3978")
                        else
                            if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001C() then
                                DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3979")
                            else
                                if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001C() then
                                    DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_3980")
                                else
                                    if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002C() then
                                        DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_4605")
                                    else
                                        if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001C() then
                                            DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_4604")
                                        else
                                            if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001Func001C() then
                                                DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_4603")
                                            else
                                                if Trig_Abilities_Info_Func008Func001Func001Func001Func001Func001Func001Func001Func002Func001Func001Func001C() then
                                                    DisplayTimedTextToForce(GetPlayersAll(), 1000000000.00, "TRIGSTR_4602")
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Abilities_Info
    gg_trg_Abilities_Info = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Abilities_Info, Player(0), true)
    TriggerAddCondition(gg_trg_Abilities_Info, Condition(function Trig_Abilities_Info_Conditions))
    TriggerAddAction(gg_trg_Abilities_Info, function Trig_Abilities_Info_Actions)
endfunction
function Trig_Abilities_Study_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303241) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0067) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0073) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0069) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0071) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0080) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0078) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0076) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0082) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0079) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0077) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013Func001C returns boolean
    if not (udg_Target == gg_unit_h006_0075) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001Func013C returns boolean
    if not (udg_Target == gg_unit_h006_0081) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func001C returns boolean
    if not (udg_AS_Points >= 300) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Func002C returns boolean
    if not udg_Tutorial[2] then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Study_Actions
    if Trig_Abilities_Study_Func001C() then
        udg_AS_Points = udg_AS_Points - 300
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "SandTrap.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        UnitAddAbilityBJ(0x4130364A, udg_Target)
        UnitAddAbilityBJ(0x4130364B, udg_Target)
        UnitAddAbilityBJ(0x4130364C, udg_Target)
        UnitAddAbilityBJ(0x4130364D, udg_Target)
        UnitRemoveAbilityBJ(0x41303241, udg_Target)
        udg_AS_AbilityStudied[GetUnitUserData(udg_Target)] = 1
        if Trig_Abilities_Study_Func001Func013C() then
            RemoveDestructable(gg_dest_B003_2936)
            ShowDestructableBJ(true, gg_dest_B00B_1355)
        else
            if Trig_Abilities_Study_Func001Func013Func001C() then
                RemoveDestructable(gg_dest_B003_2937)
                ShowDestructableBJ(true, gg_dest_B00B_1357)
            else
                if Trig_Abilities_Study_Func001Func013Func001Func001C() then
                    RemoveDestructable(gg_dest_B003_2939)
                    ShowDestructableBJ(true, gg_dest_B00B_1354)
                else
                    if Trig_Abilities_Study_Func001Func013Func001Func001Func001C() then
                        RemoveDestructable(gg_dest_B003_2941)
                        ShowDestructableBJ(true, gg_dest_B00B_1356)
                    else
                        if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001C() then
                            RemoveDestructable(gg_dest_B003_2935)
                            ShowDestructableBJ(true, gg_dest_B00B_1366)
                        else
                            if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001C() then
                                RemoveDestructable(gg_dest_B003_2938)
                                ShowDestructableBJ(true, gg_dest_B00B_1367)
                            else
                                if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001C() then
                                    RemoveDestructable(gg_dest_B003_2940)
                                    ShowDestructableBJ(true, gg_dest_B00B_1389)
                                else
                                    if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001C() then
                                        RemoveDestructable(gg_dest_B003_2942)
                                        ShowDestructableBJ(true, gg_dest_B00B_1390)
                                    else
                                        if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                            RemoveDestructable(gg_dest_B003_2928)
                                            ShowDestructableBJ(true, gg_dest_B00B_1359)
                                        else
                                            if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                RemoveDestructable(gg_dest_B003_2929)
                                                ShowDestructableBJ(true, gg_dest_B00B_1362)
                                            else
                                                if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                    RemoveDestructable(gg_dest_B003_2932)
                                                    ShowDestructableBJ(true, gg_dest_B00B_1361)
                                                else
                                                    if Trig_Abilities_Study_Func001Func013Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                                        RemoveDestructable(gg_dest_B003_2930)
                                                        ShowDestructableBJ(true, gg_dest_B00B_1360)
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    else
        DisplayTimedTextToForce(GetPlayersAll(), 1.00, "TRIGSTR_4009")
    endif
    if Trig_Abilities_Study_Func002C() then
        udg_Tutorial[2] = false
        udg_Tutorial[3] = true
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4801", gg_snd_9F, "TRIGSTR_4802", bj_TIMETYPE_ADD, 0.00, true)
    endif
endfunction
function InitTrig_Abilities_Study
    gg_trg_Abilities_Study = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Study, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Study, Condition(function Trig_Abilities_Study_Conditions))
    TriggerAddAction(gg_trg_Abilities_Study, function Trig_Abilities_Study_Actions)
endfunction
function Trig_Abilities_Activate_Func005C returns boolean
    if GetSpellAbilityId() == 0x4130364A then
        return true
    endif
    if GetSpellAbilityId() == 0x4130364B then
        return true
    endif
    if GetSpellAbilityId() == 0x4130364C then
        return true
    endif
    if GetSpellAbilityId() == 0x4130364D then
        return true
    endif
    return false
endfunction
function Trig_Abilities_Activate_Conditions returns boolean
    if not Trig_Abilities_Activate_Func005C() then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func001Func002C returns boolean
    if not udg_AS_Logic[1] then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func001C returns boolean
    if not (GetSpellAbilityId() == 0x4130364A) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func002Func002C returns boolean
    if not udg_AS_Logic[2] then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func002C returns boolean
    if not (GetSpellAbilityId() == 0x4130364B) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func003Func001C returns boolean
    if not udg_AS_Logic[3] then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func003C returns boolean
    if not (GetSpellAbilityId() == 0x4130364C) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func004Func001C returns boolean
    if not udg_AS_Logic[4] then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Func004C returns boolean
    if not (GetSpellAbilityId() == 0x4130364D) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Activate_Actions
    if Trig_Abilities_Activate_Func001C() then
        if Trig_Abilities_Activate_Func001Func002C() then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4038")
        else
            RemoveDestructable(udg_MagneticField[1])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[1] = GetLastCreatedDestructable()
            udg_AS_Logic[1] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 1
            udg_AS_SeriesNumber = 1
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4056", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[1] = GetLastCreatedTextTag()
            ConditionalTriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if Trig_Abilities_Activate_Func002C() then
        if Trig_Abilities_Activate_Func002Func002C() then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4039")
        else
            RemoveDestructable(udg_MagneticField[2])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[2] = GetLastCreatedDestructable()
            udg_AS_Logic[2] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 2
            udg_AS_SeriesNumber = 2
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4055", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[2] = GetLastCreatedTextTag()
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if Trig_Abilities_Activate_Func003C() then
        if Trig_Abilities_Activate_Func003Func001C() then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4042")
        else
            RemoveDestructable(udg_MagneticField[3])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[3] = GetLastCreatedDestructable()
            udg_AS_Logic[3] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 3
            udg_AS_SeriesNumber = 3
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4053", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[3] = GetLastCreatedTextTag()
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if Trig_Abilities_Activate_Func004C() then
        if Trig_Abilities_Activate_Func004Func001C() then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4043")
        else
            RemoveDestructable(udg_MagneticField[4])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[4] = GetLastCreatedDestructable()
            udg_AS_Logic[4] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 4
            udg_AS_SeriesNumber = 4
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4054", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[4] = GetLastCreatedTextTag()
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
endfunction
function InitTrig_Abilities_Activate
    gg_trg_Abilities_Activate = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Activate, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Activate, Condition(function Trig_Abilities_Activate_Conditions))
    TriggerAddAction(gg_trg_Abilities_Activate, function Trig_Abilities_Activate_Actions)
endfunction
function Trig_Abilities_Deactivate_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303649) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Deactivate_Func006Func001Func001Func001C returns boolean
    if not (udg_AS_Value[GetUnitUserData(udg_Target)] == 4) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Deactivate_Func006Func001Func001C returns boolean
    if not (udg_AS_Value[GetUnitUserData(udg_Target)] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Deactivate_Func006Func001C returns boolean
    if not (udg_AS_Value[GetUnitUserData(udg_Target)] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Deactivate_Func006C returns boolean
    if not (udg_AS_Value[GetUnitUserData(udg_Target)] == 1) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Deactivate_Actions
    UnitRemoveAbilityBJ(0x41303649, GetTriggerUnit())
    UnitAddAbilityBJ(0x4130364A, udg_Target)
    UnitAddAbilityBJ(0x4130364B, udg_Target)
    UnitAddAbilityBJ(0x4130364C, udg_Target)
    UnitAddAbilityBJ(0x4130364D, udg_Target)
    if Trig_Abilities_Deactivate_Func006C() then
        RemoveDestructable(udg_MagneticField[1])
        DestroyTextTagBJ(udg_AS_TextNumber[1])
        udg_AS_Logic[1] = false
        udg_AS_Effect[1] = 0
    else
        if Trig_Abilities_Deactivate_Func006Func001C() then
            RemoveDestructable(udg_MagneticField[2])
            DestroyTextTagBJ(udg_AS_TextNumber[2])
            udg_AS_Logic[2] = false
            udg_AS_Effect[2] = 0
        else
            if Trig_Abilities_Deactivate_Func006Func001Func001C() then
                RemoveDestructable(udg_MagneticField[3])
                DestroyTextTagBJ(udg_AS_TextNumber[3])
                udg_AS_Logic[3] = false
                udg_AS_Effect[3] = 0
            else
                if Trig_Abilities_Deactivate_Func006Func001Func001Func001C() then
                    RemoveDestructable(udg_MagneticField[4])
                    DestroyTextTagBJ(udg_AS_TextNumber[4])
                    udg_AS_Logic[4] = false
                    udg_AS_Effect[4] = 0
                endif
            endif
        endif
    endif
    udg_AS_Value[GetUnitUserData(udg_Target)] = 0
endfunction
function InitTrig_Abilities_Deactivate
    gg_trg_Abilities_Deactivate = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Deactivate, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Deactivate, Condition(function Trig_Abilities_Deactivate_Conditions))
    TriggerAddAction(gg_trg_Abilities_Deactivate, function Trig_Abilities_Deactivate_Actions)
endfunction
function Trig_Abilities_Remove_Actions
    AddSpecialEffectTargetUnitBJ("origin", udg_Target, "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    UnitRemoveAbilityBJ(0x4130364A, udg_Target)
    UnitRemoveAbilityBJ(0x4130364B, udg_Target)
    UnitRemoveAbilityBJ(0x4130364C, udg_Target)
    UnitRemoveAbilityBJ(0x4130364D, udg_Target)
    UnitAddAbilityBJ(0x41303649, udg_Target)
endfunction
function InitTrig_Abilities_Remove
    gg_trg_Abilities_Remove = CreateTrigger()
    TriggerAddAction(gg_trg_Abilities_Remove, function Trig_Abilities_Remove_Actions)
endfunction
function Trig_Abilities_Effect_Actions
    udg_Point = GetUnitLoc(udg_Target)
    DestroyEffectBJ(udg_Starfall)
    AddSpecialEffectLocBJ(udg_Point, "StarfallTarget.mdx")
    udg_Starfall = GetLastCreatedEffectBJ()
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Abilities_Effect
    gg_trg_Abilities_Effect = CreateTrigger()
    DisableTrigger(gg_trg_Abilities_Effect)
    TriggerAddAction(gg_trg_Abilities_Effect, function Trig_Abilities_Effect_Actions)
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 12) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001Func003C returns boolean
    if not (not udg_AS_Effect11) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 11) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001Func007C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001Func008C returns boolean
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        return true
    endif
    if GetOwningPlayer(GetEnumUnit()) == Player(1) then
        return true
    endif
    return false
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001C returns boolean
    if not Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001Func008C() then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006A
    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001C() then
        SetUnitLifeBJ(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
    else
        if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006Func001Func007C() then
            UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        endif
    endif
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003C returns boolean
    if not (not udg_AS_Effect10) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 10) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func015Func005C returns boolean
    if not (not udg_Training) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func015C returns boolean
    if not (udg_AS_Effect9Count == 3) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 9) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 8) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007Func013Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007Func013A
    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007Func013Func001C() then
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
    endif
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007C returns boolean
    if not (udg_AbilityPowerEnergy >= udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 7) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func009C returns boolean
    if not udg_CO_LeftWeapon then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 6) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 4) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func018C returns boolean
    if not (not udg_AS_Effect2) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009Func001Func020A
    udg_AbilityPower = I2R(udg_CO_Power) * 1.00 + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
endfunction
function Trig_Abilities_Effects_Func001Func009Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func009C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 1) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001Func010C returns boolean
    if not (not udg_Training) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func001C returns boolean
    if not (udg_AS_Effect[udg_AS_SeriesNumber] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func003Func008C returns boolean
    if not (udg_AS_AbilityLVL[udg_AS_EffectNumber] < 5) then
        return false
    endif
    if not (udg_AS_AbilityEXP[udg_AS_EffectNumber] == 70) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func003C returns boolean
    if not Trig_Abilities_Effects_Func003Func008C() then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Func005C returns boolean
    if not (udg_ART[18] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Abilities_Effects_Actions
    if Trig_Abilities_Effects_Func001C() then
        udg_CO_Power = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        udg_CO_Power = udg_CO_Power / 3
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + 20.00
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        udg_AbilityPower = udg_AbilityPower - 10.00
        UnitDamageTargetBJ(udg_Arct, udg_AS_EnemyTarget, udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        RemoveUnit(GetEnumUnit())
    else
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.60)
        if Trig_Abilities_Effects_Func001Func009C() then
            udg_AS_EffectNumber = 1
            udg_AbilityPower = I2R(udg_CO_Power) * 2.00 + I2R(udg_CO_Combo)
            udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
            UnitDamageTargetBJ(udg_Arct, udg_AS_EnemyTarget, 10.00 + I2R(udg_CO_Combo), ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
            AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            EnableTrigger(gg_trg_Effect_1_Heal)
            StartTimerBJ(udg_AS_TimerEffect1, false, 5.00 * I2R(udg_AS_AbilityLVL[1]))
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbilityBJ(0x41303543, GetLastCreatedUnit())
            SetUnitAbilityLevelSwapped(0x41303543, GetLastCreatedUnit(), udg_AS_AbilityLVL[1])
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "innerfire", udg_Arct)
        else
            if Trig_Abilities_Effects_Func001Func009Func001C() then
                udg_AS_EffectNumber = 2
                GroupClear(udg_CO_UnitGroup)
                GroupClear(udg_CO_UnitGroup2)
                DestroyGroup(udg_CO_UnitGroup)
                DestroyGroup(udg_CO_UnitGroup2)
                udg_CO_Point = GetUnitLoc(udg_Arct)
                udg_CO_UnitGroup = GetUnitsInRangeOfLocAll(300.00, udg_CO_Point)
                RemoveLocation(udg_CO_Point)
                udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(0))
                GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
                udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(PLAYER_NEUTRAL_PASSIVE))
                GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
                ResetUnitAnimation(udg_Arct)
                SetUnitAnimation(udg_Arct, "attack slam")
                AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\insWhirl(sound).mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                if Trig_Abilities_Effects_Func001Func009Func001Func018C() then
                    udg_AS_Effect2 = true
                    udg_ChanceCrit = udg_ChanceCrit + 10.00
                    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                endif
                StartTimerBJ(udg_AS_TimerEffect2, false, 4.00 * I2R(udg_AS_AbilityLVL[2]))
                ForGroupBJ(udg_CO_UnitGroup, function Trig_Abilities_Effects_Func001Func009Func001Func020A)
            else
                if Trig_Abilities_Effects_Func001Func009Func001Func001C() then
                    udg_AS_EffectNumber = 3
                    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
                    UnitAddAbilityBJ(0x4130334B, udg_Arct)
                else
                    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001C() then
                        udg_AS_EffectNumber = 4
                        udg_Point = GetUnitLoc(udg_Arct)
                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                        RemoveLocation(udg_Point)
                        UnitAddAbilityBJ(0x41303547, GetLastCreatedUnit())
                        SetUnitAbilityLevelSwapped(0x41303547, GetLastCreatedUnit(), udg_AS_AbilityLVL[4])
                        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                        IssueTargetOrderBJ(GetLastCreatedUnit(), "bloodlust", udg_Arct)
                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\StompRed.mdx")
                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                        EnableTrigger(gg_trg_Effect_4_Vampirism)
                        StartTimerBJ(udg_AS_TimerEffect4, false, 3.00 * I2R(udg_AS_AbilityLVL[4]))
                    else
                        if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001C() then
                            udg_AS_EffectNumber = 5
                            udg_CO_Point = GetUnitLoc(udg_Arct)
                            CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(0), udg_CO_Point, GetRandomReal(0, 360.00))
                            UnitApplyTimedLifeBJ(5.00 + 2.00 * I2R(udg_AS_AbilityLVL[5]), 0x42544C46, GetLastCreatedUnit())
                            UnitAddAbilityBJ(0x416C6F63, GetLastCreatedUnit())
                            AddSpecialEffectTargetUnitBJ("origin", GetLastCreatedUnit(), "Abilities\\Spells\\Demon\\DemonBoltImpact\\DemonBoltImpact.mdl")
                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                            SetUnitVertexColorBJ(GetLastCreatedUnit(), 100.00, 100, 100, 50.00)
                            RemoveLocation(udg_CO_Point)
                        else
                            if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001C() then
                                udg_AS_EffectNumber = 6
                                udg_CO_Effect6Power = 1 * udg_AS_AbilityLVL[6]
                                EnableTrigger(gg_trg_Effect_6_Periodic)
                                DestroyEffectBJ(udg_CO_Effect6Sweep[1])
                                DestroyEffectBJ(udg_CO_Effect6Sweep[2])
                                AddSpecialEffectTargetUnitBJ("weapon", udg_Arct, "war3mapImported\\Sweep_Lightning_Large.mdx")
                                udg_CO_Effect6Sweep[1] = GetLastCreatedEffectBJ()
                                if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func009C() then
                                    AddSpecialEffectTargetUnitBJ("foot, left", udg_Arct, "war3mapImported\\Sweep_Lightning_Large.mdx")
                                    udg_CO_Effect6Sweep[2] = GetLastCreatedEffectBJ()
                                endif
                            else
                                if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001C() then
                                    udg_AS_EffectNumber = 7
                                    udg_AbilityPowerEnergy = GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct)
                                    SetUnitManaPercentBJ(udg_Arct, 100)
                                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) * 0.90
                                    SetUnitManaBJ(udg_Arct, udg_AbilityPowerEnergy)
                                    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007C() then
                                        udg_Point = GetUnitLoc(udg_Arct)
                                        udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Point)
                                        RemoveLocation(udg_Point)
                                        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
                                        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
                                        udg_AbilityPower = udg_AbilityPower + GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct)
                                        udg_AbilityPower = udg_AbilityPower / 2.00
                                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Thunder Slam.mdx")
                                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                                        ForGroupBJ(udg_UnitGroup, function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func007Func013A)
                                        DestroyGroup(udg_UnitGroup)
                                    else
                                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + (2.00 + I2R(udg_AS_AbilityLVL[7])))
                                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl")
                                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                                    endif
                                else
                                    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001C() then
                                        udg_AS_EffectNumber = 8
                                        ConditionalTriggerExecute(gg_trg_Effect_8_Cast)
                                    else
                                        if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001C() then
                                            udg_Point = GetUnitLoc(udg_Arct)
                                            udg_Point2 = OffsetLocation(udg_Point, GetRandomReal(0, 200.00), GetRandomReal(0, 200.00))
                                            CreateNUnitsAtLoc(1, 0x68303058, Player(0), udg_Point2, GetRandomDirectionDeg())
                                            UnitApplyTimedLifeBJ(2.00 * I2R(udg_AS_AbilityLVL[9]), 0x42544C46, GetLastCreatedUnit())
                                            GroupAddUnitSimple(GetLastCreatedUnit(), udg_AS_Effect9Group)
                                            StartTimerBJ(udg_AS_TimerEffect9, false, 2.00 * I2R(udg_AS_AbilityLVL[9]))
                                            EnableTrigger(gg_trg_Effect_9_Periodic)
                                            AddSpecialEffectLocBJ(udg_Point2, "Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
                                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                                            RemoveLocation(udg_Point)
                                            RemoveLocation(udg_Point2)
                                            udg_AS_EffectNumber = 9
                                            udg_AS_Effect9Count = udg_AS_Effect9Count + 1
                                            if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func015C() then
                                                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl")
                                                DestroyEffectBJ(GetLastCreatedEffectBJ())
                                                udg_AS_Effect9Count = 0
                                                udg_AS_Effect9Count2 = udg_AS_Effect9Count2 + 1
                                                if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func015Func005C() then
                                                    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                                                endif
                                            endif
                                        else
                                            if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003C() then
                                                udg_AS_EffectNumber = 10
                                                if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003C() then
                                                    udg_AS_Effect10 = true
                                                    udg_Point = GetUnitLoc(udg_Arct)
                                                    CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point, bj_UNIT_FACING)
                                                    UnitAddAbilityBJ(0x416C6F63, GetLastCreatedUnit())
                                                    SetHeroLevelBJ(GetLastCreatedUnit(), udg_AS_AbilityLVL[10], false)
                                                    SuspendHeroXPBJ(false, GetLastCreatedUnit())
                                                    udg_AS_Effect10Unit = GetLastCreatedUnit()
                                                    IssuePointOrderLocBJ(udg_AS_Effect10Unit, "attack", udg_Point)
                                                    AddSpecialEffectTargetUnitBJ("origin", GetLastCreatedUnit(), "war3mapImported\\Flash.mdx")
                                                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                                                    SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 40.00)
                                                    RemoveLocation(udg_Point)
                                                    GroupAddUnitSimple(GetLastCreatedUnit(), udg_FollowersGroup)
                                                    EnableTrigger(gg_trg_Follower_Movement)
                                                else
                                                    AddSpecialEffectTargetUnitBJ("origin", udg_AS_Effect10Unit, "war3mapImported\\Holy-Nova.mdx")
                                                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                                                    udg_Point = GetUnitLoc(udg_AS_Effect10Unit)
                                                    udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Point)
                                                    udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
                                                    ForGroupBJ(udg_UnitGroup, function Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func003Func006A)
                                                    RemoveLocation(udg_Point)
                                                    DestroyGroup(udg_UnitGroup)
                                                endif
                                            else
                                                if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001C() then
                                                    udg_AS_EffectNumber = 11
                                                    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001Func003C() then
                                                        udg_AS_Effect11 = true
                                                        udg_ChanceBlock = udg_ChanceBlock + 20.00
                                                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
                                                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\FrozenShell.MDX")
                                                        SetUnitVertexColorBJ(udg_Arct, 30.00, 80.00, 100, 0)
                                                        udg_AS_Effect11SE = GetLastCreatedEffectBJ()
                                                        StartTimerBJ(udg_AS_TimerEffect11, false, 4.00 * I2R(udg_AS_AbilityLVL[11]))
                                                    endif
                                                else
                                                    if Trig_Abilities_Effects_Func001Func009Func001Func001Func001Func001Func001Func001Func001Func001Func003Func001Func001C() then
                                                        udg_AS_EffectNumber = 12
                                                        udg_Point = GetUnitLoc(udg_Arct)
                                                        SetTerrainTypeBJ(udg_Point, 0x446C7663, -1, 2, 0)
                                                        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                                                        UnitAddAbilityBJ(0x4130334C, GetLastCreatedUnit())
                                                        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                                                        SetUnitAbilityLevelSwapped(0x4130334C, GetLastCreatedUnit(), udg_AS_AbilityLVL[12])
                                                        IssueTargetOrderBJ(GetLastCreatedUnit(), "innerfire", udg_Arct)
                                                        RemoveLocation(udg_Point)
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
        if Trig_Abilities_Effects_Func001Func010C() then
            udg_QG_Count[7] = udg_QG_Count[7] + 1
            ConditionalTriggerExecute(gg_trg_QG_Change_Text)
            udg_AS_AbilityEXP[udg_AS_EffectNumber] = udg_AS_AbilityEXP[udg_AS_EffectNumber] + 1
            udg_AS_Points = udg_AS_Points + 1
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        endif
    endif
    if Trig_Abilities_Effects_Func003C() then
        udg_AS_AbilityEXP[udg_AS_EffectNumber] = 0
        udg_AS_AbilityLVL[udg_AS_EffectNumber] = udg_AS_AbilityLVL[udg_AS_EffectNumber] + 1
        udg_AS_AbilityCountLVL = udg_AS_AbilityCountLVL + 1
        ClearTextMessagesBJ(GetPlayersAll())
        DisplayTimedTextToPlayer(GetLocalPlayer(), 0.9, 1.0, 2.5, "Навык улучшен: |cFF00CD00" + (udg_AS_Name[udg_AS_EffectNumber] + (" |r(" + (I2S(udg_AS_AbilityLVL[udg_AS_EffectNumber]) + ")"))))
        AddSpecialEffectTargetUnitBJ("chest", gg_unit_H000_0004, "war3mapImported\\SoundEffect3.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
    if Trig_Abilities_Effects_Func005C() then
        udg_CO_Combo = udg_CO_Combo + 1 * udg_ART[18]
    endif
endfunction
function InitTrig_Abilities_Effects
    gg_trg_Abilities_Effects = CreateTrigger()
    TriggerAddAction(gg_trg_Abilities_Effects, function Trig_Abilities_Effects_Actions)
endfunction
function Trig_Effect_1_Heal_Actions
    udg_AbilityPower = I2R(udg_CO_Power) * (0.50 + 0.20 * I2R(udg_AS_AbilityLVL[1])) + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.60)
endfunction
function InitTrig_Effect_1_Heal
    gg_trg_Effect_1_Heal = CreateTrigger()
    DisableTrigger(gg_trg_Effect_1_Heal)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_1_Heal, 2.00)
    TriggerAddAction(gg_trg_Effect_1_Heal, function Trig_Effect_1_Heal_Actions)
endfunction
function Trig_Effect_1_Timer_Actions
    DisableTrigger(gg_trg_Effect_1_Heal)
endfunction
function InitTrig_Effect_1_Timer
    gg_trg_Effect_1_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_1_Timer, udg_AS_TimerEffect1)
    TriggerAddAction(gg_trg_Effect_1_Timer, function Trig_Effect_1_Timer_Actions)
endfunction
function Trig_Effect_2_Timer_Func001C returns boolean
    if not udg_AS_Effect2 then
        return false
    endif
    return true
endfunction
function Trig_Effect_2_Timer_Actions
    if Trig_Effect_2_Timer_Func001C() then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    endif
endfunction
function InitTrig_Effect_2_Timer
    gg_trg_Effect_2_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_2_Timer, udg_AS_TimerEffect2)
    TriggerAddAction(gg_trg_Effect_2_Timer, function Trig_Effect_2_Timer_Actions)
endfunction
function Trig_Effect_3_Use_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x4130334B) then
        return false
    endif
    return true
endfunction
function Trig_Effect_3_Use_Actions
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    udg_Point = GetUnitLoc(udg_Arct)
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbilityBJ(0x41303338, GetLastCreatedUnit())
    SetUnitAbilityLevelSwapped(0x41303338, GetLastCreatedUnit(), udg_AS_AbilityLVL[3])
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    IssueTargetOrderBJ(GetLastCreatedUnit(), "invisibility", udg_Arct)
    AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Spells\\Human\\Polymorph\\PolyMorphTarget.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction
function InitTrig_Effect_3_Use
    gg_trg_Effect_3_Use = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Effect_3_Use, Player(0), EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Effect_3_Use, Condition(function Trig_Effect_3_Use_Conditions))
    TriggerAddAction(gg_trg_Effect_3_Use, function Trig_Effect_3_Use_Actions)
endfunction
function Trig_Effect_4_Vampirism_Func004C returns boolean
    if not (not udg_DamageEventOverride) then
        return false
    endif
    if not (udg_DamageEventSource == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Effect_4_Vampirism_Conditions returns boolean
    if not Trig_Effect_4_Vampirism_Func004C() then
        return false
    endif
    return true
endfunction
function Trig_Effect_4_Vampirism_Func003C returns boolean
    if not (udg_AbilityPower > 1.00) then
        return false
    endif
    return true
endfunction
function Trig_Effect_4_Vampirism_Actions
    udg_AbilityPower = udg_DamageEventAmount * 0.30
    udg_AbilityPower = udg_AbilityPower + I2R(udg_CO_Combo)
    if Trig_Effect_4_Vampirism_Func003C() then
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 7.50, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
    endif
endfunction
function InitTrig_Effect_4_Vampirism
    gg_trg_Effect_4_Vampirism = CreateTrigger()
    DisableTrigger(gg_trg_Effect_4_Vampirism)
    TriggerRegisterVariableEvent(gg_trg_Effect_4_Vampirism, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Effect_4_Vampirism, Condition(function Trig_Effect_4_Vampirism_Conditions))
    TriggerAddAction(gg_trg_Effect_4_Vampirism, function Trig_Effect_4_Vampirism_Actions)
endfunction
function Trig_Effect_4_Timer_Actions
    DisableTrigger(gg_trg_Effect_4_Vampirism)
endfunction
function InitTrig_Effect_4_Timer
    gg_trg_Effect_4_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_4_Timer, udg_AS_TimerEffect4)
    TriggerAddAction(gg_trg_Effect_4_Timer, function Trig_Effect_4_Timer_Actions)
endfunction
function Trig_Effect_6_Periodic_Func004Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Effect_6_Periodic_Func004A
    if Trig_Effect_6_Periodic_Func004Func001C() then
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
endfunction
function Trig_Effect_6_Periodic_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    udg_UnitGroup = GetUnitsInRangeOfLocAll(300.00, udg_Point)
    RemoveLocation(udg_Point)
    ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Effect_6_Periodic_Func004A)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Effect_6_Periodic
    gg_trg_Effect_6_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Effect_6_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_6_Periodic, 5.00)
    TriggerAddAction(gg_trg_Effect_6_Periodic, function Trig_Effect_6_Periodic_Actions)
endfunction
function Trig_Effect_8_Config_Actions
    udg_BE_DummyType = 0x6E303053
    udg_BE_Model = "Abilities\\Weapons\\FaerieDragonMissile\\FaerieDragonMissile.mdl"
    udg_BE_Bounces[1] = 4
    udg_BE_Bounces[2] = 5
    udg_BE_Bounces[3] = 6
    udg_BE_Bounces[4] = 7
    udg_BE_Bounces[5] = 8
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_SearchAoE[GetForLoopIndexA()] = 400.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_BE_CDamage[1] = 0.00
    udg_BE_CHeal[1] = 0.00
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_DamageAddition[GetForLoopIndexA()] = 3.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_HealAddition[GetForLoopIndexA()] = 0.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_Speed[GetForLoopIndexA()] = 400.00 * 0.03
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_Height[GetForLoopIndexA()] = 300.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_BE_CSizeIncrement = 10.00
    udg_BE_PosSpecialEffect = "war3mapImported\\HolySmiteMissileNew.mdx"
    udg_BE_DamageType = DAMAGE_TYPE_MAGIC
    udg_BE_AttackType = ATTACK_TYPE_NORMAL
    udg_BE_TempPoint = GetRectCenter(GetPlayableMapRect())
    CreateNUnitsAtLoc(1, 0x6E303053, Player(PLAYER_NEUTRAL_PASSIVE), udg_BE_TempPoint, bj_UNIT_FACING)
    udg_BE_PreloadUnit = GetLastCreatedUnit()
    RemoveUnit(GetLastCreatedUnit())
    RemoveLocation(udg_BE_TempPoint)
endfunction
function InitTrig_Effect_8_Config
    gg_trg_Effect_8_Config = CreateTrigger()
    TriggerAddAction(gg_trg_Effect_8_Config, function Trig_Effect_8_Config_Actions)
endfunction
function Trig_Effect_8_Cast_Func001C returns boolean
    if not (udg_BE_MaxIndex == 0) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Cast_Func018Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Cast_Func018A
    if Trig_Effect_8_Cast_Func018Func001C() then
        udg_BE_Target[udg_BE_MaxIndex] = GetEnumUnit()
    endif
endfunction
function Trig_Effect_8_Cast_Actions
    if Trig_Effect_8_Cast_Func001C() then
        EnableTrigger(gg_trg_Effect_8_Loop)
    endif
    udg_BE_MaxIndex = udg_BE_MaxIndex + 1
    udg_BE_Caster[udg_BE_MaxIndex] = udg_Arct
    udg_Point = GetUnitLoc(udg_Arct)
    udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Point)
    RemoveLocation(udg_Point)
    udg_D_Pick = GetUnitsOfPlayerAll(Player(0))
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerAll(Player(1))
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerAll(Player(PLAYER_NEUTRAL_PASSIVE))
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Effect_8_Cast_Func018A)
    DestroyGroup(udg_UnitGroup)
    udg_BE_AbilityIndex[udg_BE_MaxIndex] = udg_AS_AbilityLVL[8]
    udg_BE_DistanceTravelled[udg_BE_MaxIndex] = 0.00
    udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    udg_BE_Damage[udg_BE_MaxIndex] = udg_AbilityPower
    udg_BE_Heal[udg_BE_MaxIndex] = udg_AbilityPower
    udg_BE_SizeIncrement[udg_BE_MaxIndex] = udg_BE_CSizeIncrement
    udg_BE_CurrentBounces[udg_BE_MaxIndex] = 0
    udg_BE_Player[udg_BE_MaxIndex] = GetTriggerPlayer()
    udg_BE_TempPoint2 = GetUnitLoc(udg_BE_Caster[udg_BE_MaxIndex])
    udg_BE_TempPoint3 = GetUnitLoc(udg_BE_Target[udg_BE_MaxIndex])
    udg_BE_Angle[udg_BE_MaxIndex] = AngleBetweenPoints(udg_BE_TempPoint2, udg_BE_TempPoint3)
    CreateNUnitsAtLoc(1, udg_BE_DummyType, udg_BE_Player[udg_BE_MaxIndex], udg_BE_TempPoint2, udg_BE_Angle[udg_BE_MaxIndex])
    udg_BE_Dummy[udg_BE_MaxIndex] = GetLastCreatedUnit()
    AddSpecialEffectTargetUnitBJ("origin", udg_BE_Dummy[udg_BE_MaxIndex], udg_BE_Model)
    udg_BE_FX[udg_BE_MaxIndex] = GetLastCreatedEffectBJ()
    RemoveLocation(udg_BE_TempPoint2)
    RemoveLocation(udg_BE_TempPoint3)
endfunction
function InitTrig_Effect_8_Cast
    gg_trg_Effect_8_Cast = CreateTrigger()
    TriggerAddAction(gg_trg_Effect_8_Cast, function Trig_Effect_8_Cast_Actions)
endfunction
function Trig_Effect_8_Loop_Func001Func001Func016C returns boolean
    if not (udg_BE_MaxIndex == 0) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030Func001C returns boolean
    if not IsUnitAlly(udg_BE_Target[udg_BE_TempIndex], udg_BE_Player[udg_BE_TempIndex]) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030Func004Func002Func005C returns boolean
    if GetOwningPlayer(udg_BE_PickedUnits) == Player(0) then
        return true
    endif
    if GetOwningPlayer(udg_BE_PickedUnits) == Player(11) then
        return true
    endif
    return false
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030Func004Func002C returns boolean
    if not (not IsUnitType(udg_BE_PickedUnits, UNIT_TYPE_STRUCTURE)) then
        return false
    endif
    if not IsUnitAliveBJ(udg_BE_PickedUnits) then
        return false
    endif
    if not (udg_BE_PickedUnits != udg_BE_Target[udg_BE_TempIndex]) then
        return false
    endif
    if not Trig_Effect_8_Loop_Func001Func001Func030Func004Func002Func005C() then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030Func004A
    udg_BE_PickedUnits = GetEnumUnit()
    if not Trig_Effect_8_Loop_Func001Func001Func030Func004Func002C() then
        GroupRemoveUnitSimple(udg_BE_PickedUnits, udg_BE_Group)
    endif
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030Func006C returns boolean
    if not (CountUnitsInGroup(udg_BE_Group) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Func001Func001Func030C returns boolean
    if not (udg_BE_Distance[udg_BE_TempIndex] <= 50.00) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Func001Func001C returns boolean
    if not (udg_BE_CurrentBounces[udg_BE_TempIndex] <= udg_BE_Bounces[udg_BE_AbilityIndex[udg_BE_TempIndex]]) then
        return false
    endif
    return true
endfunction
function Trig_Effect_8_Loop_Actions
    udg_BE_TempIndex = 1
    loop
        exitwhen udg_BE_TempIndex > udg_BE_MaxIndex
        if Trig_Effect_8_Loop_Func001Func001C() then
            udg_BE_TempPoint3 = GetUnitLoc(udg_BE_Target[udg_BE_TempIndex])
            udg_BE_TempPoint2 = GetUnitLoc(udg_BE_Dummy[udg_BE_TempIndex])
            udg_BE_Distance[udg_BE_TempIndex] = DistanceBetweenPoints(udg_BE_TempPoint3, udg_BE_TempPoint2)
            udg_BE_DistanceTravelled[udg_BE_TempIndex] = udg_BE_DistanceTravelled[udg_BE_TempIndex] + udg_BE_Speed[udg_BE_AbilityIndex[udg_BE_TempIndex]]
            udg_BE_TotalDistance = udg_BE_DistanceTravelled[udg_BE_TempIndex] + udg_BE_Distance[udg_BE_TempIndex]
            udg_BE_Angle[udg_BE_TempIndex] = AngleBetweenPoints(udg_BE_TempPoint2, udg_BE_TempPoint3)
            udg_BE_TempPoint = PolarProjectionBJ(udg_BE_TempPoint2, udg_BE_Speed[udg_BE_AbilityIndex[udg_BE_TempIndex]], udg_BE_Angle[udg_BE_TempIndex])
            SetUnitFlyHeightBJ(udg_BE_Dummy[udg_BE_TempIndex], 4.00 * udg_BE_Height[udg_BE_AbilityIndex[udg_BE_TempIndex]] * (udg_BE_DistanceTravelled[udg_BE_TempIndex] * ((udg_BE_TotalDistance - udg_BE_DistanceTravelled[udg_BE_TempIndex]) / (udg_BE_TotalDistance * udg_BE_TotalDistance))), 0.00)
            SetUnitPositionLocFacingBJ(udg_BE_Dummy[udg_BE_TempIndex], udg_BE_TempPoint, udg_BE_Angle[udg_BE_TempIndex])
            if Trig_Effect_8_Loop_Func001Func001Func030C() then
                if Trig_Effect_8_Loop_Func001Func001Func030Func001C() then
                    SetUnitLifeBJ(udg_BE_Target[udg_BE_TempIndex], GetUnitStateSwap(UNIT_STATE_LIFE, udg_BE_Target[udg_BE_TempIndex]) + udg_BE_Heal[udg_BE_TempIndex])
                    AddSpecialEffectLocBJ(udg_BE_TempPoint3, udg_BE_PosSpecialEffect)
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    CreateTextTagUnitBJ("+" + I2S(R2I(udg_BE_Heal[udg_BE_TempIndex])), udg_BE_Target[udg_BE_TempIndex], 0, 8.00, 0.00, 100.00, 0.00, 0)
                    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.60)
                else
                    UnitDamageTargetBJ(udg_BE_Caster[udg_BE_TempIndex], udg_BE_Target[udg_BE_TempIndex], udg_BE_Damage[udg_BE_TempIndex], udg_BE_AttackType, udg_BE_DamageType)
                    AddSpecialEffectLocBJ(udg_BE_TempPoint3, udg_BE_PosSpecialEffect)
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    CreateTextTagUnitBJ(I2S(R2I(udg_BE_Damage[udg_BE_TempIndex])), udg_BE_Target[udg_BE_TempIndex], 0, 8.00, 100.00, 0.00, 0.00, 0)
                    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
                    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
                endif
                udg_BE_Group = GetUnitsInRangeOfLocAll(udg_BE_SearchAoE[udg_BE_AbilityIndex[udg_BE_TempIndex]], udg_BE_TempPoint2)
                ForGroupBJ(udg_BE_Group, function Trig_Effect_8_Loop_Func001Func001Func030Func004A)
                if Trig_Effect_8_Loop_Func001Func001Func030Func006C() then
                    udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_Bounces[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                endif
                udg_BE_Target[udg_BE_TempIndex] = GroupPickRandomUnit(udg_BE_Group)
                SetUnitScalePercent(udg_BE_Dummy[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex])
                udg_BE_Damage[udg_BE_TempIndex] = udg_BE_Damage[udg_BE_TempIndex] + udg_BE_DamageAddition[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                udg_BE_Heal[udg_BE_TempIndex] = udg_BE_Heal[udg_BE_TempIndex] + udg_BE_HealAddition[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_CurrentBounces[udg_BE_TempIndex] + 1
                udg_BE_SizeIncrement[udg_BE_TempIndex] = udg_BE_SizeIncrement[udg_BE_TempIndex] + udg_BE_CSizeIncrement
                udg_BE_DistanceTravelled[udg_BE_TempIndex] = 0.00
                DestroyGroup(udg_BE_Group)
            endif
            RemoveLocation(udg_BE_TempPoint)
            RemoveLocation(udg_BE_TempPoint2)
            RemoveLocation(udg_BE_TempPoint3)
        else
            DestroyEffectBJ(udg_BE_FX[udg_BE_TempIndex])
            udg_BE_FX[udg_BE_TempIndex] = udg_BE_FX[udg_BE_MaxIndex]
            KillUnit(udg_BE_Dummy[udg_BE_TempIndex])
            udg_BE_Dummy[udg_BE_TempIndex] = udg_BE_Dummy[udg_BE_MaxIndex]
            udg_BE_Target[udg_BE_TempIndex] = udg_BE_Target[udg_BE_MaxIndex]
            udg_BE_Caster[udg_BE_TempIndex] = udg_BE_Caster[udg_BE_MaxIndex]
            udg_BE_Player[udg_BE_TempIndex] = udg_BE_Player[udg_BE_MaxIndex]
            udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_CurrentBounces[udg_BE_MaxIndex]
            udg_BE_Angle[udg_BE_TempIndex] = udg_BE_Angle[udg_BE_MaxIndex]
            udg_BE_Distance[udg_BE_TempIndex] = udg_BE_Distance[udg_BE_MaxIndex]
            udg_BE_DistanceTravelled[udg_BE_TempIndex] = udg_BE_DistanceTravelled[udg_BE_MaxIndex]
            udg_BE_SizeIncrement[udg_BE_TempIndex] = udg_BE_SizeIncrement[udg_BE_MaxIndex]
            udg_BE_TempIndex = udg_BE_TempIndex - 1
            udg_BE_MaxIndex = udg_BE_MaxIndex - 1
            if Trig_Effect_8_Loop_Func001Func001Func016C() then
                DisableTrigger(gg_trg_Effect_8_Loop)
            endif
        endif
        udg_BE_TempIndex = udg_BE_TempIndex + 1
    endloop
endfunction
function InitTrig_Effect_8_Loop
    gg_trg_Effect_8_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Effect_8_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_8_Loop, 0.03)
    TriggerAddAction(gg_trg_Effect_8_Loop, function Trig_Effect_8_Loop_Actions)
endfunction
function Trig_Effect_9_Periodic_Func001Func006Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Effect_9_Periodic_Func001Func006A
    if Trig_Effect_9_Periodic_Func001Func006Func001C() then
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
    endif
endfunction
function Trig_Effect_9_Periodic_Func001A
    udg_Point = GetUnitLoc(GetEnumUnit())
    udg_UnitGroup = GetUnitsInRangeOfLocAll(250.00, udg_Point)
    RemoveLocation(udg_Point)
    udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
    udg_AbilityPower = udg_AbilityPower / 2.00
    ForGroupBJ(udg_UnitGroup, function Trig_Effect_9_Periodic_Func001Func006A)
    DestroyGroup(udg_UnitGroup)
endfunction
function Trig_Effect_9_Periodic_Actions
    ForGroupBJ(udg_AS_Effect9Group, function Trig_Effect_9_Periodic_Func001A)
endfunction
function InitTrig_Effect_9_Periodic
    gg_trg_Effect_9_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Effect_9_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_9_Periodic, 1.00)
    TriggerAddAction(gg_trg_Effect_9_Periodic, function Trig_Effect_9_Periodic_Actions)
endfunction
function Trig_Effect_9_Stop_Actions
    DisableTrigger(gg_trg_Effect_9_Periodic)
    GroupClear(udg_AS_Effect9Group)
endfunction
function InitTrig_Effect_9_Stop
    gg_trg_Effect_9_Stop = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_9_Stop, udg_AS_TimerEffect9)
    TriggerAddAction(gg_trg_Effect_9_Stop, function Trig_Effect_9_Stop_Actions)
endfunction
function Trig_Effect_11_Timer_Func001C returns boolean
    if not udg_AS_Effect11 then
        return false
    endif
    return true
endfunction
function Trig_Effect_11_Timer_Actions
    if Trig_Effect_11_Timer_Func001C() then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
endfunction
function InitTrig_Effect_11_Timer
    gg_trg_Effect_11_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_11_Timer, udg_AS_TimerEffect11)
    TriggerAddAction(gg_trg_Effect_11_Timer, function Trig_Effect_11_Timer_Actions)
endfunction
function Trig_Effect_12_Periodic_Func002Func007Func002C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    if not (GetTerrainTypeBJ(udg_Point2) == 0x446C7663) then
        return false
    endif
    return true
endfunction
function Trig_Effect_12_Periodic_Func002Func007A
    udg_Point2 = GetUnitLoc(GetEnumUnit())
    if Trig_Effect_12_Periodic_Func002Func007Func002C() then
        udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
        AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
    RemoveLocation(udg_Point2)
endfunction
function Trig_Effect_12_Periodic_Func002C returns boolean
    if not (GetTerrainTypeBJ(udg_Point) == 0x446C7663) then
        return false
    endif
    return true
endfunction
function Trig_Effect_12_Periodic_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    if Trig_Effect_12_Periodic_Func002C() then
        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
        UnitAddAbilityBJ(0x4130334C, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        SetUnitAbilityLevelSwapped(0x4130334C, GetLastCreatedUnit(), udg_AS_AbilityLVL[12])
        IssueTargetOrderBJ(GetLastCreatedUnit(), "innerfire", udg_Arct)
        udg_UnitGroup = GetUnitsInRangeOfLocAll(250.00, udg_Point)
        ForGroupBJ(udg_UnitGroup, function Trig_Effect_12_Periodic_Func002Func007A)
        DestroyGroup(udg_UnitGroup)
    endif
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Effect_12_Periodic
    gg_trg_Effect_12_Periodic = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_12_Periodic, 1.00)
    TriggerAddAction(gg_trg_Effect_12_Periodic, function Trig_Effect_12_Periodic_Actions)
endfunction
function Trig_Damage_Effects_Func002C returns boolean
    if not (not udg_DamageEventOverride) then
        return false
    endif
    if not (GetUnitTypeId(udg_DamageEventSource) != 0x68666F6F) then
        return false
    endif
    if not (GetUnitTypeId(udg_DamageEventTarget) != 0x686B6E69) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Conditions returns boolean
    if not Trig_Damage_Effects_Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func001C returns boolean
    if not (udg_DamageEventTarget == udg_Arct) then
        return false
    endif
    if not UnitHasBuffBJ(udg_Arct, 0x4230304A) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func005C returns boolean
    if GetUnitTypeId(udg_DamageEventSource) == 0x6E303059 then
        return true
    endif
    if GetUnitTypeId(udg_DamageEventSource) == 0x55303031 then
        return true
    endif
    return false
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func001C returns boolean
    if not (GetOwningPlayer(udg_DamageEventTarget) == Player(11)) then
        return false
    endif
    if not (udg_CO_Effect6Power > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func002C returns boolean
    if not (udg_DamageEventSource == udg_Arct) then
        return false
    endif
    if not UnitHasBuffBJ(udg_DamageEventTarget, 0x42303046) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func003C returns boolean
    if not (udg_DamageEventSource == udg_Arct) then
        return false
    endif
    if not (GetRandomInt(1, 100) <= R2I(udg_ChanceCrit)) then
        return false
    endif
    if not (GetUnitCurrentOrder(udg_DamageEventSource) != String2OrderIdBJ("blizzard")) then
        return false
    endif
    if not (GetUnitTypeId(udg_DamageEventSource) != 0x68303045) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func016C returns boolean
    if not (udg_ART[17] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func017Func001C returns boolean
    if not (GetRandomInt(1, 100) <= 3 * udg_ART[21]) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func017C returns boolean
    if not (udg_ART[21] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018Func017Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) != Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018Func017A
    if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018Func017Func001C() then
        GroupRemoveUnitSimple(GetEnumUnit(), udg_PoisonGroup)
    endif
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018C returns boolean
    if not (udg_IG_ItemEnchantInt[2] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func019C returns boolean
    if not (udg_IG_ItemEnchantInt[3] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func020C returns boolean
    if not (udg_IG_ItemEnchantInt[4] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func021Func008C returns boolean
    if not (not udg_EnchantCritBool) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func021C returns boolean
    if not (udg_IG_ItemEnchantInt[5] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022Func008Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022Func008A
    if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022Func008Func001C() then
        UnitDamageTargetBJ(GetLastCreatedUnit(), GetEnumUnit(), udg_DamageEventAmount, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
    endif
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022C returns boolean
    if not (udg_IG_ItemEnchantInt[6] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015C returns boolean
    if not Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001C returns boolean
    if not (udg_DamageEventSource == udg_Arct) then
        return false
    endif
    if not UnitHasBuffBJ(udg_Arct, 0x42303048) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002Func001C returns boolean
    if not (GetOwningPlayer(udg_DamageEventTarget) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func002C returns boolean
    if not (GetOwningPlayer(udg_DamageEventTarget) == Player(11)) then
        return false
    endif
    if not (GetRandomInt(1, 100) <= 10) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006Func008C returns boolean
    if not (udg_CO_Effect6Power == 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002Func006C returns boolean
    if not Trig_Damage_Effects_Func001Func002Func006Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func002C returns boolean
    if not (udg_DamageEventTarget == udg_Arct) then
        return false
    endif
    if not Trig_Damage_Effects_Func001Func002Func005C() then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func003C returns boolean
    if not (udg_DamageEventTarget == udg_Arct) then
        return false
    endif
    if not (GetRandomInt(1, 100) <= R2I(udg_ChanceBlock)) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func004C returns boolean
    if not udg_AS_Effect11 then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001Func008C returns boolean
    if not (udg_ART[15] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Func001C returns boolean
    if not Trig_Damage_Effects_Func001Func003C() then
        return false
    endif
    return true
endfunction
function Trig_Damage_Effects_Actions
    if Trig_Damage_Effects_Func001C() then
        if Trig_Damage_Effects_Func001Func004C() then
            udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
            UnitDamageTargetBJ(udg_Arct, udg_DamageEventSource, udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
            AddSpecialEffectTargetUnitBJ("origin", udg_DamageEventSource, "Abilities\\Weapons\\FrostWyrmMissile\\FrostWyrmMissile.mdl")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
            CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.35)
        endif
        udg_DamageEventAmount = 0.00
        AddSpecialEffectTargetUnitBJ("chest", udg_DamageEventTarget, "Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        if Trig_Damage_Effects_Func001Func008C() then
            udg_Point = GetUnitLoc(udg_Arct)
            udg_Point2 = PolarProjectionBJ(udg_Point, 200.00, GetRandomDirectionDeg())
            CreateNUnitsAtLoc(1, 0x48303030, Player(1), udg_Point2, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            RemoveLocation(udg_Point2)
            SuspendHeroXPBJ(false, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(10.00, 0x42544C46, GetLastCreatedUnit())
            SetUnitLifeBJ(GetLastCreatedUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct))
            UnitAddAbilityBJ(0x416C6F63, GetLastCreatedUnit())
            UnitRemoveAbilityBJ(0x41303459, GetLastCreatedUnit())
            ModifyHeroStat(bj_HEROSTAT_STR, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, 10 * udg_ART[15])
            ModifyHeroStat(bj_HEROSTAT_AGI, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, 10 * udg_ART[15])
            ModifyHeroStat(bj_HEROSTAT_INT, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, 10 * udg_ART[15])
            UnitAddItemByIdSwapped(0x4930304C, GetLastCreatedUnit())
            SetUnitVertexColorBJ(GetLastCreatedUnit(), 50.00, 50.00, 100, 20.00)
        endif
    else
        if Trig_Damage_Effects_Func001Func001C() then
            udg_DamageEventAmount = 0.05
        endif
        if Trig_Damage_Effects_Func001Func002C() then
            udg_Point = GetUnitLoc(udg_DamageEventTarget)
            SetTerrainTypeBJ(udg_Point, 0x446C6176, -1, 1, 0)
            RemoveLocation(udg_Point)
        else
            if Trig_Damage_Effects_Func001Func002Func006C() then
                udg_CO_Effect6Power = udg_CO_Effect6Power - 1
                udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
                UnitDamageTargetBJ(udg_Arct, udg_DamageEventTarget, udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
                AddSpecialEffectTargetUnitBJ("chest", udg_DamageEventTarget, "Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                if Trig_Damage_Effects_Func001Func002Func006Func008C() then
                    DestroyEffectBJ(udg_CO_Effect6Sweep[1])
                    DestroyEffectBJ(udg_CO_Effect6Sweep[2])
                endif
            else
                if Trig_Damage_Effects_Func001Func002Func006Func002C() then
                    udg_DamageEventAmount = 0.00
                    AddSpecialEffectTargetUnitBJ("chest", GetAttackedUnitBJ(), "Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                else
                    if Trig_Damage_Effects_Func001Func002Func006Func002Func001C() then
                        if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001C() then
                            udg_DamageEventAmount = udg_DamageEventAmount * 3.00
                            udg_DamageEventAmountINT = R2I(udg_DamageEventAmount)
                            TriggerExecute(gg_trg_Crit_Specialeffect)
                            udg_Point = GetUnitLoc(udg_DamageEventTarget)
                            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Small.mdx")
                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                            RemoveLocation(udg_Point)
                            CreateTextTagUnitBJ(I2S(udg_DamageEventAmountINT) + "!", udg_DamageEventTarget, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
                            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 125.00, 90.00)
                            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
                            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
                        else
                            if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015C() then
                                udg_DamageEventAmount = udg_DamageEventAmount * 3.00
                                udg_DamageEventAmountINT = R2I(udg_DamageEventAmount)
                                TriggerExecute(gg_trg_Crit_Specialeffect)
                                udg_Point = GetUnitLoc(udg_DamageEventTarget)
                                AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Small.mdx")
                                DestroyEffectBJ(GetLastCreatedEffectBJ())
                                RemoveLocation(udg_Point)
                                CreateTextTagUnitBJ(I2S(udg_DamageEventAmountINT) + "!", udg_DamageEventTarget, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
                                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 125.00, 90.00)
                                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
                                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func016C() then
                                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + 1 * I2R(udg_ART[17]))
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func017C() then
                                    if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func017Func001C() then
                                        udg_AS_SeriesNumber = 4
                                        ConditionalTriggerExecute(gg_trg_Abilities_Effects)
                                    endif
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018C() then
                                    udg_Point = GetUnitLoc(udg_Arct)
                                    CreateNUnitsAtLoc(1, 0x68303045, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLifeBJ(0.20, 0x42544C46, GetLastCreatedUnit())
                                    RemoveLocation(udg_Point)
                                    UnitAddAbilityBJ(0x41303442, GetLastCreatedUnit())
                                    udg_Point = GetUnitLoc(udg_DamageEventTarget)
                                    IssuePointOrderLocBJ(GetLastCreatedUnit(), "breathoffrost", udg_Point)
                                    RemoveLocation(udg_Point)
                                    udg_Point = GetUnitLoc(udg_Arct)
                                    udg_Point2 = PolarProjectionBJ(udg_Point, 200.00, GetUnitFacing(udg_Arct))
                                    RemoveLocation(udg_Point)
                                    udg_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_Point2)
                                    RemoveLocation(udg_Point2)
                                    GroupAddGroup(udg_UnitGroup, udg_PoisonGroup)
                                    DestroyGroup(udg_UnitGroup)
                                    ForGroupBJ(udg_PoisonGroup, function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func018Func017A)
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func019C() then
                                    udg_Point = GetUnitLoc(udg_Arct)
                                    CreateNUnitsAtLoc(1, 0x68303045, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLifeBJ(0.20, 0x42544C46, GetLastCreatedUnit())
                                    RemoveLocation(udg_Point)
                                    UnitAddAbilityBJ(0x41303441, GetLastCreatedUnit())
                                    IssueTargetOrderBJ(GetLastCreatedUnit(), "slow", udg_DamageEventTarget)
                                    SetUnitManaBJ(udg_DamageEventTarget, GetUnitStateSwap(UNIT_STATE_MANA, udg_DamageEventTarget) - 10.00)
                                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + I2R(udg_CO_Power) / 3.00)
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func020C() then
                                    udg_Point = GetUnitLoc(udg_Arct)
                                    CreateNUnitsAtLoc(1, 0x68303045, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLifeBJ(0.20, 0x42544C46, GetLastCreatedUnit())
                                    RemoveLocation(udg_Point)
                                    UnitAddAbilityBJ(0x41303439, GetLastCreatedUnit())
                                    IssueTargetOrderBJ(GetLastCreatedUnit(), "faeriefire", udg_DamageEventTarget)
                                    SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_DamageEventAmount / 2.00)
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func021C() then
                                    udg_Point = GetUnitLoc(udg_Arct)
                                    CreateNUnitsAtLoc(1, 0x68303045, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLifeBJ(0.20, 0x42544C46, GetLastCreatedUnit())
                                    RemoveLocation(udg_Point)
                                    UnitAddAbilityBJ(0x41303446, GetLastCreatedUnit())
                                    IssueTargetOrderBJ(GetLastCreatedUnit(), "thunderbolt", udg_DamageEventTarget)
                                    if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func021Func008C() then
                                        udg_EnchantCritBool = true
                                        udg_ChanceCrit = udg_ChanceCrit + 5.00
                                        StartTimerBJ(udg_EnchantCritTimer, false, 5.00)
                                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                                    endif
                                endif
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022C() then
                                    udg_Point = GetUnitLoc(udg_DamageEventTarget)
                                    udg_UnitGroup = GetUnitsInRangeOfLocAll(300.00, udg_Point)
                                    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Arcane Nova.mdx")
                                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                                    RemoveLocation(udg_Point)
                                    GroupRemoveUnitSimple(udg_DamageEventTarget, udg_UnitGroup)
                                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                                    ForGroupBJ(udg_UnitGroup, function Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func022Func008A)
                                    DestroyGroup(udg_UnitGroup)
                                endif
                            else
                                if Trig_Damage_Effects_Func001Func002Func006Func002Func001Func001Func015Func002C() then
                                    UnitDamageTargetBJ(udg_DamageEventTarget, udg_DamageEventSource, udg_DamageEventAmount, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Damage_Effects
    gg_trg_Damage_Effects = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Damage_Effects, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Damage_Effects, Condition(function Trig_Damage_Effects_Conditions))
    TriggerAddAction(gg_trg_Damage_Effects, function Trig_Damage_Effects_Actions)
endfunction
function Trig_Unit_Indexer_Func005Func002C returns boolean
    if not (udg_UnitIndexLock[udg_UDex] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Unit_Indexer_Func005C returns boolean
    if not (GetUnitUserData(udg_UDexUnits[udg_UDex]) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Unit_Indexer_Func011Func003C returns boolean
    if not (udg_UDexWasted == 15) then
        return false
    endif
    return true
endfunction
function Trig_Unit_Indexer_Func011Func005C returns boolean
    if not (udg_UDexRecycle == 0) then
        return false
    endif
    return true
endfunction
function Trig_Unit_Indexer_Func011C returns boolean
    if not udg_UnitIndexerEnabled then
        return false
    endif
    if not (GetUnitUserData(GetFilterUnit()) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Unit_Indexer_Actions
    ExecuteFunc("InitializeUnitIndexer")
endfunction
function ClearUnitIndex
    if Trig_Unit_Indexer_Func005C() then
        udg_UnitIndexLock[udg_UDex] = udg_UnitIndexLock[udg_UDex] - 1
        if Trig_Unit_Indexer_Func005Func002C() then
            udg_UDexNext[udg_UDexPrev[udg_UDex]] = udg_UDexNext[udg_UDex]
            udg_UDexPrev[udg_UDexNext[udg_UDex]] = udg_UDexPrev[udg_UDex]
            udg_UDexPrev[udg_UDex] = 0
            udg_UnitIndexEvent = 0.00
            udg_UnitIndexEvent = 2.00
            udg_UnitIndexEvent = 0.00
            udg_UDexUnits[udg_UDex] = null
            udg_UDexNext[udg_UDex] = udg_UDexRecycle
            udg_UDexRecycle = udg_UDex
        endif
    endif
endfunction
function IndexUnit returns boolean
    integer pdex = udg_UDex
    integer ndex
    if Trig_Unit_Indexer_Func011C() then
        udg_UDexWasted = udg_UDexWasted + 1
        if Trig_Unit_Indexer_Func011Func003C() then
            udg_UDexWasted = 0
            udg_UDex = udg_UDexNext[0]
            loop
                exitwhen udg_UDex == 0
                ndex = udg_UDexNext[udg_UDex]
                ClearUnitIndex()
                udg_UDex = ndex
            endloop
        endif
        if Trig_Unit_Indexer_Func011Func005C() then
            udg_UDex = udg_UDexGen + 1
            udg_UDexGen = udg_UDex
        else
            udg_UDex = udg_UDexRecycle
            udg_UDexRecycle = udg_UDexNext[udg_UDex]
        endif
        udg_UDexUnits[udg_UDex] = GetFilterUnit()
        SetUnitUserData(udg_UDexUnits[udg_UDex], udg_UDex)
        udg_UDexPrev[udg_UDexNext[0]] = udg_UDex
        udg_UDexNext[udg_UDex] = udg_UDexNext[0]
        udg_UDexNext[0] = udg_UDex
        udg_UnitIndexLock[udg_UDex] = 1
        udg_UnitIndexEvent = 0.00
        udg_UnitIndexEvent = 1.00
        udg_UnitIndexEvent = 0.00
        udg_UDex = pdex
    endif
    return false
endfunction
function InitializeUnitIndexer
    integer i = 16
    boolexpr b = Filter(function IndexUnit)
    region re = CreateRegion()
    trigger t = GetTriggeringTrigger()
    rect r = GetWorldBounds()
    RegionAddRect(re, r)
    TriggerRegisterEnterRegion(t, re, b)
    TriggerClearActions(t)
    TriggerAddAction(t, function ClearUnitIndex)
    udg_UnitIndexerEnabled = true
    loop
        i = i - 1
        GroupEnumUnitsOfPlayer(bj_lastCreatedGroup, Player(i), b)
        exitwhen i == 0
    endloop
    RemoveRect(r)
    udg_UnitIndexEvent = 3.00
    udg_UnitIndexEvent = 0.00
endfunction
function InitTrig_Unit_Indexer
    gg_trg_Unit_Indexer = CreateTrigger()
    TriggerAddAction(gg_trg_Unit_Indexer, function Trig_Unit_Indexer_Actions)
endfunction
function Trig_Damage_Engine_Func009C returns boolean
    if not (not IsUnitType(udg_TempUnit, UNIT_TYPE_STRUCTURE)) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func044C returns boolean
    if not (udg_DamageEventAmount == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func049Func002Func003C returns boolean
    if not udg_DamageEventExplodesUnit then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func049Func002Func008Func004C returns boolean
    if not (udg_DmgEvN == 1) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func049Func002Func008C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_DamageEventTarget) < udg_DmgEvLife) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func049Func002C returns boolean
    if not (udg_DamageEventAmount > udg_DamageEventPrevAmt) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func049C returns boolean
    if not (udg_DamageEventAmount != udg_DamageEventPrevAmt) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func081C returns boolean
    if not (udg_DamageEvent == 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func092Func006Func003Func007C returns boolean
    if not udg_UnitDamageRegistered[udg_UDex] then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func092Func006Func003C returns boolean
    if not (udg_DamageEventsWasted == 15) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func092Func006C returns boolean
    if not udg_UnitDamageRegistered[udg_UDex] then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Func092C returns boolean
    if not (udg_UnitIndexEvent == 1.00) then
        return false
    endif
    return true
endfunction
function Trig_Damage_Engine_Actions
    udg_DamageBlockingAbility = 0x41303032
    udg_DamageTypeSpell = 1
    udg_DamageTypeDOT = 2
    udg_DamageTypeRanged = 3
    ExecuteFunc("InitDamageEvent")
endfunction
function DmgEvFilter returns boolean
    if Trig_Damage_Engine_Func009C() then
        return true
    endif
    return false
endfunction
function DmgEvRemoveAbilities
    real r
    loop
        udg_DmgEvN = udg_DmgEvN - 1
        r = GetWidgetLife(udg_DmgEvStack[udg_DmgEvN])
        UnitRemoveAbilityBJ(udg_DamageBlockingAbility, udg_DmgEvStack[udg_DmgEvN])
        SetWidgetLife(udg_DmgEvStack[udg_DmgEvN], r)
        udg_DmgEvStack[udg_DmgEvN] = null
        exitwhen udg_DmgEvN == 0
    endloop
endfunction
function DmgEvSetVars
    udg_DamageEventAmount = GetEventDamage()
    udg_DamageEventSource = GetEventDamageSource()
    udg_DamageEventTarget = GetTriggerUnit()
endfunction
function FireDmgEv
    boolean b = GetUnitAbilityLevel(udg_DamageEventTarget, udg_DamageBlockingAbility) > 0
    real life = 0
    real pain = 0
    if b then
        life = GetWidgetLife(udg_DamageEventTarget)
        UnitRemoveAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
        SetWidgetLife(udg_DamageEventTarget, life)
        pain = GetWidgetLife(udg_DamageEventTarget)
    endif
    udg_DamageEventPrevAmt = udg_DamageEventAmount
    udg_DamageEventExplodesUnit = false
    udg_DamageEventOverride = false
    if Trig_Damage_Engine_Func044C() then
        udg_DamageEvent = 2.00
    else
        udg_DamageModifierEvent = 1.00
        udg_DamageEvent = 1.00
    endif
    if b then
        UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
        SetWidgetLife(udg_DamageEventTarget, life + GetWidgetLife(udg_DamageEventTarget) - pain)
    endif
    if Trig_Damage_Engine_Func049C() then
        udg_DmgEvLife = GetUnitStateSwap(UNIT_STATE_LIFE, udg_DamageEventTarget) + (udg_DamageEventPrevAmt - udg_DamageEventAmount)
        if Trig_Damage_Engine_Func049Func002C() then
            SetUnitLifeBJ(udg_DamageEventTarget, RMaxBJ(0.41, udg_DmgEvLife))
            if udg_DmgEvLife <= .405 then
                if Trig_Damage_Engine_Func049Func002Func003C() then
                    SetUnitExplodedBJ(udg_DamageEventTarget, true)
                endif
                DisableTrigger(udg_DamageEventTrigger)
                UnitDamageTarget(udg_DamageEventSource, udg_DamageEventTarget, 999, false, false, null, null, null)
                EnableTrigger(udg_DamageEventTrigger)
            endif
        else
            if Trig_Damage_Engine_Func049Func002Func008C() then
                UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
                udg_DmgEvStack[udg_DmgEvN] = udg_DamageEventTarget
                udg_DmgEvN = udg_DmgEvN + 1
                if Trig_Damage_Engine_Func049Func002Func008Func004C() then
                    TimerStart(udg_DmgEvTimer, 0, false, function DmgEvRemoveAbilities)
                endif
            endif
            SetUnitLifeBJ(udg_DamageEventTarget, udg_DmgEvLife)
        endif
    endif
endfunction
function FireRecursiveDmgEv
    real d = udg_DamageEventAmount
    unit s = udg_DamageEventSource
    unit t = udg_DamageEventTarget
    integer ptype = udg_DmgTypPrev
    boolean explode = udg_DamageEventExplodesUnit
    boolean override = udg_DamageEventOverride
    real prev = udg_DamageEventPrevAmt
    DmgEvSetVars()
    if udg_DamageEventTarget != t or udg_DamageEventSource != s or udg_DamageEventAmount != d or udg_DamageEventType != ptype then
        udg_DamageEvent = 0.00
        udg_DamageModifierEvent = 0.00
        FireDmgEv()
    else
        ClearTextMessagesBJ(GetPlayersAll())
        DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_064")
    endif
    udg_DamageEventOverride = override
    udg_DamageEventExplodesUnit = explode
    udg_DamageEventPrevAmt = prev
    udg_DmgTypPrev = ptype
    udg_DamageEventAmount = d
    udg_DamageEventSource = s
    udg_DamageEventTarget = t
endfunction
function OnDmgEv returns boolean
    if Trig_Damage_Engine_Func081C() then
        udg_DmgTypPrev = udg_DamageEventType
        DmgEvSetVars()
        FireDmgEv()
        udg_DamageModifierEvent = 0.00
        udg_DamageEvent = 0.00
        udg_DamageEventType = 0
    else
        FireRecursiveDmgEv()
    endif
    return false
endfunction
function CreateDmgEv
    udg_DamageEventTrigger = CreateTrigger()
    TriggerAddCondition(udg_DamageEventTrigger, Filter(function OnDmgEv))
endfunction
function SetupDmgEv returns boolean
    integer pdex = udg_UDex
    if Trig_Damage_Engine_Func092C() then
        udg_TempUnit = udg_UDexUnits[udg_UDex]
        if GetUnitAbilityLevel(udg_TempUnit, 0x416C6F63) == 0 and DmgEvFilter() then
            udg_UnitDamageRegistered[udg_UDex] = true
            TriggerRegisterUnitEvent(udg_DamageEventTrigger, udg_TempUnit, EVENT_UNIT_DAMAGED)
        endif
    else
        if Trig_Damage_Engine_Func092Func006C() then
            udg_UnitDamageRegistered[udg_UDex] = false
            udg_DamageEventsWasted = udg_DamageEventsWasted + 1
            if Trig_Damage_Engine_Func092Func006Func003C() then
                udg_DamageEventsWasted = 0
                DestroyTrigger(udg_DamageEventTrigger)
                CreateDmgEv()
                udg_UDex = udg_UDexNext[0]
                loop
                    exitwhen udg_UDex == 0
                    if Trig_Damage_Engine_Func092Func006Func003Func007C() then
                        TriggerRegisterUnitEvent(udg_DamageEventTrigger, udg_UDexUnits[udg_UDex], EVENT_UNIT_DAMAGED)
                    endif
                    udg_UDex = udg_UDexNext[udg_UDex]
                endloop
                udg_UDex = pdex
            endif
        endif
    endif
    return false
endfunction
function InitDamageEvent
    CreateDmgEv()
    TriggerAddCondition(GetTriggeringTrigger(), Filter(function SetupDmgEv))
    udg_UnitIndexerEnabled = false
    udg_TempUnit = CreateUnit(Player(15), 0x756C6F63, 0, 0, 0)
    udg_UnitIndexerEnabled = true
    UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_TempUnit)
    RemoveUnit(udg_TempUnit)
    StartTimerBJ(udg_DmgEvTimer, false, 0.00)
    ConditionalTriggerExecute(GetTriggeringTrigger())
endfunction
function InitTrig_Damage_Engine
    gg_trg_Damage_Engine = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Damage_Engine, "udg_UnitIndexEvent", EQUAL, 1.00)
    TriggerRegisterVariableEvent(gg_trg_Damage_Engine, "udg_UnitIndexEvent", EQUAL, 2.00)
    TriggerAddAction(gg_trg_Damage_Engine, function Trig_Damage_Engine_Actions)
endfunction
function Trig_Crit_Specialeffect_Actions
    CameraSetEQNoiseForPlayer(Player(0), 3.00)
    TriggerSleepAction(0.15)
    CameraClearNoiseForPlayer(Player(0))
endfunction
function InitTrig_Crit_Specialeffect
    gg_trg_Crit_Specialeffect = CreateTrigger()
    TriggerAddAction(gg_trg_Crit_Specialeffect, function Trig_Crit_Specialeffect_Actions)
endfunction
function Trig_Augment_Info_Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_n009_0061) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Info_Func001Func007Func001Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h012_0013) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Info_Func001Func007Func001C returns boolean
    if not (GetTriggerUnit() == gg_unit_h012_0011) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Info_Func001Func007C returns boolean
    if not (GetTriggerUnit() == gg_unit_h012_0012) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Info_Func001C returns boolean
    if not (GetUnitTypeId(GetTriggerUnit()) == 0x68303132) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Info_Actions
    if Trig_Augment_Info_Func001C() then
        udg_Target = GetTriggerUnit()
        RemoveLocation(udg_TargetPoint)
        udg_TargetPoint = GetUnitLoc(udg_Target)
        ClearTextMessagesBJ(GetPlayersAll())
        udg_AugmentValue = GetUnitUserData(udg_Target)
        if Trig_Augment_Info_Func001Func007C() then
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4699")
        else
            if Trig_Augment_Info_Func001Func007Func001C() then
                DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4698")
            else
                if Trig_Augment_Info_Func001Func007Func001Func001C() then
                    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_4697")
                endif
            endif
        endif
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Стоимость: " + I2S(udg_AugmentCost[udg_AugmentValue]))
    else
        if Trig_Augment_Info_Func001Func001C() then
            ClearTextMessagesBJ(GetPlayersAll())
        endif
    endif
endfunction
function InitTrig_Augment_Info
    gg_trg_Augment_Info = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Augment_Info, Player(0), true)
    TriggerAddAction(gg_trg_Augment_Info, function Trig_Augment_Info_Actions)
endfunction
function Trig_Augment_Buy_Conditions returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303047) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Buy_Func001Func010Func001Func001C returns boolean
    if not (udg_Target == gg_unit_h012_0013) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Buy_Func001Func010Func001C returns boolean
    if not (udg_Target == gg_unit_h012_0011) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Buy_Func001Func010C returns boolean
    if not (udg_Target == gg_unit_h012_0012) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Buy_Func001C returns boolean
    if not (GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) >= udg_AugmentCost[udg_AugmentValue]) then
        return false
    endif
    return true
endfunction
function Trig_Augment_Buy_Actions
    if Trig_Augment_Buy_Func001C() then
        udg_AugmentValue = GetUnitUserData(udg_Target)
        udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
        DestroyTextTagBJ(udg_GiftText[udg_AugmentValue])
        udg_Point = GetUnitLoc(udg_Target)
        CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
        RemoveLocation(udg_Point)
        udg_GiftText[udg_AugmentValue] = GetLastCreatedTextTag()
        udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
        ClearTextMessagesBJ(GetPlayersAll())
        if Trig_Augment_Buy_Func001Func010C() then
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5838")
        else
            if Trig_Augment_Buy_Func001Func010Func001C() then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5837")
            else
                if Trig_Augment_Buy_Func001Func010Func001Func001C() then
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5836")
                endif
            endif
        endif
        udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Стоимость: " + I2S(udg_AugmentCost[udg_AugmentValue]))
        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_AugmentPrice)
    else
        PlaySoundOnUnitBJ(gg_snd_Error, 100, udg_Target)
    endif
    AddItemToStockBJ(0x49303047, GetTriggerUnit(), 0, 1)
endfunction
function InitTrig_Augment_Buy
    gg_trg_Augment_Buy = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Augment_Buy, EVENT_PLAYER_UNIT_SELL_ITEM)
    TriggerAddCondition(gg_trg_Augment_Buy, Condition(function Trig_Augment_Buy_Conditions))
    TriggerAddAction(gg_trg_Augment_Buy, function Trig_Augment_Buy_Actions)
endfunction
function Trig_WhosYourDaddy_Conditions returns boolean
    if not (GetTriggerUnit() == udg_AntiCheatUnit[2]) then
        return false
    endif
    return true
endfunction
function Trig_WhosYourDaddy_Actions
    CustomDefeatBJ(Player(0), "TRIGSTR_3881")
endfunction
function InitTrig_WhosYourDaddy
    gg_trg_WhosYourDaddy = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_WhosYourDaddy, Player(10), EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_WhosYourDaddy, Condition(function Trig_WhosYourDaddy_Conditions))
    TriggerAddAction(gg_trg_WhosYourDaddy, function Trig_WhosYourDaddy_Actions)
endfunction
function Trig_GreedIsGood_Conditions returns boolean
    if not (GetPlayerState(Player(10), PLAYER_STATE_RESOURCE_GOLD) > 0) then
        return false
    endif
    return true
endfunction
function Trig_GreedIsGood_Actions
    CustomDefeatBJ(Player(0), "TRIGSTR_3879")
endfunction
function InitTrig_GreedIsGood
    gg_trg_GreedIsGood = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_GreedIsGood, 2.00)
    TriggerAddCondition(gg_trg_GreedIsGood, Condition(function Trig_GreedIsGood_Conditions))
    TriggerAddAction(gg_trg_GreedIsGood, function Trig_GreedIsGood_Actions)
endfunction
function Trig_ISeeDeadPeople_Actions
endfunction
function InitTrig_ISeeDeadPeople
    gg_trg_ISeeDeadPeople = CreateTrigger()
    DisableTrigger(gg_trg_ISeeDeadPeople)
    TriggerRegisterTimerEventPeriodic(gg_trg_ISeeDeadPeople, 2.00)
    TriggerAddAction(gg_trg_ISeeDeadPeople, function Trig_ISeeDeadPeople_Actions)
endfunction
function Trig_Camera_Hero_Actions
    SetCameraTargetController(udg_Arct, 0, 0, false)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, I2R(udg_CameraAngle), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, udg_CameraTurn, 0.32)
endfunction
function InitTrig_Camera_Hero
    gg_trg_Camera_Hero = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Hero)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Hero, 0.32)
    TriggerAddAction(gg_trg_Camera_Hero, function Trig_Camera_Hero_Actions)
endfunction
function Trig_Camera_Tree_Actions
    PanCameraToTimed(GetLocationX(udg_TargetPoint), GetLocationY(udg_TargetPoint), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, I2R(udg_CameraAngle), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, 90.00, 0.32)
endfunction
function InitTrig_Camera_Tree
    gg_trg_Camera_Tree = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Tree)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Tree, 0.04)
    TriggerAddAction(gg_trg_Camera_Tree, function Trig_Camera_Tree_Actions)
endfunction
function Trig_Camera_Fix_Actions
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
endfunction
function InitTrig_Camera_Fix
    gg_trg_Camera_Fix = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Fix)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Fix, 0.04)
    TriggerAddAction(gg_trg_Camera_Fix, function Trig_Camera_Fix_Actions)
endfunction
function Trig_Camera_Boss_Actions
    SetCameraTargetController(udg_Arct, 0, 0, false)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, 316.00, 0.32)
    udg_Point = GetUnitLoc(udg_Arct)
    udg_Point2 = GetUnitLoc(udg_EM_BossUnit)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, AngleBetweenPoints(udg_Point, udg_Point2), 0.32)
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction
function InitTrig_Camera_Boss
    gg_trg_Camera_Boss = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Boss)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Boss, 0.04)
    TriggerAddAction(gg_trg_Camera_Boss, function Trig_Camera_Boss_Actions)
endfunction
function Trig_Camera_Angle_Increase_Func001C returns boolean
    if not (R2I(udg_CameraTurn) < 360) then
        return false
    endif
    return true
endfunction
function Trig_Camera_Angle_Increase_Actions
    if Trig_Camera_Angle_Increase_Func001C() then
        udg_CameraTurn = udg_CameraTurn + 20.00
    endif
endfunction
function InitTrig_Camera_Angle_Increase
    gg_trg_Camera_Angle_Increase = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Angle_Increase)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Angle_Increase, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_RIGHT)
    TriggerAddAction(gg_trg_Camera_Angle_Increase, function Trig_Camera_Angle_Increase_Actions)
endfunction
function Trig_Camera_Angle_Decrease_Func001C returns boolean
    if not (R2I(udg_CameraTurn) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Camera_Angle_Decrease_Actions
    if Trig_Camera_Angle_Decrease_Func001C() then
        udg_CameraTurn = udg_CameraTurn - 20.00
    endif
endfunction
function InitTrig_Camera_Angle_Decrease
    gg_trg_Camera_Angle_Decrease = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Angle_Decrease)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Angle_Decrease, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_LEFT)
    TriggerAddAction(gg_trg_Camera_Angle_Decrease, function Trig_Camera_Angle_Decrease_Actions)
endfunction
function Trig_Camera_Increase_Func001C returns boolean
    if not (udg_CameraDistance < udg_CameraMax) then
        return false
    endif
    return true
endfunction
function Trig_Camera_Increase_Actions
    if Trig_Camera_Increase_Func001C() then
        udg_CameraDistance = udg_CameraDistance + 100
    endif
endfunction
function InitTrig_Camera_Increase
    gg_trg_Camera_Increase = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Increase)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Increase, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
    TriggerAddAction(gg_trg_Camera_Increase, function Trig_Camera_Increase_Actions)
endfunction
function Trig_Camera_Decrease_Func001C returns boolean
    if not (udg_CameraDistance > udg_CameraMin) then
        return false
    endif
    return true
endfunction
function Trig_Camera_Decrease_Actions
    if Trig_Camera_Decrease_Func001C() then
        udg_CameraDistance = udg_CameraDistance - 100
    endif
endfunction
function InitTrig_Camera_Decrease
    gg_trg_Camera_Decrease = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Decrease)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Decrease, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
    TriggerAddAction(gg_trg_Camera_Decrease, function Trig_Camera_Decrease_Actions)
endfunction
function Trig_Trees_Camera_Off_Func009Func002Func002Func005Func004Func002C returns boolean
    if not udg_EM_BossCreate[2] then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009Func002Func002Func005Func004C returns boolean
    if not udg_EM_BossCreate[3] then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009Func002Func002Func005Func006C returns boolean
    if not udg_ER_Logic then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009Func002Func002Func005C returns boolean
    if not udg_EM_BossRoom then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009Func002Func002C returns boolean
    if not udg_CS_Bool then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009Func002C returns boolean
    if not udg_OnkieRoom then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func009C returns boolean
    if not udg_EnchantingRoom then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Func018C returns boolean
    if not udg_Tutorial[3] then
        return false
    endif
    return true
endfunction
function Trig_Trees_Camera_Off_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    CameraSetSmoothingFactorBJ(0.00)
    SelectUnitSingle(udg_Arct)
    ClearTextMessagesBJ(GetPlayersAll())
    DisableTrigger(gg_trg_Camera_Tree)
    EnableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Leave_Hero_Regions)
    AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
    if Trig_Trees_Camera_Off_Func009C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Cavern)
        udg_Point = GetRectCenter(gg_rct_Enchanting_Room_Enter)
        udg_Camera = gg_cam_Enchanting_Cavern
    else
        if Trig_Trees_Camera_Off_Func009Func002C() then
            SetCameraBoundsToRect(gg_rct_Camera_Bounds_Onkie)
            udg_Point = GetRectCenter(gg_rct_Onkie_Room_Enter)
            udg_Camera = gg_cam_Onkie_Room
        else
            SetCameraBoundsToRect(GetPlayableMapRect())
            if Trig_Trees_Camera_Off_Func009Func002Func002C() then
                ConditionalTriggerExecute(gg_trg_Coliseum_Start)
                udg_Point = GetRectCenter(gg_rct_Coliseum_Enter)
                CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
            else
                if Trig_Trees_Camera_Off_Func009Func002Func002Func005C() then
                    SetCameraBoundsToRect(GetPlayableMapRect())
                    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                    udg_Point = GetRectCenter(gg_rct_Boss_Room_Enter)
                    if Trig_Trees_Camera_Off_Func009Func002Func002Func005Func004C() then
                        RemoveLocation(udg_Point)
                        udg_Point = GetRectCenter(gg_rct_Boss_3_Room_Enter)
                        EnableTrigger(gg_trg_Camera_Boss)
                    else
                        EnableTrigger(gg_trg_Camera_Hero)
                        if Trig_Trees_Camera_Off_Func009Func002Func002Func005Func004Func002C() then
                            RemoveLocation(udg_Point)
                            udg_Point = GetRectCenter(gg_rct_Boss_2_Room_Enter)
                        endif
                    endif
                    DisableTrigger(gg_trg_Camera_Fix)
                else
                    if Trig_Trees_Camera_Off_Func009Func002Func002Func005Func006C() then
                        udg_Point = GetRectCenter(gg_rct_Arena_Enter)
                        EnableTrigger(gg_trg_Camera_Hero)
                        DisableTrigger(gg_trg_Camera_Fix)
                    else
                        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
                        udg_Point = GetRectCenter(gg_rct_Trees_Leave)
                        udg_Camera = gg_cam_Camera_Portal_Room
                    endif
                endif
            endif
        endif
    endif
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    udg_CameraDistance = 1700
    udg_CameraAngle = 300
    TriggerSleepAction(0.10)
    if Trig_Trees_Camera_Off_Func018C() then
        ConditionalTriggerExecute(gg_trg_Tutorial02)
    endif
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Trees_Camera_Off
    gg_trg_Trees_Camera_Off = CreateTrigger()
    DisableTrigger(gg_trg_Trees_Camera_Off)
    TriggerRegisterPlayerEventEndCinematic(gg_trg_Trees_Camera_Off, Player(0))
    TriggerAddAction(gg_trg_Trees_Camera_Off, function Trig_Trees_Camera_Off_Actions)
endfunction
function Trig_Trees_Choose_ESC_Actions
    CameraSetSmoothingFactorBJ(10.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    ClearTextMessagesBJ(GetPlayersAll())
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    ResetTerrainFogBJ()
    EnableTrigger(gg_trg_Trees_Camera_Off)
    DisableTrigger(gg_trg_Camera_Fix)
    udg_Point = GetRectCenter(gg_rct_Stop_Unit)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Boss)
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Decrease)
    SetCameraBoundsToRect(gg_rct_Abilities)
    EnableTrigger(gg_trg_Camera_Tree)
    udg_Target = gg_unit_h006_0035
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    DisableTrigger(gg_trg_Leave_Hero_Regions)
    udg_Camera = gg_cam_Abilities_Tree
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    SelectUnitSingle(gg_unit_h006_0035)
    udg_CameraDistance = 1400
    udg_CameraAngle = 270
    TriggerExecute(gg_trg_Trees_Specialeffects)
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Trees_Choose_ESC
    gg_trg_Trees_Choose_ESC = CreateTrigger()
    DisableTrigger(gg_trg_Trees_Choose_ESC)
    TriggerRegisterPlayerEventEndCinematic(gg_trg_Trees_Choose_ESC, Player(0))
    TriggerAddAction(gg_trg_Trees_Choose_ESC, function Trig_Trees_Choose_ESC_Actions)
endfunction
function Trig_Enter_Regions_Conditions returns boolean
    if not (GetEnteringUnit() == gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func007C returns boolean
    if not IsUnitInRegion(udg_Region1, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func008C returns boolean
    if not IsUnitInRegion(udg_Region2, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func009C returns boolean
    if not IsUnitInRegion(udg_Region10, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func010Func003C returns boolean
    if not udg_TutorialHintsOn then
        return false
    endif
    if not (not udg_TutorialHint[6]) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func010C returns boolean
    if not IsUnitInRegion(udg_Region11, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func011Func010C returns boolean
    if not udg_Tutorial[1] then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func011C returns boolean
    if not IsUnitInRegion(udg_Region9, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func012C returns boolean
    if not IsUnitInRegion(udg_Region4, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func013Func003C returns boolean
    if not udg_TutorialHintsOn then
        return false
    endif
    if not (not udg_TutorialHint[1]) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func013C returns boolean
    if not IsUnitInRegion(udg_Region5, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func014C returns boolean
    if not IsUnitInRegion(udg_Region8, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func015C returns boolean
    if not IsUnitInRegion(udg_Region7, gg_unit_H000_0004) then
        return false
    endif
    return true
endfunction
function Trig_Enter_Regions_Func018002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Enter_Regions_Func021002
    RemoveUnit(GetEnumUnit())
endfunction
function Trig_Enter_Regions_Actions
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    DisableTrigger(gg_trg_Artefactorium_Damage)
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    if Trig_Enter_Regions_Func007C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Meditate)
        AddUnitAnimationPropertiesBJ(true, "gold", gg_unit_H000_0004)
        udg_Camera = gg_cam_Camera_Abilities
        EnableTrigger(gg_trg_Trees_Choose_ESC)
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_3849")
    endif
    if Trig_Enter_Regions_Func008C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_2)
        udg_Camera = gg_cam_Camera_Workshop_2
    endif
    if Trig_Enter_Regions_Func009C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
        udg_Camera = gg_cam_Camera_Workshop
    endif
    if Trig_Enter_Regions_Func010C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_1)
        udg_Camera = gg_cam_Camera_Workshop_1
        if Trig_Enter_Regions_Func010Func003C() then
            udg_TutorialHint[6] = true
            DialogClearBJ(udg_TeleportDialog)
            DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_5348")
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5349")
            BlzEnableCursor(true)
            DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
            udg_Point = GetRectCenter(gg_rct_Workshop_Core)
            CreateItemLoc(0x49303132, udg_Point)
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 3
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(0x4930305A, udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(0x49303130, udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            RemoveLocation(udg_Point)
        endif
        EnableTrigger(gg_trg_Core_Item_Pickup)
        DisableTrigger(gg_trg_Item_Pickup)
    endif
    if Trig_Enter_Regions_Func011C() then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
        udg_Camera = gg_cam_Camera_Portal_Room
        udg_Point = GetRectCenter(gg_rct_Room_Portal_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Trees_Leave)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        if Trig_Enter_Regions_Func011Func010C() then
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4783", gg_snd_8F, "TRIGSTR_4784", bj_TIMETYPE_ADD, 0.00, false)
            udg_Tutorial[1] = false
        endif
    endif
    if Trig_Enter_Regions_Func012C() then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetTerrainFogExBJ(0, 1500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
        udg_Camera = gg_cam_Camera_Workshop
        udg_Point = GetRectCenter(gg_rct_Room_Workshop_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Training)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
    endif
    if Trig_Enter_Regions_Func013C() then
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Gate)
        udg_Camera = gg_cam_Camera_Portal
        if Trig_Enter_Regions_Func013Func003C() then
            udg_TutorialHint[1] = true
            DialogClearBJ(udg_TeleportDialog)
            DialogSetMessageBJ(udg_TeleportDialog, "TRIGSTR_5100")
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5101")
            BlzEnableCursor(true)
            DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
        endif
    endif
    if Trig_Enter_Regions_Func014C() then
        SuspendHeroXPBJ(false, udg_Arct)
        SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
        LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
        EnablePreSelect(true, true)
        udg_Target = udg_Arct
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Artefactorium)
        udg_Camera = gg_cam_Camera_Artefactorium
        udg_Artefactorium = true
        udg_Point = GetRectCenter(gg_rct_Artefactorium_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
        SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
        SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
        EnableTrigger(gg_trg_Artefactorium_Damage)
    endif
    if Trig_Enter_Regions_Func015C() then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetTerrainFogExBJ(0, 1500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        LeaderboardDisplayBJ(false, udg_CO_ComboBoard)
        EnablePreSelect(false, false)
        SetTerrainFogExBJ(0, 500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_2)
        udg_Camera = gg_cam_Camera_Workshop_2
        udg_Artefactorium = false
        udg_Point = GetRectCenter(gg_rct_Vault_Machinery_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Room_Portal_Enter_2)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        DestroyEffectBJ(udg_AR_SealEffect)
        ClearTextMessagesBJ(GetPlayersAll())
    endif
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(11))
    ForGroupBJ(udg_UnitGroup, function Trig_Enter_Regions_Func018002)
    DestroyGroup(udg_UnitGroup)
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(9))
    ForGroupBJ(udg_UnitGroup, function Trig_Enter_Regions_Func021002)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Enter_Regions
    gg_trg_Enter_Regions = CreateTrigger()
    DisableTrigger(gg_trg_Enter_Regions)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Training)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Room_Portal_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Portal)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Artefatorium_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Artefatorium_Leave_2)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Machinery_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Room_Workshop_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Machinery)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Workshop_Machinery)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Workshop_Core)
    TriggerAddCondition(gg_trg_Enter_Regions, Condition(function Trig_Enter_Regions_Conditions))
    TriggerAddAction(gg_trg_Enter_Regions, function Trig_Enter_Regions_Actions)
endfunction
function Trig_Leave_Hero_Regions_Conditions returns boolean
    if not (GetLeavingUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Leave_Hero_Regions_Actions
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
    udg_Camera = gg_cam_Camera_Portal_Room
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    DisableTrigger(gg_trg_Trees_Choose_ESC)
endfunction
function InitTrig_Leave_Hero_Regions
    gg_trg_Leave_Hero_Regions = CreateTrigger()
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Hero_Regions, gg_rct_Training)
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Hero_Regions, gg_rct_Portal)
    TriggerAddCondition(gg_trg_Leave_Hero_Regions, Condition(function Trig_Leave_Hero_Regions_Conditions))
    TriggerAddAction(gg_trg_Leave_Hero_Regions, function Trig_Leave_Hero_Regions_Actions)
endfunction
function Trig_Leave_Core_Conditions returns boolean
    if not (GetLeavingUnit() == udg_Arct) then
        return false
    endif
    return true
endfunction
function Trig_Leave_Core_Func006C returns boolean
    if not udg_AutosaveBool then
        return false
    endif
    return true
endfunction
function Trig_Leave_Core_Actions
    SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
    udg_Camera = gg_cam_Camera_Workshop
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    EnableTrigger(gg_trg_Item_Pickup)
    DisableTrigger(gg_trg_Core_Item_Pickup)
    if Trig_Leave_Core_Func006C() then
        udg_AutosaveBool = false
        EnableTrigger(gg_trg_Core_Autosave)
        udg_Autosave = GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD)
        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, 15000)
    endif
    ClearTextMessagesBJ(GetPlayersAll())
endfunction
function InitTrig_Leave_Core
    gg_trg_Leave_Core = CreateTrigger()
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Core, gg_rct_Workshop_Core)
    TriggerAddCondition(gg_trg_Leave_Core, Condition(function Trig_Leave_Core_Conditions))
    TriggerAddAction(gg_trg_Leave_Core, function Trig_Leave_Core_Actions)
endfunction
function Trig_Core_Autosave_Actions
    SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, udg_Autosave)
    ExecuteFunc("Autosave")
    DisableTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Core_Autosave
    gg_trg_Core_Autosave = CreateTrigger()
    DisableTrigger(gg_trg_Core_Autosave)
    TriggerRegisterPlayerStateEvent(gg_trg_Core_Autosave, Player(0), PLAYER_STATE_RESOURCE_GOLD, GREATER_THAN_OR_EQUAL, 15000.00)
    TriggerAddAction(gg_trg_Core_Autosave, function Trig_Core_Autosave_Actions)
endfunction
function Trig_Attributes_Multiboard_Actions
    CreateMultiboardBJ(1, 3, "TRIGSTR_6348")
    udg_AttributesBoard = GetLastCreatedMultiboard()
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 1, "ReplaceableTextures\\CommandButtons\\BTNArcturus.blp")
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 2, "ReplaceableTextures\\CommandButtons\\PASSkill20.blp")
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 3, "ReplaceableTextures\\CommandButtons\\PASSkill4.blp")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        MultiboardSetItemWidthBJ(udg_AttributesBoard, 1, GetForLoopIndexA(), 12.00)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
endfunction
function InitTrig_Attributes_Multiboard
    gg_trg_Attributes_Multiboard = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Attributes_Multiboard, 3.00)
    TriggerAddAction(gg_trg_Attributes_Multiboard, function Trig_Attributes_Multiboard_Actions)
endfunction
function Trig_Hero_Levelup_Actions
    udg_EX_LevelUp = udg_EX_LevelUp + 1
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\Holy_Retribution.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    SetUnitManaPercentBJ(GetTriggerUnit(), 100)
    SetUnitLifePercentBJ(GetTriggerUnit(), 100)
endfunction
function InitTrig_Hero_Levelup
    gg_trg_Hero_Levelup = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Hero_Levelup, gg_unit_H000_0004, EVENT_UNIT_HERO_LEVEL)
    TriggerAddAction(gg_trg_Hero_Levelup, function Trig_Hero_Levelup_Actions)
endfunction
function Trig_Dummy_Remove_Func002C returns boolean
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303039 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303045 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303034 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303133 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303134 then
        return true
    endif
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303035 then
        return true
    endif
    return false
endfunction
function Trig_Dummy_Remove_Conditions returns boolean
    if not Trig_Dummy_Remove_Func002C() then
        return false
    endif
    return true
endfunction
function Trig_Dummy_Remove_Actions
    RemoveUnit(GetTriggerUnit())
endfunction
function InitTrig_Dummy_Remove
    gg_trg_Dummy_Remove = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dummy_Remove, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dummy_Remove, Condition(function Trig_Dummy_Remove_Conditions))
    TriggerAddAction(gg_trg_Dummy_Remove, function Trig_Dummy_Remove_Actions)
endfunction
function Trig_Music_Edemium_Func004Func002Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Music_Edemium_Func004Func002C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Music_Edemium_Func004C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Music_Edemium_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    udg_RandomNumber = GetRandomInt(1, 4)
    if Trig_Music_Edemium_Func004C() then
        PlayMusic("/Edemium/MusicEdemium1.mp3")
    else
        if Trig_Music_Edemium_Func004Func002C() then
            PlayMusic("/Edemium/MusicEdemium2.mp3")
        else
            if Trig_Music_Edemium_Func004Func002Func001C() then
                PlayMusic("/Edemium/MusicEdemium3.mp3")
            else
                PlayMusic("/Edemium/MusicEdemium4.mp3")
            endif
        endif
    endif
endfunction
function InitTrig_Music_Edemium
    gg_trg_Music_Edemium = CreateTrigger()
    TriggerAddAction(gg_trg_Music_Edemium, function Trig_Music_Edemium_Actions)
endfunction
function Trig_Music_Castle_Func004Func001Func001C returns boolean
    if not (udg_RandomNumber == 3) then
        return false
    endif
    return true
endfunction
function Trig_Music_Castle_Func004Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Music_Castle_Func004C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Music_Castle_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    udg_RandomNumber = GetRandomInt(1, 4)
    if Trig_Music_Castle_Func004C() then
        PlayMusic("/Edemium/MusicCastle1.mp3")
    else
        if Trig_Music_Castle_Func004Func001C() then
            PlayMusic("/Edemium/MusicCastle2.mp3")
        else
            if Trig_Music_Castle_Func004Func001Func001C() then
                PlayMusic("/Edemium/MusicCastle3.mp3")
            else
                PlayMusic("/Edemium/MusicCastle4.mp3")
            endif
        endif
    endif
endfunction
function InitTrig_Music_Castle
    gg_trg_Music_Castle = CreateTrigger()
    TriggerAddAction(gg_trg_Music_Castle, function Trig_Music_Castle_Actions)
endfunction
function Trig_Trees_Specialeffects_Actions
    TriggerSleepAction(0.05)
    AddSpecialEffectTargetUnitBJ("chest", gg_unit_h001_0037, "Stomp.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction
function InitTrig_Trees_Specialeffects
    gg_trg_Trees_Specialeffects = CreateTrigger()
    TriggerAddAction(gg_trg_Trees_Specialeffects, function Trig_Trees_Specialeffects_Actions)
endfunction
function Trig_Tile_Damage_Func002Func003C returns boolean
    if not (GetTerrainTypeBJ(udg_Point) == 0x446C6176) then
        return false
    endif
    return true
endfunction
function Trig_Tile_Damage_Func002C returns boolean
    if not (not UnitHasBuffBJ(udg_Arct, 0x42486473)) then
        return false
    endif
    if not (GetTerrainTypeBJ(udg_Point) == 0x43706F73) then
        return false
    endif
    return true
endfunction
function Trig_Tile_Damage_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    if Trig_Tile_Damage_Func002C() then
        udg_AbilityPower = 15.00
        udg_AbilityPower = udg_AbilityPower * I2R(udg_Difficulty)
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Weapons\\snapMissile\\snapMissile.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    else
        if Trig_Tile_Damage_Func002Func003C() then
            udg_AbilityPower = 25.00
            udg_AbilityPower = udg_AbilityPower * I2R(udg_Difficulty)
            SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
            AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Weapons\\LavaSpawnMissile\\LavaSpawnMissile.mdl")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
        endif
    endif
    RemoveLocation(udg_Point)
endfunction
function InitTrig_Tile_Damage
    gg_trg_Tile_Damage = CreateTrigger()
    DisableTrigger(gg_trg_Tile_Damage)
    TriggerRegisterTimerEventPeriodic(gg_trg_Tile_Damage, 0.75)
    TriggerAddAction(gg_trg_Tile_Damage, function Trig_Tile_Damage_Actions)
endfunction
function Trig_Fade_Loop_Func001Func005C returns boolean
    if not udg_TempBool then
        return false
    endif
    return true
endfunction
function Trig_Fade_Loop_Func001Func006C returns boolean
    if not GetBooleanOr(GetBooleanAnd(udg_TempBool, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) <= LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)), GetBooleanAnd(not udg_TempBool, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) >= LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash))) then
        return false
    endif
    return true
endfunction
function Trig_Fade_Loop_Func001A
    udg_TempUnit = GetEnumUnit()
    udg_FadeUnitKey = GetHandleId(udg_TempUnit)
    udg_TempBool = LoadBooleanBJ(udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
    SetUnitVertexColorBJ(udg_TempUnit, 100.00, 100.00, 100.00, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash))
    if Trig_Fade_Loop_Func001Func005C() then
        SaveRealBJ(LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) - LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash), udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    else
        SaveRealBJ(LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) + LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash), udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    endif
    if Trig_Fade_Loop_Func001Func006C() then
        GroupRemoveUnitSimple(udg_TempUnit, udg_FadeSystemGroup)
        RemoveUnit(udg_TempUnit)
        FlushChildHashtableBJ(udg_FadeUnitKey, udg_FadeSystemHash)
    endif
endfunction
function Trig_Fade_Loop_Func002C returns boolean
    if not (CountUnitsInGroup(udg_FadeSystemGroup) == 0) then
        return false
    endif
    return true
endfunction
function Trig_Fade_Loop_Actions
    ForGroupBJ(udg_FadeSystemGroup, function Trig_Fade_Loop_Func001A)
    if Trig_Fade_Loop_Func002C() then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Fade_Loop
    gg_trg_Fade_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Fade_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Fade_Loop, 0.05)
    TriggerAddAction(gg_trg_Fade_Loop, function Trig_Fade_Loop_Actions)
endfunction
function Trig_Edemium_Transparent_Func004C returns boolean
    if not (udg_Transparent <= 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Edemium_Transparent_Actions
    udg_Transparent = udg_Transparent - 4.00
    SetUnitVertexColorBJ(udg_Arct, 100, 100, 100, udg_Transparent)
    if Trig_Edemium_Transparent_Func004C() then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Edemium_Transparent
    gg_trg_Edemium_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Edemium_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemium_Transparent, 0.10)
    TriggerAddAction(gg_trg_Edemium_Transparent, function Trig_Edemium_Transparent_Actions)
endfunction
function Trig_Follower_Movement_Func001Func001Func003C returns boolean
    if not (DistanceBetweenPoints(udg_Point, udg_Point2) >= 400.00) then
        return false
    endif
    return true
endfunction
function Trig_Follower_Movement_Func001Func001C returns boolean
    if not (CountUnitsInGroup(udg_FollowersGroup) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Follower_Movement_Func001A
    if Trig_Follower_Movement_Func001Func001C() then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = GetUnitLoc(GetEnumUnit())
        if Trig_Follower_Movement_Func001Func001Func003C() then
            RemoveLocation(udg_Point2)
            udg_Point2 = OffsetLocation(udg_Point, GetRandomReal(120.00, 150.00), GetRandomReal(50.00, 100.00))
            IssuePointOrderLoc(GetEnumUnit(), "attack", udg_Point2)
        endif
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
endfunction
function Trig_Follower_Movement_Actions
    ForGroupBJ(udg_FollowersGroup, function Trig_Follower_Movement_Func001A)
endfunction
function InitTrig_Follower_Movement
    gg_trg_Follower_Movement = CreateTrigger()
    DisableTrigger(gg_trg_Follower_Movement)
    TriggerRegisterTimerEventPeriodic(gg_trg_Follower_Movement, 1.00)
    TriggerAddAction(gg_trg_Follower_Movement, function Trig_Follower_Movement_Actions)
endfunction
function Trig_Follower_Dies_Conditions returns boolean
    if not IsUnitInGroup(GetTriggerUnit(), udg_FollowersGroup) then
        return false
    endif
    return true
endfunction
function Trig_Follower_Dies_Actions
    GroupRemoveUnitSimple(GetTriggerUnit(), udg_FollowersGroup)
endfunction
function InitTrig_Follower_Dies
    gg_trg_Follower_Dies = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Follower_Dies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Follower_Dies, Condition(function Trig_Follower_Dies_Conditions))
    TriggerAddAction(gg_trg_Follower_Dies, function Trig_Follower_Dies_Actions)
endfunction
function Trig_Item_Disperse_Func017C returns boolean
    if GetItemType(GetSpellTargetItem()) == ITEM_TYPE_CHARGED then
        return true
    endif
    if GetItemType(GetSpellTargetItem()) == ITEM_TYPE_ARTIFACT then
        return true
    endif
    return false
endfunction
function Trig_Item_Disperse_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x41303349) then
        return false
    endif
    if not Trig_Item_Disperse_Func017C() then
        return false
    endif
    return true
endfunction
function Trig_Item_Disperse_Func002Func001C returns boolean
    if not (GetItemLevel(GetSpellTargetItem()) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Item_Disperse_Func002C returns boolean
    if not (GetItemType(GetSpellTargetItem()) == ITEM_TYPE_CHARGED) then
        return false
    endif
    return true
endfunction
function Trig_Item_Disperse_Actions
    integer price
    if Trig_Item_Disperse_Func002C() then
        if Trig_Item_Disperse_Func002Func001C() then
            price = S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 1, 1)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 2, 2)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 3, 3))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 4, 4)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 5, 5)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 6, 6))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 7, 7)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 8, 8))
            price = price + 3 * udg_ART[6]
            AdjustPlayerStateBJ(price, GetOwningPlayer(GetSpellAbilityUnit()), PLAYER_STATE_RESOURCE_GOLD)
            CreateTextTagUnitBJ("+" + I2S(price), udg_Arct, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
        else
            price = S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 1, 1)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 2, 2)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 3, 3))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 4, 4))
            price = price + 3 * udg_ART[6]
            AdjustPlayerStateBJ(price, GetOwningPlayer(GetSpellAbilityUnit()), PLAYER_STATE_RESOURCE_GOLD)
            CreateTextTagUnitBJ("+" + I2S(price), udg_Arct, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
        endif
    endif
    udg_QG_Count[6] = udg_QG_Count[6] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 75.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
    udg_Point = GetItemLoc(GetSpellTargetItem())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    RemoveItem(GetSpellTargetItem())
endfunction
function InitTrig_Item_Disperse
    gg_trg_Item_Disperse = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Item_Disperse, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Item_Disperse, Condition(function Trig_Item_Disperse_Conditions))
    TriggerAddAction(gg_trg_Item_Disperse, function Trig_Item_Disperse_Actions)
endfunction
function Trig_Item_Pickup_Func001Func001Func001Func001C returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_POWERUP) then
        return false
    endif
    return true
endfunction
function Trig_Item_Pickup_Func001Func001Func001C returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_PURCHASABLE) then
        return false
    endif
    return true
endfunction
function Trig_Item_Pickup_Func001Func001C returns boolean
    if not (GetItemType(GetManipulatedItem()) == ITEM_TYPE_CAMPAIGN) then
        return false
    endif
    return true
endfunction
function Trig_Item_Pickup_Func001C returns boolean
    if not (GetItemTypeId(GetManipulatedItem()) == 0x4930304D) then
        return false
    endif
    return true
endfunction
function Trig_Item_Pickup_Actions
    if Trig_Item_Pickup_Func001C() then
        AdjustPlayerStateBJ(1, Player(0), PLAYER_STATE_RESOURCE_LUMBER)
        RemoveItem(GetManipulatedItem())
    else
        if Trig_Item_Pickup_Func001Func001C() then
            udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] = udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] + 1
            RemoveItem(GetManipulatedItem())
        else
            if Trig_Item_Pickup_Func001Func001Func001C() then
                ShowUnitShow(udg_CC_SecretUnit[GetItemLevel(GetManipulatedItem())])
                udg_CC_SecretUnlocked[GetItemLevel(GetManipulatedItem())] = true
                RemoveItem(GetManipulatedItem())
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                AddSpecialEffectTargetUnitBJ("overhead", gg_unit_H000_0004, "war3mapImported\\SoundEffect3.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                CreateTextTagUnitBJ("TRIGSTR_5638", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
            else
                if Trig_Item_Pickup_Func001Func001Func001Func001C() then
                    RemoveItem(GetManipulatedItem())
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Item_Pickup
    gg_trg_Item_Pickup = CreateTrigger()
    DisableTrigger(gg_trg_Item_Pickup)
    TriggerRegisterUnitEvent(gg_trg_Item_Pickup, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddAction(gg_trg_Item_Pickup, function Trig_Item_Pickup_Actions)
endfunction
function Trig_Item_Type_System_Conditions returns boolean
    if not (GetIssuedOrderIdBJ() != String2OrderIdBJ("creepheal")) then
        return false
    endif
    if not (GetItemType(GetOrderTargetItem()) == ITEM_TYPE_CHARGED) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func001Func002Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func001Func003Func002Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func001Func003C returns boolean
    if not (udg_ItemInt > 0) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func001C returns boolean
    if not (GetItemLevel(GetOrderTargetItem()) == 4) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func003Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func004Func002Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001Func004C returns boolean
    if not (udg_ItemInt > 0) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func001C returns boolean
    if not (GetItemLevel(GetOrderTargetItem()) == 3) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func003Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func004Func002Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001Func004C returns boolean
    if not (udg_ItemInt > 0) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func001C returns boolean
    if not (GetItemLevel(GetOrderTargetItem()) == 2) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func003Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func004Func002Func001C returns boolean
    if not (GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004Func004C returns boolean
    if not (udg_ItemInt > 0) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Func004C returns boolean
    if not (GetItemLevel(GetOrderTargetItem()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Item_Type_System_Actions
    if Trig_Item_Type_System_Func004C() then
        udg_ItemInt = 0
        udg_Slot_Integer = 1
        loop
            exitwhen udg_Slot_Integer > 6
            if Trig_Item_Type_System_Func004Func003Func001C() then
                udg_ItemInt = udg_ItemInt + 1
            endif
            udg_Slot_Integer = udg_Slot_Integer + 1
        endloop
        if Trig_Item_Type_System_Func004Func004C() then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 6
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Item_Type_System_Func004Func004Func002Func001C() then
                    UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                    UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
    else
        if Trig_Item_Type_System_Func004Func001C() then
            udg_ItemInt = 0
            udg_Slot_Integer = 1
            loop
                exitwhen udg_Slot_Integer > 6
                if Trig_Item_Type_System_Func004Func001Func003Func001C() then
                    udg_ItemInt = udg_ItemInt + 1
                endif
                udg_Slot_Integer = udg_Slot_Integer + 1
            endloop
            if Trig_Item_Type_System_Func004Func001Func004C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 6
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Item_Type_System_Func004Func001Func004Func002Func001C() then
                        UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                        UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
        else
            if Trig_Item_Type_System_Func004Func001Func001C() then
                udg_ItemInt = 0
                udg_Slot_Integer = 1
                loop
                    exitwhen udg_Slot_Integer > 6
                    if Trig_Item_Type_System_Func004Func001Func001Func003Func001C() then
                        udg_ItemInt = udg_ItemInt + 1
                    endif
                    udg_Slot_Integer = udg_Slot_Integer + 1
                endloop
                if Trig_Item_Type_System_Func004Func001Func001Func004C() then
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 6
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        if Trig_Item_Type_System_Func004Func001Func001Func004Func002Func001C() then
                            UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                            UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                        endif
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                endif
            else
                if Trig_Item_Type_System_Func004Func001Func001Func001C() then
                    udg_ItemInt = 0
                    udg_Slot_Integer = 1
                    loop
                        exitwhen udg_Slot_Integer > 6
                        if Trig_Item_Type_System_Func004Func001Func001Func001Func002Func001C() then
                            udg_ItemInt = udg_ItemInt + 1
                        endif
                        udg_Slot_Integer = udg_Slot_Integer + 1
                    endloop
                    if Trig_Item_Type_System_Func004Func001Func001Func001Func003C() then
                        bj_forLoopAIndex = 1
                        bj_forLoopAIndexEnd = 6
                        loop
                            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                            if Trig_Item_Type_System_Func004Func001Func001Func001Func003Func002Func001C() then
                                UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                                UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                            endif
                            bj_forLoopAIndex = bj_forLoopAIndex + 1
                        endloop
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Item_Type_System
    gg_trg_Item_Type_System = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Item_Type_System, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Item_Type_System, Condition(function Trig_Item_Type_System_Conditions))
    TriggerAddAction(gg_trg_Item_Type_System, function Trig_Item_Type_System_Actions)
endfunction
function Trig_Onkie_Sells_Func001Func001Func001C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303057) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Func001Func001C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303056) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Func001C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303156) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Func002Func003Func003C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303053) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Func002Func003C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303052) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Func002C returns boolean
    if not (GetItemTypeId(GetSoldItem()) == 0x49303051) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_Sells_Actions
    if Trig_Onkie_Sells_Func001C() then
        udg_IG_ItemQuality = 1
        udg_IG_Point = GetUnitLoc(udg_Arct)
        ConditionalTriggerExecute(gg_trg_IG_Generate)
    else
        if Trig_Onkie_Sells_Func001Func001C() then
            udg_IG_ItemQuality = 2
            udg_IG_Point = GetUnitLoc(udg_Arct)
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if Trig_Onkie_Sells_Func001Func001Func001C() then
                udg_IG_ItemQuality = 3
                udg_IG_Point = GetUnitLoc(udg_Arct)
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
    endif
    if Trig_Onkie_Sells_Func002C() then
        udg_IG_Point = GetUnitLoc(udg_Arct)
        CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, 3)], udg_IG_Point)
    else
        if Trig_Onkie_Sells_Func002Func003C() then
            udg_IG_Point = GetUnitLoc(udg_Arct)
            CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(4, 5)], udg_IG_Point)
        else
            if Trig_Onkie_Sells_Func002Func003Func003C() then
                udg_IG_Point = GetUnitLoc(udg_Arct)
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(6, 9)], udg_IG_Point)
            endif
        endif
    endif
    RemoveLocation(udg_IG_Point)
endfunction
function InitTrig_Onkie_Sells
    gg_trg_Onkie_Sells = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Onkie_Sells, gg_unit_n009_0061, EVENT_UNIT_SELL_ITEM)
    TriggerAddAction(gg_trg_Onkie_Sells, function Trig_Onkie_Sells_Actions)
endfunction
function Trig_Onkie_List_Func004C returns boolean
    if not (not udg_CC_SecretUnlocked[udg_RandomNumber]) then
        return false
    endif
    return true
endfunction
function Trig_Onkie_List_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromStockBJ(udg_SecretsList[GetForLoopIndexA()], gg_unit_n009_0061)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_RandomNumber = GetRandomInt(1, 20)
    if Trig_Onkie_List_Func004C() then
        AddItemToStockBJ(udg_SecretsList[udg_RandomNumber], gg_unit_n009_0061, 1, 1)
    endif
endfunction
function InitTrig_Onkie_List
    gg_trg_Onkie_List = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Onkie_List, 300.00)
    TriggerAddAction(gg_trg_Onkie_List, function Trig_Onkie_List_Actions)
endfunction
function Trig_Poison_Damage_Func001A
    UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), I2R(udg_CO_Power), ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
endfunction
function Trig_Poison_Damage_Actions
    ForGroupBJ(udg_PoisonGroup, function Trig_Poison_Damage_Func001A)
endfunction
function InitTrig_Poison_Damage
    gg_trg_Poison_Damage = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Poison_Damage, 1.00)
    TriggerAddAction(gg_trg_Poison_Damage, function Trig_Poison_Damage_Actions)
endfunction
function Trig_Poison_Timer_Actions
    DestroyGroup(udg_PoisonGroup)
    DisableTrigger(gg_trg_Poison_Damage)
endfunction
function InitTrig_Poison_Timer
    gg_trg_Poison_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Poison_Timer, udg_PoisonTimer)
    TriggerAddAction(gg_trg_Poison_Timer, function Trig_Poison_Timer_Actions)
endfunction
function Trig_Magic_Timer_Actions
    udg_ChanceCrit = udg_ChanceCrit - 5.00
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    udg_EnchantCritBool = false
endfunction
function InitTrig_Magic_Timer
    gg_trg_Magic_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Magic_Timer, udg_EnchantCritTimer)
    TriggerAddAction(gg_trg_Magic_Timer, function Trig_Magic_Timer_Actions)
endfunction
function Trig_Scroll_Pickup_Func001Func001Func001C returns boolean
    if not (GetItemTypeId(GetManipulatedItem()) == 0x49303143) then
        return false
    endif
    return true
endfunction
function Trig_Scroll_Pickup_Func001Func001C returns boolean
    if not (GetItemTypeId(GetManipulatedItem()) == 0x49303131) then
        return false
    endif
    return true
endfunction
function Trig_Scroll_Pickup_Func001C returns boolean
    if not (GetItemTypeId(GetManipulatedItem()) == 0x49303055) then
        return false
    endif
    return true
endfunction
function Trig_Scroll_Pickup_Actions
    if Trig_Scroll_Pickup_Func001C() then
        UnitAddAbilityBJ(0x41303648, GetTriggerUnit())
        IssueTargetOrderBJ(GetTriggerUnit(), "lightningshield", GetTriggerUnit())
        RemoveItem(GetManipulatedItem())
    else
        if Trig_Scroll_Pickup_Func001Func001C() then
            UnitAddAbilityBJ(0x41303645, GetTriggerUnit())
            IssueTargetOrderBJ(GetTriggerUnit(), "unholyfrenzy", GetTriggerUnit())
            RemoveItem(GetManipulatedItem())
        else
            if Trig_Scroll_Pickup_Func001Func001Func001C() then
                UnitAddAbilityBJ(0x41303646, GetTriggerUnit())
                IssueTargetOrderBJ(GetTriggerUnit(), "bloodlust", GetTriggerUnit())
                StartTimerBJ(udg_ScrollTimer, false, 40.00)
                EnableTrigger(gg_trg_Scroll_Periodic)
                RemoveItem(GetManipulatedItem())
            endif
        endif
    endif
endfunction
function InitTrig_Scroll_Pickup
    gg_trg_Scroll_Pickup = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Scroll_Pickup, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddAction(gg_trg_Scroll_Pickup, function Trig_Scroll_Pickup_Actions)
endfunction
function Trig_Scroll_Timer_Actions
    DisableTrigger(gg_trg_Scroll_Periodic)
endfunction
function InitTrig_Scroll_Timer
    gg_trg_Scroll_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Scroll_Timer, udg_ScrollTimer)
    TriggerAddAction(gg_trg_Scroll_Timer, function Trig_Scroll_Timer_Actions)
endfunction
function Trig_Scroll_Periodic_Func017Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Scroll_Periodic_Func017A
    if Trig_Scroll_Periodic_Func017Func001C() then
        udg_AbilityPower = I2R(udg_CO_Power) * 1.00 + I2R(udg_CO_Combo)
        udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
        udg_AbilityPower = udg_AbilityPower * 3.00
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        udg_CO_Point = GetUnitLoc(GetEnumUnit())
        AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Blue Lightning.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_CO_Point)
    endif
endfunction
function Trig_Scroll_Periodic_Actions
    udg_CO_Point = GetUnitLoc(udg_Arct)
    udg_CO_UnitGroup = GetUnitsInRangeOfLocAll(400.00, udg_CO_Point)
    RemoveLocation(udg_CO_Point)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(0))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(1))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    udg_CO_UnitGroup2 = GetUnitsOfPlayerAll(Player(9))
    GroupRemoveGroup(udg_CO_UnitGroup2, udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup2)
    ForGroupBJ(GetRandomSubGroup(1, udg_CO_UnitGroup), function Trig_Scroll_Periodic_Func017A)
    GroupClear(udg_CO_UnitGroup)
    DestroyGroup(udg_CO_UnitGroup)
endfunction
function InitTrig_Scroll_Periodic
    gg_trg_Scroll_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Scroll_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Scroll_Periodic, 3.00)
    TriggerAddAction(gg_trg_Scroll_Periodic, function Trig_Scroll_Periodic_Actions)
endfunction
function Trig_Scroll_Use_Func001C returns boolean
    if GetSpellAbilityId() == 0x41303648 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303645 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303646 then
        return true
    endif
    return false
endfunction
function Trig_Scroll_Use_Conditions returns boolean
    if not Trig_Scroll_Use_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Scroll_Use_Actions
    UnitRemoveAbilityBJ(GetSpellAbilityId(), GetTriggerUnit())
endfunction
function InitTrig_Scroll_Use
    gg_trg_Scroll_Use = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Scroll_Use, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Scroll_Use, Condition(function Trig_Scroll_Use_Conditions))
    TriggerAddAction(gg_trg_Scroll_Use, function Trig_Scroll_Use_Actions)
endfunction
function Trig_Armor_Use_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x4130334D) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func001Func002Func008002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING), GetBooleanAnd(not IsUnitDeadBJ(GetFilterUnit()), GetBooleanAnd(not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_Arct)), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL), not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE))))))
endfunction
function Trig_Armor_Use_Func002Func003Func001Func001Func002Func009Func002C returns boolean
    if not (udg_KB_Skip == 0) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func001Func002Func009A
    UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_SB_Damage[1], ATTACK_TYPE_NORMAL, DAMAGE_TYPE_FORCE)
    if Trig_Armor_Use_Func002Func003Func001Func001Func002Func009Func002C() then
        EnableTrigger(gg_trg_Knockback_System)
    endif
    udg_KB_Skip = udg_KB_Skip + 1
    udg_KB_Times = udg_KB_Times + 1
    udg_KB_Off[udg_KB_Times] = true
    udg_KB_Target[udg_KB_Times] = GetEnumUnit()
    PauseUnitBJ(true, udg_KB_Target[udg_KB_Times])
    DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(udg_KB_Target[udg_KB_Times])])
    udg_KB_Point[1] = GetUnitLoc(udg_KB_Target[udg_KB_Times])
    udg_KB_Angle[udg_KB_Times] = AngleBetweenPoints(udg_KB_Point[0], udg_KB_Point[1])
    udg_KB_Distance[udg_KB_Times] = 200.00
    udg_KB_Speed[udg_KB_Times] = udg_KB_Distance[udg_KB_Times] / 25.00
    udg_KB_Spam[udg_KB_Times] = 10
    RemoveLocation(udg_KB_Point[1])
endfunction
function Trig_Armor_Use_Func002Func003Func001Func001Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[1] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func003Func004Func001C returns boolean
    if not (udg_RandomNumber == 2) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func003Func004C returns boolean
    if not (udg_RandomNumber == 1) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func001C returns boolean
    if not (udg_IG_ItemEnchant[1] == 4) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002Func003C returns boolean
    if not (udg_IG_ItemEnchant[1] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Func002C returns boolean
    if not (udg_IG_ItemEnchant[1] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Armor_Use_Actions
    if Trig_Armor_Use_Func002C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00 / 100.00
        if Trig_Armor_Use_Func002Func002C() then
            SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 10.00 / 100.00
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + udg_AbilityPower)
            AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Mana Burn Red.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
        endif
    else
        if Trig_Armor_Use_Func002Func003C() then
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
            if Trig_Armor_Use_Func002Func003Func003C() then
                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00 / 100.00
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Mana Burn.mdx")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
            endif
        else
            if Trig_Armor_Use_Func002Func003Func001C() then
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 50.00 / 100.00
                if Trig_Armor_Use_Func002Func003Func001Func003C() then
                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                    udg_Point = GetUnitLoc(udg_Arct)
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if Trig_Armor_Use_Func002Func003Func001Func003Func004C() then
                        CreateItemLoc(0x49303131, udg_Point)
                    else
                        if Trig_Armor_Use_Func002Func003Func001Func003Func004Func001C() then
                            CreateItemLoc(0x49303055, udg_Point)
                        else
                            CreateItemLoc(0x49303143, udg_Point)
                        endif
                    endif
                    PlaySoundAtPointBJ(gg_snd_FrogWhat1, 100.00, udg_Point, 150.00)
                    RemoveLocation(udg_Point)
                    AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Holy_Heal_Small.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                endif
            else
                if Trig_Armor_Use_Func002Func003Func001Func001C() then
                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                    if Trig_Armor_Use_Func002Func003Func001Func001Func002C() then
                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                        udg_SB_Damage[1] = 30.00 + (I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)) + I2R(GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true)))
                        udg_KB_Point[3] = GetUnitLoc(udg_Arct)
                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\ArcaneExplosion.mdx")
                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                        udg_KB_Point[0] = udg_KB_Point[3]
                        udg_SB_Group[1] = GetUnitsInRangeOfLocMatching(300.00, udg_KB_Point[3], Condition(function Trig_Armor_Use_Func002Func003Func001Func001Func002Func008002003))
                        ForGroupBJ(udg_SB_Group[1], function Trig_Armor_Use_Func002Func003Func001Func001Func002Func009A)
                        DestroyGroup(udg_SB_Group[1])
                        RemoveLocation(udg_KB_Point[0])
                        RemoveLocation(udg_KB_Point[3])
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Armor_Use
    gg_trg_Armor_Use = CreateTrigger()
    DisableTrigger(gg_trg_Armor_Use)
    TriggerRegisterUnitEvent(gg_trg_Armor_Use, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Armor_Use, Condition(function Trig_Armor_Use_Conditions))
    TriggerAddAction(gg_trg_Armor_Use, function Trig_Armor_Use_Actions)
endfunction
function Trig_Talisman_Use_Func001C returns boolean
    if GetSpellAbilityId() == 0x41303532 then
        return true
    endif
    if GetSpellAbilityId() == 0x41303347 then
        return true
    endif
    return false
endfunction
function Trig_Talisman_Use_Conditions returns boolean
    if not Trig_Talisman_Use_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func001Func002C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 9) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007A
    if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007Func001C() then
        IssueTargetOrderBJ(GetEnumUnit(), "attack", GetLastCreatedUnit())
    endif
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 8) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 7) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func003Func002C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303345, GetSpellTargetUnit()) == 1) then
        return false
    endif
    if not (GetUnitStateSwap(UNIT_STATE_LIFE, GetSpellTargetUnit()) < I2R(udg_RandomNumber)) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 6) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func003Func001C returns boolean
    if not (GetUnitAbilityLevelSwapped(0x41303345, GetSpellTargetUnit()) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 5) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 4) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func003Func013Func001C returns boolean
    if not (GetOwningPlayer(GetEnumUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001Func003Func013A
    if Trig_Talisman_Use_Func002Func001Func003Func013Func001C() then
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
    endif
endfunction
function Trig_Talisman_Use_Func002Func001Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func001C returns boolean
    if not (udg_IG_ItemEnchant[2] == 3) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func003Func002C returns boolean
    if not (udg_SB_Skip == 0) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002Func003C returns boolean
    if not (GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Func002C returns boolean
    if not (udg_IG_ItemEnchant[2] == 2) then
        return false
    endif
    return true
endfunction
function Trig_Talisman_Use_Actions
    if Trig_Talisman_Use_Func002C() then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 10.00 / 100.00
        if Trig_Talisman_Use_Func002Func003C() then
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
            if Trig_Talisman_Use_Func002Func003Func002C() then
                EnableTrigger(gg_trg_Lightspeed_Loop)
            endif
            udg_SB_Skip = udg_SB_Skip + 1
            udg_SB_Times = udg_SB_Times + 1
            udg_SB_On[udg_SB_Times] = true
            udg_SB_Hero[udg_SB_Times] = GetTriggerUnit()
            udg_SB_Level[udg_SB_Times] = 1
            udg_SB_Point[0] = GetUnitLoc(GetTriggerUnit())
            udg_SB_Point[1] = GetSpellTargetLoc()
            udg_SB_Distance[udg_SB_Times] = DistanceBetweenPoints(udg_SB_Point[0], udg_SB_Point[1])
            udg_SB_Angle[udg_SB_Times] = AngleBetweenPoints(udg_SB_Point[0], udg_SB_Point[1])
            udg_SB_Speed[udg_SB_Times] = 15.00
            udg_SB_Damage[udg_SB_Times] = 30.00 + I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true))
            udg_SB_Spam[udg_SB_Times] = 0
            PauseUnitBJ(true, GetTriggerUnit())
            SetUnitAnimation(GetTriggerUnit(), "Attack Slam")
            RemoveLocation(udg_SB_Point[0])
            RemoveLocation(udg_SB_Point[1])
        endif
    else
        if Trig_Talisman_Use_Func002Func001C() then
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
            if Trig_Talisman_Use_Func002Func001Func003C() then
                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                udg_Point = GetUnitLoc(udg_Arct)
                udg_PointTalisman = GetSpellTargetLoc()
                CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbilityBJ(0x4130364E, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_PointTalisman)
                PolledWait(0.60)
                udg_AbilityPower = 2.00 * (I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
                udg_AbilityPower = udg_AbilityPower + 30.00
                udg_UnitGroup = GetUnitsInRangeOfLocAll(300.00, udg_PointTalisman)
                ForGroupBJ(udg_UnitGroup, function Trig_Talisman_Use_Func002Func001Func003Func013A)
                RemoveLocation(udg_PointTalisman)
                GroupClear(udg_UnitGroup)
                DestroyGroup(udg_UnitGroup)
            endif
        else
            if Trig_Talisman_Use_Func002Func001Func001C() then
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                if Trig_Talisman_Use_Func002Func001Func001Func003C() then
                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                    udg_Point = GetUnitLoc(GetSpellTargetUnit())
                    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                    RemoveLocation(udg_Point)
                    UnitAddAbilityBJ(0x53303030, GetLastCreatedUnit())
                    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                    IssueTargetOrderBJ(GetLastCreatedUnit(), "cripple", GetSpellTargetUnit())
                endif
            else
                if Trig_Talisman_Use_Func002Func001Func001Func001C() then
                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                    if Trig_Talisman_Use_Func002Func001Func001Func001Func003C() then
                        if Trig_Talisman_Use_Func002Func001Func001Func001Func003Func001C() then
                            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                            SetUnitOwner(GetSpellTargetUnit(), Player(1), true)
                            GroupAddUnitSimple(GetSpellTargetUnit(), udg_FollowersGroup)
                            UnitApplyTimedLifeBJ(I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)), 0x42544C46, GetSpellTargetUnit())
                            EnableTrigger(gg_trg_Follower_Movement)
                            AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\DarknessLeechTarget_Portrait.mdx")
                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                        endif
                    endif
                else
                    if Trig_Talisman_Use_Func002Func001Func001Func001Func001C() then
                        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                        if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func003C() then
                            udg_RandomNumber = R2I(GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetSpellTargetUnit())) * 50 / 100
                            if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func003Func002C() then
                                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\BloodEX-Special-2.mdx")
                                DestroyEffectBJ(GetLastCreatedEffectBJ())
                                KillUnit(GetSpellTargetUnit())
                                udg_RandomNumber = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) / 5
                                udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
                                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                                EnableTrigger(gg_trg_Orbs_Spawn)
                            endif
                        endif
                    else
                        if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001C() then
                            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                            if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func003C() then
                                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                udg_Point = GetUnitLoc(GetSpellTargetUnit())
                                udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(300.00, 450.00), GetRandomDirectionDeg())
                                CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
                                RemoveLocation(udg_Point)
                                UnitAddAbilityBJ(0x4130364F, GetLastCreatedUnit())
                                UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
                                IssueTargetOrderBJ(GetLastCreatedUnit(), "hex", GetSpellTargetUnit())
                                IssuePointOrderLocBJ(GetSpellTargetUnit(), "move", udg_Point2)
                                RemoveLocation(udg_Point2)
                            endif
                        else
                            if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001C() then
                                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                                if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003C() then
                                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                    udg_Point = GetSpellTargetLoc()
                                    CreateNUnitsAtLoc(1, 0x68303035, Player(0), udg_Point, bj_UNIT_FACING)
                                    UnitApplyTimedLifeBJ(5.00, 0x42544C46, GetLastCreatedUnit())
                                    udg_CO_UnitGroup = GetUnitsInRangeOfLocAll(450.00, udg_Point)
                                    RemoveLocation(udg_Point)
                                    ForGroupBJ(udg_CO_UnitGroup, function Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func003Func007A)
                                    GroupClear(udg_CO_UnitGroup)
                                    DestroyGroup(udg_CO_UnitGroup)
                                endif
                            else
                                if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func001C() then
                                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                                    if Trig_Talisman_Use_Func002Func001Func001Func001Func001Func001Func001Func001Func002C() then
                                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                                        udg_AbilityPower = I2R(GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true)) * 3.00
                                        UnitDamageTargetBJ(udg_Arct, GetSpellTargetUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
                                        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
                                        AddSpecialEffectTargetUnitBJ("origin", GetSpellTargetUnit(), "war3mapImported\\DarknessLeechTarget.mdx")
                                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                                        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\DarknessLeechTarget_Portrait.mdx")
                                        DestroyEffectBJ(GetLastCreatedEffectBJ())
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction
function InitTrig_Talisman_Use
    gg_trg_Talisman_Use = CreateTrigger()
    DisableTrigger(gg_trg_Talisman_Use)
    TriggerRegisterAnyUnitEventBJ(gg_trg_Talisman_Use, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Talisman_Use, Condition(function Trig_Talisman_Use_Conditions))
    TriggerAddAction(gg_trg_Talisman_Use, function Trig_Talisman_Use_Actions)
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func004C returns boolean
    if not (udg_SB_Spam[udg_SB] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func006002003 returns boolean
    return GetBooleanAnd(GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING), not IsUnitDeadBJ(GetFilterUnit())), GetFilterUnit() != udg_SB_Hero[udg_SB])
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func005002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING), GetBooleanAnd(not IsUnitDeadBJ(GetFilterUnit()), GetBooleanAnd(not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_SB_Hero[udg_SB])), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL), not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE))))))
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006Func002C returns boolean
    if not (udg_KB_Skip == 0) then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006A
    UnitDamageTargetBJ(udg_SB_Hero[udg_SB], GetEnumUnit(), udg_SB_Damage[udg_SB], ATTACK_TYPE_NORMAL, DAMAGE_TYPE_FORCE)
    if Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006Func002C() then
        EnableTrigger(gg_trg_Knockback_System)
    endif
    udg_KB_Skip = udg_KB_Skip + 1
    udg_KB_Times = udg_KB_Times + 1
    udg_KB_Off[udg_KB_Times] = true
    udg_KB_Target[udg_KB_Times] = GetEnumUnit()
    DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(udg_KB_Target[udg_KB_Times])])
    PauseUnitBJ(true, udg_KB_Target[udg_KB_Times])
    udg_KB_Point[1] = GetUnitLoc(udg_KB_Target[udg_KB_Times])
    udg_KB_Angle[udg_KB_Times] = AngleBetweenPoints(udg_KB_Point[0], udg_KB_Point[1])
    udg_KB_Distance[udg_KB_Times] = 200.00
    udg_KB_Speed[udg_KB_Times] = udg_KB_Distance[udg_KB_Times] / 50.00
    udg_KB_Spam[udg_KB_Times] = 10
    RemoveLocation(udg_KB_Point[1])
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007C returns boolean
    if not (CountUnitsInGroup(udg_SB_Group[udg_SB]) > 0) then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func011C returns boolean
    if IsUnitType(udg_SB_Hero[udg_SB], UNIT_TYPE_STUNNED) then
        return true
    endif
    if IsUnitDeadBJ(udg_SB_Hero[udg_SB]) then
        return true
    endif
    return false
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func001C returns boolean
    if not Trig_Lightspeed_Loop_Func001Func001Func001Func001Func011C() then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001Func007C returns boolean
    if not (udg_SB_Skip <= 0) then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001Func001C returns boolean
    if not (udg_SB_Distance[udg_SB] <= 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Func001Func001C returns boolean
    if not udg_SB_On[udg_SB] then
        return false
    endif
    return true
endfunction
function Trig_Lightspeed_Loop_Actions
    udg_SB = 1
    loop
        exitwhen udg_SB > udg_SB_Times
        if Trig_Lightspeed_Loop_Func001Func001C() then
            if Trig_Lightspeed_Loop_Func001Func001Func001C() then
                ResetUnitAnimation(udg_SB_Hero[udg_SB])
                PauseUnitBJ(false, udg_SB_Hero[udg_SB])
                DestroyEffectBJ(udg_SB_Effect)
                udg_SB_On[udg_SB] = false
                udg_SB_Skip = udg_SB_Skip - 1
                if Trig_Lightspeed_Loop_Func001Func001Func001Func007C() then
                    udg_SB_Times = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            else
                if Trig_Lightspeed_Loop_Func001Func001Func001Func001C() then
                    udg_SB_Distance[udg_SB] = 0.00
                else
                    udg_SB_Point[2] = GetUnitLoc(udg_SB_Hero[udg_SB])
                    udg_SB_Point[3] = PolarProjectionBJ(udg_SB_Point[2], udg_SB_Speed[udg_SB], udg_SB_Angle[udg_SB])
                    SetUnitPositionLocFacingBJ(udg_SB_Hero[udg_SB], udg_SB_Point[3], udg_SB_Angle[udg_SB])
                    if Trig_Lightspeed_Loop_Func001Func001Func001Func001Func004C() then
                        udg_SB_Spam[udg_SB] = 50
                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Holy_Penance.mdx")
                        udg_SB_Effect = GetLastCreatedEffectBJ()
                    else
                        udg_SB_Spam[udg_SB] = udg_SB_Spam[udg_SB] - 1
                    endif
                    udg_SB_Distance[udg_SB] = udg_SB_Distance[udg_SB] - udg_SB_Speed[udg_SB]
                    udg_SB_Group[udg_SB] = GetUnitsInRangeOfLocMatching(100.00, udg_SB_Point[3], Condition(function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func006002003))
                    if Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007C() then
                        DestroyGroup(udg_SB_Group[udg_SB])
                        udg_SB_Distance[udg_SB] = 0.00
                        udg_KB_Point[0] = udg_SB_Point[3]
                        udg_SB_Group[udg_SB] = GetUnitsInRangeOfLocMatching(150.00, udg_SB_Point[3], Condition(function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func005002003))
                        ForGroupBJ(udg_SB_Group[udg_SB], function Trig_Lightspeed_Loop_Func001Func001Func001Func001Func007Func006A)
                        RemoveLocation(udg_KB_Point[0])
                    else
                        DestroyGroup(udg_SB_Group[udg_SB])
                    endif
                    RemoveLocation(udg_SB_Point[2])
                    RemoveLocation(udg_SB_Point[3])
                endif
            endif
        endif
        udg_SB = udg_SB + 1
    endloop
endfunction
function InitTrig_Lightspeed_Loop
    gg_trg_Lightspeed_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Lightspeed_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Lightspeed_Loop, 0.02)
    TriggerAddAction(gg_trg_Lightspeed_Loop, function Trig_Lightspeed_Loop_Actions)
endfunction
function Trig_Knockback_System_Func001Func001Func001Func005Func001Func001C returns boolean
    if GetDestructableMaxLife(GetEnumDestructable()) == 10 then
        return true
    endif
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230304A then
        return true
    endif
    return false
endfunction
function Trig_Knockback_System_Func001Func001Func001Func005Func001C returns boolean
    if not Trig_Knockback_System_Func001Func001Func001Func005Func001Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001Func001Func005A
    if Trig_Knockback_System_Func001Func001Func001Func005Func001C() then
        udg_KB_Bool = false
    endif
endfunction
function Trig_Knockback_System_Func001Func001Func001Func006C returns boolean
    if not udg_KB_Bool then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001Func001Func009C returns boolean
    if not (udg_KB_Spam[udg_KB] >= 5) then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001Func001Func014C returns boolean
    if not (udg_KB < udg_KB_Times) then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001Func001Func018C returns boolean
    if not (udg_KB_Times == 0) then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001Func001C returns boolean
    if not (udg_KB_Distance[udg_KB] <= 0.00) then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Func001Func001C returns boolean
    if not udg_KB_Off[udg_KB] then
        return false
    endif
    return true
endfunction
function Trig_Knockback_System_Actions
    udg_KB = 1
    loop
        exitwhen udg_KB > udg_KB_Times
        if Trig_Knockback_System_Func001Func001C() then
            if Trig_Knockback_System_Func001Func001Func001C() then
                PauseUnitBJ(false, udg_KB_Target[udg_KB])
                udg_KB_Off[udg_KB] = false
                if Trig_Knockback_System_Func001Func001Func001Func014C() then
                    udg_KB_Off[udg_KB] = udg_KB_Off[udg_KB_Times]
                    udg_KB_Target[udg_KB] = udg_KB_Target[udg_KB_Times]
                    udg_KB_Distance[udg_KB] = udg_KB_Distance[udg_KB_Times]
                    udg_KB_Speed[udg_KB] = udg_KB_Speed[udg_KB_Times]
                    udg_KB_Spam[udg_KB] = udg_KB_Spam[udg_KB_Times]
                    udg_KB_Angle[udg_KB] = udg_KB_Angle[udg_KB_Times]
                endif
                udg_KB_Times = udg_KB_Times - 1
                udg_KB = udg_KB - 1
                udg_KB_Skip = udg_KB_Skip - 1
                if Trig_Knockback_System_Func001Func001Func001Func018C() then
                    DisableTrigger(GetTriggeringTrigger())
                endif
            else
                udg_KB_Point[2] = GetUnitLoc(udg_KB_Target[udg_KB])
                udg_KB_Point[3] = PolarProjectionBJ(udg_KB_Point[2], udg_KB_Speed[udg_KB], udg_KB_Angle[udg_KB])
                udg_KB_Bool = true
                EnumDestructablesInCircleBJ(250.00, udg_KB_Point[3], function Trig_Knockback_System_Func001Func001Func001Func005A)
                if Trig_Knockback_System_Func001Func001Func001Func006C() then
                    SetUnitX(udg_KB_Target[udg_KB], GetLocationX(udg_KB_Point[3]))
                    SetUnitY(udg_KB_Target[udg_KB], GetLocationY(udg_KB_Point[3]))
                else
                    udg_KB_Distance[udg_KB] = 0.00
                endif
                udg_KB_Distance[udg_KB] = udg_KB_Distance[udg_KB] - udg_KB_Speed[udg_KB]
                udg_KB_Spam[udg_KB] = udg_KB_Spam[udg_KB] + 1
                if Trig_Knockback_System_Func001Func001Func001Func009C() then
                    udg_KB_Spam[udg_KB] = 0
                    AddSpecialEffectLocBJ(udg_KB_Point[3], "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                endif
                RemoveLocation(udg_KB_Point[2])
                RemoveLocation(udg_KB_Point[3])
            endif
        endif
        udg_KB = udg_KB + 1
    endloop
endfunction
function InitTrig_Knockback_System
    gg_trg_Knockback_System = CreateTrigger()
    DisableTrigger(gg_trg_Knockback_System)
    TriggerRegisterTimerEventPeriodic(gg_trg_Knockback_System, 0.02)
    TriggerAddAction(gg_trg_Knockback_System, function Trig_Knockback_System_Actions)
endfunction
function Trig_Tutorial01_Actions
    CinematicModeExBJ(false, GetPlayersAll(), 999.00)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6543", gg_snd_1F, "TRIGSTR_6544", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6545", gg_snd_2F, "TRIGSTR_6546", bj_TIMETYPE_ADD, 0.00, true)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    CinematicModeExBJ(false, GetPlayersAll(), 3.00)
    TriggerSleepAction(4.00)
    CameraSetSmoothingFactorBJ(10.00)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6547", gg_snd_3F, "TRIGSTR_6548", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6549", gg_snd_4F, "TRIGSTR_6550", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_H000_0004, "TRIGSTR_6551", gg_snd_4BF, "TRIGSTR_6552", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6553", gg_snd_5F, "TRIGSTR_6554", bj_TIMETYPE_ADD, 0.00, true)
    TriggerSleepAction(2.00)
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    udg_Point = GetRandomLocInRect(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, udg_D_CreepType[5], Player(11), udg_Point, bj_UNIT_FACING)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    udg_TutorialCreep = GetLastCreatedUnit()
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    CameraSetSmoothingFactorBJ(0.00)
    RemoveLocation(udg_Point)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Tutorial01
    gg_trg_Tutorial01 = CreateTrigger()
    DisableTrigger(gg_trg_Tutorial01)
    TriggerRegisterTimerEventSingle(gg_trg_Tutorial01, 3.00)
    TriggerAddAction(gg_trg_Tutorial01, function Trig_Tutorial01_Actions)
endfunction
function Trig_Tutorial02_Actions
    DisableTrigger(gg_trg_Enter_Regions)
    udg_Tutorial[3] = false
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6555", gg_snd_10F, "TRIGSTR_6556", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_H000_0004, "TRIGSTR_6557", gg_snd_11F, "TRIGSTR_6558", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_6559", gg_snd_12F, "TRIGSTR_6560", bj_TIMETYPE_ADD, 0.00, true)
    EnableTrigger(gg_trg_Enter_Dialog)
    EnableTrigger(gg_trg_Damage_Effects)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Tutorial02
    gg_trg_Tutorial02 = CreateTrigger()
    TriggerAddAction(gg_trg_Tutorial02, function Trig_Tutorial02_Actions)
endfunction
function Trig_Tutorial_Initialisation_Actions
    udg_Tutorial[4] = true
    udg_Tutorial[5] = true
    udg_TutorialHint[1] = true
    udg_TutorialHintsOn = true
    EnableTrigger(gg_trg_Escape_Dialog)
    EnableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Item_Pickup)
    DisableTrigger(gg_trg_Damage_Effects)
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Enter)
    SuspendHeroXPBJ(false, udg_Arct)
    SetUnitPositionLoc(udg_Arct, GetRectCenter(gg_rct_Artefactorium_Enter))
    RemoveLocation(udg_Point)
    udg_Camera = gg_cam_Camera_Artefactorium
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    udg_Training = true
    udg_Artefactorium = true
    udg_Tutorial[1] = true
    udg_Tutorial[2] = true
    udg_Tutorial[3] = false
    udg_Tutorial[4] = true
    udg_Tutorial[5] = true
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Tutorial_Initialisation
    gg_trg_Tutorial_Initialisation = CreateTrigger()
    TriggerAddAction(gg_trg_Tutorial_Initialisation, function Trig_Tutorial_Initialisation_Actions)
endfunction
function Trig_Artefactorium_Damage_Func001C returns boolean
    if udg_DamageEventTarget == gg_unit_H000_0004 then
        return true
    endif
    if udg_DamageEventTarget == gg_unit_h007_0065 then
        return true
    endif
    return false
endfunction
function Trig_Artefactorium_Damage_Conditions returns boolean
    if not Trig_Artefactorium_Damage_Func001C() then
        return false
    endif
    return true
endfunction
function Trig_Artefactorium_Damage_Actions
    udg_DamageEventAmount = 0.00
endfunction
function InitTrig_Artefactorium_Damage
    gg_trg_Artefactorium_Damage = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Artefactorium_Damage, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Artefactorium_Damage, Condition(function Trig_Artefactorium_Damage_Conditions))
    TriggerAddAction(gg_trg_Artefactorium_Damage, function Trig_Artefactorium_Damage_Actions)
endfunction
function Trig_Artefactorium_Creep_Kill_Conditions returns boolean
    if not (GetOwningPlayer(GetTriggerUnit()) == Player(11)) then
        return false
    endif
    return true
endfunction
function Trig_Artefactorium_Creep_Kill_Func008C returns boolean
    if not (GetTriggerUnit() == udg_TutorialCreep) then
        return false
    endif
    return true
endfunction
function Trig_Artefactorium_Creep_Kill_Actions
    GroupAddUnitSimple(GetTriggerUnit(), udg_FadeSystemGroup)
    SaveRealBJ(0.00, udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    SaveRealBJ(100.00, udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)
    SaveRealBJ(2.50, udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash)
    SaveBooleanBJ(false, udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
    EnableTrigger(gg_trg_Fade_Loop)
    RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetDyingUnit())])
    if Trig_Artefactorium_Creep_Kill_Func008C() then
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4776", gg_snd_6F, "TRIGSTR_4777", bj_TIMETYPE_ADD, 0.00, true)
        EnableTrigger(gg_trg_Artefactorium_Spawn)
        EnableTrigger(gg_trg_Enter_Regions)
        udg_Target = gg_unit_h006_0081
        RemoveDestructable(gg_dest_B003_2936)
        ShowDestructableBJ(true, gg_dest_B00B_1355)
        udg_Point = GetUnitLoc(gg_unit_h006_0081)
        CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
        RemoveLocation(udg_Point)
        udg_MagneticField[2] = GetLastCreatedDestructable()
        udg_AS_Logic[2] = true
        udg_AS_Value[GetUnitUserData(udg_Target)] = 2
        udg_AS_SeriesNumber = 2
        udg_AS_Effect[udg_AS_SeriesNumber] = 1
        udg_AS_AbilityStudied[1] = 1
        CreateTextTagUnitBJ("TRIGSTR_4780", gg_unit_h006_0081, 0, 15.00, 100, 100, 100, 0)
        udg_AS_TextNumber[2] = GetLastCreatedTextTag()
        UnitRemoveAbilityBJ(0x41303241, gg_unit_h006_0081)
        UnitAddAbilityBJ(0x41303649, gg_unit_h006_0081)
        udg_AS_Points = 300
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4778", gg_snd_7F, "TRIGSTR_4779", bj_TIMETYPE_ADD, 0.00, true)
    endif
endfunction
function InitTrig_Artefactorium_Creep_Kill
    gg_trg_Artefactorium_Creep_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Artefactorium_Creep_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Artefactorium_Creep_Kill, Condition(function Trig_Artefactorium_Creep_Kill_Conditions))
    TriggerAddAction(gg_trg_Artefactorium_Creep_Kill, function Trig_Artefactorium_Creep_Kill_Actions)
endfunction
function Trig_Artefactorium_Spawn_Conditions returns boolean
    if not (GetOrderTargetUnit() == gg_unit_h007_0065) then
        return false
    endif
    return true
endfunction
function Trig_Artefactorium_Spawn_Func002C returns boolean
    if not (CountUnitsInGroup(udg_UnitGroup) < 5) then
        return false
    endif
    return true
endfunction
function Trig_Artefactorium_Spawn_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Artefactorium_Pick, Player(11))
    if Trig_Artefactorium_Spawn_Func002C() then
        udg_Point = GetRandomLocInRect(gg_rct_Artefactorium_Spawn)
        CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(11), udg_Point, bj_UNIT_FACING)
        IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    endif
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Artefactorium_Spawn
    gg_trg_Artefactorium_Spawn = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Artefactorium_Spawn, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Artefactorium_Spawn, Condition(function Trig_Artefactorium_Spawn_Conditions))
    TriggerAddAction(gg_trg_Artefactorium_Spawn, function Trig_Artefactorium_Spawn_Actions)
endfunction
function Trig_Tutorial_Cinematic_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    udg_Transparent = 0.00
    SetUnitPositionLocFacingBJ(gg_unit_H000_0004, udg_CinematicPosition, 90.00)
    CameraSetSmoothingFactorBJ(0.00)
    CinematicModeBJ(true, GetPlayersAll())
    TriggerSleepAction(3.00)
    SetCameraBoundsToRect(GetPlayableMapRect())
    CameraSetupApplyForceDuration(gg_cam_Camera02, true, 0.00)
    PlaySoundBJ(gg_snd_EdemiumHit)
    TriggerSleepAction(0.25)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 0.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 0)
    TriggerSleepAction(6.00)
    CameraSetupApplyForceDuration(gg_cam_Camera03, true, 0.00)
    TriggerSleepAction(4.00)
    SetUnitTimeScalePercent(udg_Arct, 25.00)
    udg_Point = GetRectCenter(gg_rct_Edemium)
    IssuePointOrderLocBJ(udg_Arct, "move", udg_Point)
    RemoveLocation(udg_Point)
    TriggerSleepAction(1.60)
    CameraSetupApplyForceDuration(gg_cam_Camera01, true, 0.00)
    TriggerSleepAction(3.00)
    CameraSetupApplyForceDuration(gg_cam_Camera02, true, 0.00)
    PlaySoundBJ(gg_snd_EdemiumRiser)
    SetUnitTimeScalePercent(udg_Arct, 10.00)
    SetUnitAnimation(udg_Arct, "spell")
    CameraSetupApplyForceDuration(gg_cam_Camera04, true, 20.00)
    TriggerSleepAction(4.00)
    EnableTrigger(gg_trg_Cinematic_Transparent)
    TriggerSleepAction(3.50)
    CameraSetupApplyForceDuration(gg_cam_Camera05, true, 0.00)
    TriggerSleepAction(4.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0)
    DestroyTrigger(gg_trg_Cinematic_Transparent)
    TriggerSleepAction(3.00)
    ConditionalTriggerExecute(gg_trg_Music_Edemium)
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOn()
    FogMaskEnableOn()
    SetUnitVertexColorBJ(udg_Arct, 100, 100, 100, 0.00)
    SetUnitTimeScalePercent(udg_Arct, 100.00)
    TriggerExecute(gg_trg_Map_Enter)
    EnableTrigger(gg_trg_Enter_Dialog)
    EnableTrigger(gg_trg_Enter_Regions)
    CinematicModeBJ(false, bj_FORCE_PLAYER[0])
    udg_TutorialHint[1] = false
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Tutorial_Cinematic
    gg_trg_Tutorial_Cinematic = CreateTrigger()
    TriggerAddAction(gg_trg_Tutorial_Cinematic, function Trig_Tutorial_Cinematic_Actions)
endfunction
function Trig_Cinematic_Transparent_Actions
    udg_Transparent = udg_Transparent + 1.40
    SetUnitVertexColorBJ(udg_Arct, 100, 100, 100, udg_Transparent)
endfunction
function InitTrig_Cinematic_Transparent
    gg_trg_Cinematic_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Cinematic_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Cinematic_Transparent, 0.10)
    TriggerAddAction(gg_trg_Cinematic_Transparent, function Trig_Cinematic_Transparent_Actions)
endfunction
function Trig_Orbs_Spawn_Func002C returns boolean
    if not (udg_LightIterations > 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_Spawn_Actions
    udg_LightIterations = udg_LightIterations - 1
    if Trig_Orbs_Spawn_Func002C() then
        udg_Point = GetUnitLoc(udg_Arct)
        CreateNUnitsAtLoc(1, 0x68303034, Player(0), udg_Point, bj_UNIT_FACING)
        udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(100.00, 120.00), GetRandomReal(0, 360.00))
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "breathoffire", udg_Point2)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    else
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Orbs_Spawn
    gg_trg_Orbs_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Orbs_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Orbs_Spawn, 0.25)
    TriggerAddAction(gg_trg_Orbs_Spawn, function Trig_Orbs_Spawn_Actions)
endfunction
function Trig_Orb_Arc_Conditions returns boolean
    if not (GetSpellAbilityId() == 0x4130334A) then
        return false
    endif
    return true
endfunction
function Trig_Orb_Arc_Actions
    udg_JDA_JumpHigh_Distance = 0.60
    udg_JDA_Collusion = true
    udg_JDA_TargetPoint = GetSpellTargetLoc()
    udg_JDA_Unit = GetTriggerUnit()
    udg_JDA_Speed = 9.00
    udg_JDA_Animation = "walk"
    udg_JDA_AnimationSpeed = 0.60
    ConditionalTriggerExecute(gg_trg_Orbs_System_1)
endfunction
function InitTrig_Orb_Arc
    gg_trg_Orb_Arc = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Orb_Arc, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Orb_Arc, Condition(function Trig_Orb_Arc_Conditions))
    TriggerAddAction(gg_trg_Orb_Arc, function Trig_Orb_Arc_Actions)
endfunction
function Trig_Orbs_System_1_Func001C returns boolean
    if not (udg_JD_Integers[1] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_1_Actions
    if Trig_Orbs_System_1_Func001C() then
        EnableTrigger(gg_trg_Orbs_System_2)
    endif
    udg_JD_Integers[1] = udg_JD_Integers[1] + 1
    udg_JD_Integers[2] = udg_JD_Integers[2] + 1
    udg_JD_TempPoint[1] = GetUnitLoc(udg_JDA_Unit)
    udg_JD_Distances[udg_JD_Integers[2]] = DistanceBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_ReachedDistance[udg_JD_Integers[2]] = 0.00
    udg_JD_SpeedUnits[udg_JD_Integers[2]] = udg_JDA_Speed
    udg_JD_Unit[udg_JD_Integers[2]] = udg_JDA_Unit
    udg_JD_Angle[udg_JD_Integers[2]] = AngleBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_Animations[udg_JD_Integers[2]] = udg_JDA_Animation
    udg_JD_HighSettings[udg_JD_Integers[2]] = udg_JDA_JumpHigh_Distance * udg_JD_Distances[udg_JD_Integers[2]]
    SetUnitPathing(udg_JDA_Unit, true)
    SetUnitTimeScalePercent(udg_JDA_Unit, udg_JDA_AnimationSpeed * 100.00)
    SetUnitAnimation(udg_JDA_Unit, udg_JDA_Animation)
    GroupAddUnitSimple(udg_JDA_Unit, udg_JD_Group)
    UnitAddAbilityBJ(0x41726176, udg_JDA_Unit)
    UnitRemoveAbilityBJ(0x41726176, udg_JDA_Unit)
    RemoveLocation(udg_JD_TempPoint[1])
    RemoveLocation(udg_JDA_TargetPoint)
endfunction
function InitTrig_Orbs_System_1
    gg_trg_Orbs_System_1 = CreateTrigger()
    TriggerAddAction(gg_trg_Orbs_System_1, function Trig_Orbs_System_1_Actions)
endfunction
function Trig_Orbs_System_2_Func001Func001Func001Func010Func002Func002C returns boolean
    if not (udg_LightOrbs[1] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001Func001Func010Func002C returns boolean
    if not (udg_LightOrbs[2] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001Func001Func010C returns boolean
    if not (udg_LightOrbs[3] > 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001Func001Func014C returns boolean
    if not (udg_JD_Integers[1] == 0) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001Func001Func019C returns boolean
    if not (GetRandomInt(1, 5) == 1) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001Func001C returns boolean
    if not (udg_JD_ReachedDistance[udg_JD_Integers[3]] < udg_JD_Distances[udg_JD_Integers[3]]) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Func001Func001C returns boolean
    if not IsUnitInGroup(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group) then
        return false
    endif
    return true
endfunction
function Trig_Orbs_System_2_Actions
    udg_JD_Integers[3] = 1
    loop
        exitwhen udg_JD_Integers[3] > udg_JD_Integers[2]
        if Trig_Orbs_System_2_Func001Func001C() then
            if Trig_Orbs_System_2_Func001Func001Func001C() then
                QueueUnitAnimationBJ(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Animations[udg_JD_Integers[3]])
                udg_JD_TempPoint[1] = GetUnitLoc(udg_JD_Unit[udg_JD_Integers[3]])
                udg_JD_TempPoint[2] = PolarProjectionBJ(udg_JD_TempPoint[1], udg_JD_SpeedUnits[udg_JD_Integers[3]], udg_JD_Angle[udg_JD_Integers[3]])
                SetUnitPositionLoc(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_TempPoint[2])
                udg_JD_ReachedDistance[udg_JD_Integers[3]] = udg_JD_ReachedDistance[udg_JD_Integers[3]] + udg_JD_SpeedUnits[udg_JD_Integers[3]]
                if Trig_Orbs_System_2_Func001Func001Func001Func019C() then
                    AddSpecialEffectTargetUnitBJ("chest", udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Effect[udg_JD_Integers[3]])
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                endif
                udg_JD_RealTimer[udg_JD_Integers[3]] = udg_JD_RealTimer[udg_JD_Integers[3]] + 180.00 / (udg_JD_Distances[udg_JD_Integers[3]] / udg_JD_SpeedUnits[udg_JD_Integers[3]])
                udg_JD_JumpHigh[udg_JD_Integers[3]] = SinBJ(udg_JD_RealTimer[udg_JD_Integers[3]]) * udg_JD_HighSettings[udg_JD_Integers[3]]
                SetUnitFlyHeightBJ(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_JumpHigh[udg_JD_Integers[3]], 1000000000.00)
                RemoveLocation(udg_JD_TempPoint[1])
                RemoveLocation(udg_JD_TempPoint[2])
            else
                SetUnitPathing(udg_JD_Unit[udg_JD_Integers[3]], true)
                GroupRemoveUnitSimple(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group)
                SetUnitTimeScalePercent(udg_JD_Unit[udg_JD_Integers[3]], 100.00)
                ResetUnitAnimation(udg_JD_Unit[udg_JD_Integers[3]])
                udg_JD_RealTimer[udg_JD_Integers[3]] = 0.00
                udg_JD_Integers[1] = udg_JD_Integers[1] - 1
                udg_Point = GetUnitLoc(udg_JD_Unit[udg_JD_Integers[3]])
                if Trig_Orbs_System_2_Func001Func001Func001Func010C() then
                    udg_LightOrbs[3] = udg_LightOrbs[3] - 1
                    CreateItemLoc(0x49303059, udg_Point)
                else
                    if Trig_Orbs_System_2_Func001Func001Func001Func010Func002C() then
                        udg_LightOrbs[2] = udg_LightOrbs[2] - 1
                        CreateItemLoc(0x49303058, udg_Point)
                    else
                        if Trig_Orbs_System_2_Func001Func001Func001Func010Func002Func002C() then
                            udg_LightOrbs[1] = udg_LightOrbs[1] - 1
                            CreateItemLoc(0x72686532, udg_Point)
                        endif
                    endif
                endif
                RemoveUnit(udg_JD_Unit[udg_JD_Integers[3]])
                RemoveLocation(udg_Point)
                if Trig_Orbs_System_2_Func001Func001Func001Func014C() then
                    udg_JD_Integers[2] = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
        udg_JD_Integers[3] = udg_JD_Integers[3] + 1
    endloop
endfunction
function InitTrig_Orbs_System_2
    gg_trg_Orbs_System_2 = CreateTrigger()
    DisableTrigger(gg_trg_Orbs_System_2)
    TriggerRegisterTimerEventPeriodic(gg_trg_Orbs_System_2, 0.02)
    TriggerAddAction(gg_trg_Orbs_System_2, function Trig_Orbs_System_2_Actions)
endfunction
function ItemPickup_FilterItem takes unit picker, item whichItem returns boolean
    if not (GetItemType(GetFilterItem()) == ITEM_TYPE_POWERUP) then
        return false
    endif
    return true
endfunction
function Trig_____________________________________001_Func001C returns boolean
    if not (udg_ART[1] > 0) then
        return false
    endif
    return true
endfunction
function ItemPickup_EnumItems
    item i = GetFilterItem()
    if GetWidgetLife(i) > 0.405 and ItemPickup_FilterItem(udg_ItemPickup_Unit[udg_ItemPickup_Index], i) then
        UnitAddItem(udg_Arct, i)
        SetUnitState(udg_Arct, UNIT_STATE_LIFE, GetUnitState(udg_Arct, UNIT_STATE_LIFE) + 10.00)
    endif
    if Trig_____________________________________001_Func001C() then
        udg_AbilityPower = I2R(udg_ART[1]) * 1.00
        SetUnitState(udg_Arct, UNIT_STATE_MANA, GetUnitState(udg_Arct, UNIT_STATE_MANA) + udg_AbilityPower)
    endif
endfunction
function ItemPickup_GetIndexByUnit takes unit whichUnit returns integer
    integer index = 0
    loop
        exitwhen index == udg_ItemPickup_Max
        if udg_ItemPickup_Unit[index] == whichUnit then
            return index
        endif
        index = index + 1
    endloop
    return-1
endfunction
function ItemPickup_Clear takes unit whichUnit
    integer index = ItemPickup_GetIndexByUnit(whichUnit)
    if index != -1 then
        udg_ItemPickup_Max = udg_ItemPickup_Max - 1
        udg_ItemPickup_Unit[index] = udg_ItemPickup_Unit[udg_ItemPickup_Max]
        udg_ItemPickup_Rect[index] = udg_ItemPickup_Rect[udg_ItemPickup_Max]
        RemoveRect(udg_ItemPickup_Rect[udg_ItemPickup_Max])
        udg_ItemPickup_Rect[udg_ItemPickup_Max] = null
        udg_ItemPickup_Unit[udg_ItemPickup_Max] = null
        if udg_ItemPickup_Max == 0 then
            PauseTimer(udg_ItemPickup_Timer)
        endif
    endif
endfunction
function ItemPickup_OnPeriodic
    integer index = 0
    loop
        exitwhen index == udg_ItemPickup_Max
        if GetUnitTypeId(udg_ItemPickup_Unit[index]) == 0 then
            ItemPickup_Clear(udg_ItemPickup_Unit[index])
        elseif not IsUnitType(udg_ItemPickup_Unit[index], UNIT_TYPE_DEAD) then
            MoveRectTo(udg_ItemPickup_Rect[index], GetUnitX(udg_ItemPickup_Unit[index]), GetUnitY(udg_ItemPickup_Unit[index]))
            udg_ItemPickup_Index = index
            EnumItemsInRect(udg_ItemPickup_Rect[index], null, function ItemPickup_EnumItems)
        endif
        index = index + 1
    endloop
endfunction
function ItemPickup_TriggerResponse
    ItemPickup_Clear(udg_ItemPickup__Unit)
    if not udg_ItemPickup__AddUnit or GetUnitTypeId(udg_ItemPickup__Unit) == 0 or udg_ItemPickup__Radius < 0.00 then
        return
    endif
    if udg_ItemPickup_Max == 0 then
        TimerStart(udg_ItemPickup_Timer, 0.2, true, function ItemPickup_OnPeriodic)
    endif
    udg_ItemPickup_Unit[udg_ItemPickup_Max] = udg_ItemPickup__Unit
    udg_ItemPickup_Rect[udg_ItemPickup_Max] = Rect(-udg_ItemPickup__Radius, -udg_ItemPickup__Radius, udg_ItemPickup__Radius, udg_ItemPickup__Radius)
    udg_ItemPickup_Max = udg_ItemPickup_Max + 1
endfunction
function InitTrig_Item_Pickup_JASS
    gg_trg_Item_Pickup_JASS = CreateTrigger()
    TriggerAddAction(gg_trg_Item_Pickup_JASS, function ItemPickup_TriggerResponse)
endfunction
function Trig_Quest_Progress_Actions
    udg_QG_Count[udg_QG_ObjectiveState[1]] = udg_QG_Count[udg_QG_ObjectiveState[1]] + 3
    udg_QG_Count[udg_QG_ObjectiveState[2]] = udg_QG_Count[udg_QG_ObjectiveState[2]] + 3
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
endfunction
function InitTrig_Quest_Progress
    gg_trg_Quest_Progress = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Quest_Progress, Player(0), "-", true)
    TriggerAddAction(gg_trg_Quest_Progress, function Trig_Quest_Progress_Actions)
endfunction
function Trig_Exp_Actions
    AddHeroXPSwapped(100, gg_unit_H000_0004, false)
endfunction
function InitTrig_Exp
    gg_trg_Exp = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Exp, Player(0), "ex", true)
    TriggerAddAction(gg_trg_Exp, function Trig_Exp_Actions)
endfunction
function Trig_Check_Lvl_Actions
    DisplayTimedTextToForce(GetPlayersAll(), 1.00, I2S(GetHeroLevel(udg_Arct)))
endfunction
function InitTrig_Check_Lvl
    gg_trg_Check_Lvl = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Check_Lvl, Player(0), "cl", true)
    TriggerAddAction(gg_trg_Check_Lvl, function Trig_Check_Lvl_Actions)
endfunction
function Trig_Level_Actions
    SetHeroLevelBJ(udg_Arct, S2I(SubStringBJ(GetEventPlayerChatString(), 5, 6)), false)
endfunction
function InitTrig_Level
    gg_trg_Level = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Level, Player(0), "lvl", false)
    TriggerAddAction(gg_trg_Level, function Trig_Level_Actions)
endfunction
function Trig_Scrolls_Actions
    CreateItemLoc(0x49303143, GetUnitLoc(udg_Arct))
    CreateItemLoc(0x49303131, GetUnitLoc(udg_Arct))
    CreateItemLoc(0x49303055, GetUnitLoc(udg_Arct))
endfunction
function InitTrig_Scrolls
    gg_trg_Scrolls = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Scrolls, Player(0), "sc", true)
    TriggerAddAction(gg_trg_Scrolls, function Trig_Scrolls_Actions)
endfunction
function Trig_Suicide_Actions
    KillUnit(gg_unit_H000_0004)
endfunction
function InitTrig_Suicide
    gg_trg_Suicide = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Suicide, Player(0), "8", true)
    TriggerAddAction(gg_trg_Suicide, function Trig_Suicide_Actions)
endfunction
function Trig_Unlock_Difficulties_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Difficulty_Unlocked[GetForLoopIndexA()] = true
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction
function InitTrig_Unlock_Difficulties
    gg_trg_Unlock_Difficulties = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Unlock_Difficulties, Player(0), "4", true)
    TriggerAddAction(gg_trg_Unlock_Difficulties, function Trig_Unlock_Difficulties_Actions)
endfunction
function Trig_Talent_Level_Actions
    udg_ART[S2I(SubStringBJ(GetEventPlayerChatString(), 2, 3))] = S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5))
endfunction
function InitTrig_Talent_Level
    gg_trg_Talent_Level = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Talent_Level, Player(0), "t", false)
    TriggerAddAction(gg_trg_Talent_Level, function Trig_Talent_Level_Actions)
endfunction
function Trig_Camera_Disable_Actions
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Tree)
    SetCameraBoundsToRectForPlayerBJ(Player(0), GetPlayableMapRect())
    CameraSetupApplyForceDuration(gg_cam_Center, true, 0.00)
endfunction
function InitTrig_Camera_Disable
    gg_trg_Camera_Disable = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Camera_Disable, Player(0), "cd", true)
    TriggerAddAction(gg_trg_Camera_Disable, function Trig_Camera_Disable_Actions)
endfunction
function Trig_Set_Ingredients_Actions
    udg_CC_Ingredient[S2I(SubStringBJ(GetEventPlayerChatString(), 2, 2))] = S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5))
endfunction
function InitTrig_Set_Ingredients
    gg_trg_Set_Ingredients = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Set_Ingredients, Player(0), "i", false)
    TriggerAddAction(gg_trg_Set_Ingredients, function Trig_Set_Ingredients_Actions)
endfunction
function Trig_Add_Ingredients_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 10
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = 10
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction
function InitTrig_Add_Ingredients
    gg_trg_Add_Ingredients = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Add_Ingredients, Player(0), "i+", true)
    TriggerAddAction(gg_trg_Add_Ingredients, function Trig_Add_Ingredients_Actions)
endfunction
function Trig_Unhide_Recipes_Func002002
    ShowUnitShow(GetEnumUnit())
endfunction
function Trig_Unhide_Recipes_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Secrets, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_UnitGroup, function Trig_Unhide_Recipes_Func002002)
    DestroyGroup(udg_UnitGroup)
endfunction
function InitTrig_Unhide_Recipes
    gg_trg_Unhide_Recipes = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Unhide_Recipes, Player(0), "ur", true)
    TriggerAddAction(gg_trg_Unhide_Recipes, function Trig_Unhide_Recipes_Actions)
endfunction
function Trig_God_Mode_Actions
    DestroyTrigger(gg_trg_WhosYourDaddy)
    DestroyTrigger(gg_trg_GreedIsGood)
    Cheat("whosyourdaddy")
    SetUnitMoveSpeed(udg_Arct, 522.00)
endfunction
function InitTrig_God_Mode
    gg_trg_God_Mode = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_God_Mode, Player(0), "5", true)
    TriggerAddAction(gg_trg_God_Mode, function Trig_God_Mode_Actions)
endfunction
function Trig_Boss_Func003Func001Func003C returns boolean
    if not (GetEventPlayerChatString() == "boss3") then
        return false
    endif
    return true
endfunction
function Trig_Boss_Func003Func001C returns boolean
    if not (GetEventPlayerChatString() == "boss2") then
        return false
    endif
    return true
endfunction
function Trig_Boss_Func003C returns boolean
    if not (GetEventPlayerChatString() == "boss1") then
        return false
    endif
    return true
endfunction
function Trig_Boss_Actions
    udg_Difficulty_Unlocked[1] = true
    SuspendHeroXPBJ(true, gg_unit_H000_0004)
    if Trig_Boss_Func003C() then
        SetHeroLevelBJ(gg_unit_H000_0004, 10, false)
        AdjustPlayerStateBJ(100, Player(0), PLAYER_STATE_RESOURCE_GOLD)
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 10)
    else
        if Trig_Boss_Func003Func001C() then
            udg_EM_Boss[1] = true
            udg_EM_Generate = 2
            SetHeroLevelBJ(gg_unit_H000_0004, 20, false)
            AdjustPlayerStateBJ(200, Player(0), PLAYER_STATE_RESOURCE_GOLD)
            ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 15)
            ConditionalTriggerExecute(gg_trg_Map_Generate)
        else
            if Trig_Boss_Func003Func001Func003C() then
                udg_EM_Boss[1] = true
                udg_EM_Boss[2] = true
                udg_EM_Generate = 3
                SetHeroLevelBJ(gg_unit_H000_0004, 40, false)
                AdjustPlayerStateBJ(300, Player(0), PLAYER_STATE_RESOURCE_GOLD)
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            else
                udg_EM_Boss[1] = true
                udg_EM_Boss[2] = true
                udg_EM_Boss[3] = true
                udg_EM_Generate = 4
                SetHeroLevelBJ(gg_unit_H000_0004, 60, false)
                AdjustPlayerStateBJ(500, Player(0), PLAYER_STATE_RESOURCE_GOLD)
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 20)
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            endif
        endif
    endif
    ConditionalTriggerExecute(gg_trg_Attributes_Multiboard)
    AdjustPlayerStateBJ(50, Player(0), PLAYER_STATE_RESOURCE_LUMBER)
    SuspendHeroXPBJ(false, gg_unit_H000_0004)
endfunction
function InitTrig_Boss
    gg_trg_Boss = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss1", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss2", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss3", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Boss, Player(0), "boss4", true)
    TriggerAddAction(gg_trg_Boss, function Trig_Boss_Actions)
endfunction
function Trig_Attributes_Func001C returns boolean
    if not (SubStringBJ(GetEventPlayerChatString(), 2, 2) == "a") then
        return false
    endif
    return true
endfunction
function Trig_Attributes_Func002C returns boolean
    if not (SubStringBJ(GetEventPlayerChatString(), 2, 2) == "f") then
        return false
    endif
    return true
endfunction
function Trig_Attributes_Func003C returns boolean
    if not (SubStringBJ(GetEventPlayerChatString(), 2, 2) == "w") then
        return false
    endif
    return true
endfunction
function Trig_Attributes_Actions
    if Trig_Attributes_Func001C() then
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
    if Trig_Attributes_Func002C() then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
    if Trig_Attributes_Func003C() then
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SET, S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5)))
    endif
endfunction
function InitTrig_Attributes
    gg_trg_Attributes = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-a", false)
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-f", false)
    TriggerRegisterPlayerChatEvent(gg_trg_Attributes, Player(0), "-w", false)
    TriggerAddAction(gg_trg_Attributes, function Trig_Attributes_Actions)
endfunction
function Trig_Item_Generate_Actions
    udg_IG_ItemQuality = GetRandomInt(1, 3)
    udg_IG_Point = GetUnitLoc(udg_Arct)
    ConditionalTriggerExecute(gg_trg_IG_Generate)
endfunction
function InitTrig_Item_Generate
    gg_trg_Item_Generate = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Generate, Player(0), "/", true)
    TriggerAddAction(gg_trg_Item_Generate, function Trig_Item_Generate_Actions)
endfunction
function Trig_Item_Clear_Func001A
    RemoveItem(GetEnumItem())
endfunction
function Trig_Item_Clear_Actions
    EnumItemsInRectBJ(gg_rct_Ambient_Portal_Room, function Trig_Item_Clear_Func001A)
endfunction
function InitTrig_Item_Clear
    gg_trg_Item_Clear = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Clear, Player(0), "//", true)
    TriggerAddAction(gg_trg_Item_Clear, function Trig_Item_Clear_Actions)
endfunction
function Trig_Ability_Points_Actions
    udg_AS_Points = S2I(SubStringBJ(GetEventPlayerChatString(), 2, 5))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
endfunction
function InitTrig_Ability_Points
    gg_trg_Ability_Points = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Ability_Points, Player(0), ".", false)
    TriggerAddAction(gg_trg_Ability_Points, function Trig_Ability_Points_Actions)
endfunction
function Trig_Item_Max_Lvl_Actions
    udg_IG_ItemLVL_Max = S2I(SubStringBJ(GetEventPlayerChatString(), 2, 2))
endfunction
function InitTrig_Item_Max_Lvl
    gg_trg_Item_Max_Lvl = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Max_Lvl, Player(0), "+", false)
    TriggerAddAction(gg_trg_Item_Max_Lvl, function Trig_Item_Max_Lvl_Actions)
endfunction
function Trig_Heal_Actions
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
endfunction
function InitTrig_Heal
    gg_trg_Heal = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Heal, Player(0), "q", true)
    TriggerAddAction(gg_trg_Heal, function Trig_Heal_Actions)
endfunction
function Trig_Damage_Actions
    SetUnitLifePercentBJ(udg_Arct, 50.00)
    SetUnitManaPercentBJ(udg_Arct, 0.00)
endfunction
function InitTrig_Damage
    gg_trg_Damage = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Damage, Player(0), "d", true)
    TriggerAddAction(gg_trg_Damage, function Trig_Damage_Actions)
endfunction
function Trig_ChanceCrit_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    DisplayTimedTextToForce(GetPlayersAll(), 1.00, R2S(udg_ChanceCrit))
endfunction
function InitTrig_ChanceCrit
    gg_trg_ChanceCrit = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_ChanceCrit, Player(0), "cr", true)
    TriggerAddAction(gg_trg_ChanceCrit, function Trig_ChanceCrit_Actions)
endfunction
function Trig_ChanceBlock_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    DisplayTimedTextToForce(GetPlayersAll(), 1.00, R2S(udg_ChanceBlock))
endfunction
function InitTrig_ChanceBlock
    gg_trg_ChanceBlock = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_ChanceBlock, Player(0), "bl", true)
    TriggerAddAction(gg_trg_ChanceBlock, function Trig_ChanceBlock_Actions)
endfunction
function Trig_Ending_Init_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    DisableTrigger(gg_trg_Camera_Boss)
    EnableTrigger(gg_trg_Camera_Hero)
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    StopMusicBJ(true)
    UnitAddAbilityBJ(0x4176756C, udg_Arct)
    DestroyLightningBJ(udg_Boss3PortalEffect)
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Use)
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Abort)
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    ConditionalTriggerExecute(gg_trg_Boss_Units_Remove)
    udg_Point = GetRectCenter(gg_rct_Boss_3_Spawn)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    TriggerSleepAction(5.00)
    udg_Point = GetUnitLoc(gg_unit_h00V_0029)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Retribution.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    TriggerSleepAction(0.80)
    ShowUnitShow(gg_unit_h00V_0029)
    UnitAddAbilityBJ(0x416C6F63, gg_unit_h00V_0029)
    TriggerSleepAction(3.00)
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6568", gg_snd_Edemor1, "TRIGSTR_6569", bj_TIMETYPE_ADD, 0.00, true)
    DialogClearBJ(udg_EndingDialog)
    DialogSetMessageBJ(udg_EndingDialog, "TRIGSTR_6573")
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6570")
    udg_DialogButton[1] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6574")
    udg_DialogButton[2] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6575")
    udg_DialogButton[3] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6576")
    udg_DialogButton[4] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6577")
    udg_DialogButton[5] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6578")
    udg_DialogButton[6] = GetLastCreatedButtonBJ()
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_EndingDialog, Player(0))
    EnableTrigger(gg_trg_Ending_Dialogue_1)
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Ending_Init
    gg_trg_Ending_Init = CreateTrigger()
    TriggerAddAction(gg_trg_Ending_Init, function Trig_Ending_Init_Actions)
endfunction
function Trig_Ending_Dialogue_1_Func001Func016C returns boolean
    if GetClickedButtonBJ() == udg_DialogButton[1] then
        return true
    endif
    if GetClickedButtonBJ() == udg_DialogButton[5] then
        return true
    endif
    if GetClickedButtonBJ() == udg_DialogButton[6] then
        return true
    endif
    return false
endfunction
function Trig_Ending_Dialogue_1_Func001C returns boolean
    if not Trig_Ending_Dialogue_1_Func001Func016C() then
        return false
    endif
    return true
endfunction
function Trig_Ending_Dialogue_1_Actions
    if Trig_Ending_Dialogue_1_Func001C() then
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6588", gg_snd_Edemor2, "TRIGSTR_6589", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6590", gg_snd_Edemor3, "TRIGSTR_6591", bj_TIMETYPE_ADD, 1.00, true)
        DialogClearBJ(udg_EndingDialog)
        DialogSetMessageBJ(udg_EndingDialog, "TRIGSTR_6592")
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6593")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6594")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_EndingDialog, Player(0))
        EnableTrigger(gg_trg_Ending_Dialogue_2)
        DestroyTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Ending_Dialogue_1
    gg_trg_Ending_Dialogue_1 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_1)
    TriggerRegisterDialogEventBJ(gg_trg_Ending_Dialogue_1, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_1, function Trig_Ending_Dialogue_1_Actions)
endfunction
function Trig_Ending_Dialogue_2_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Ending_Dialogue_2_Actions
    if Trig_Ending_Dialogue_2_Func001C() then
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6604", gg_snd_Edemor4, "TRIGSTR_6605", bj_TIMETYPE_ADD, 1.00, true)
        DialogClearBJ(udg_EndingDialog)
        DialogSetMessageBJ(udg_EndingDialog, "TRIGSTR_6606")
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6607")
        udg_DialogButton[1] = GetLastCreatedButtonBJ()
        DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6608")
        udg_DialogButton[2] = GetLastCreatedButtonBJ()
        BlzEnableCursor(true)
        DialogDisplayBJ(true, udg_EndingDialog, Player(0))
        EnableTrigger(gg_trg_Ending_Dialogue_3)
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6599", gg_snd_Edemor5, "TRIGSTR_6600", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Ending_Dialogue_2
    gg_trg_Ending_Dialogue_2 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_2)
    TriggerRegisterDialogEventBJ(gg_trg_Ending_Dialogue_2, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_2, function Trig_Ending_Dialogue_2_Actions)
endfunction
function Trig_Ending_Dialogue_3_Func001C returns boolean
    if not (GetClickedButtonBJ() == udg_DialogButton[1]) then
        return false
    endif
    return true
endfunction
function Trig_Ending_Dialogue_3_Actions
    if Trig_Ending_Dialogue_3_Func001C() then
        TriggerSleepAction(3.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6630", gg_snd_Edemor6, "TRIGSTR_6631", bj_TIMETYPE_ADD, 1.00, true)
        udg_Transparent = 0.00
        EnableTrigger(gg_trg_Edemor_Transparent_2)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 4.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
        CinematicModeExBJ(true, bj_FORCE_PLAYER[0], 5.00)
        TriggerSleepAction(5.00)
        DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6794")
        StopMusicBJ(false)
        ClearMapMusicBJ()
        PlayMusic("/Edemium/MusicEnding.mp3")
        TriggerSleepAction(10.00)
        DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6797")
        TriggerSleepAction(25.00)
        DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6796")
    else
        TriggerSleepAction(1.00)
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_h00V_0029, "TRIGSTR_6634", gg_snd_Edemor5, "TRIGSTR_6635", bj_TIMETYPE_ADD, 1.00, true)
        ConditionalTriggerExecute(gg_trg_Bad_Ending_Good_Job)
    endif
    DestroyTrigger(GetTriggeringTrigger())
endfunction
function InitTrig_Ending_Dialogue_3
    gg_trg_Ending_Dialogue_3 = CreateTrigger()
    DisableTrigger(gg_trg_Ending_Dialogue_3)
    TriggerRegisterDialogEventBJ(gg_trg_Ending_Dialogue_3, udg_EndingDialog)
    TriggerAddAction(gg_trg_Ending_Dialogue_3, function Trig_Ending_Dialogue_3_Actions)
endfunction
function Trig_Bad_Ending_Good_Job_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 4.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
    CinematicModeExBJ(true, bj_FORCE_PLAYER[0], 5.00)
    TriggerSleepAction(5.00)
    PlayMusic("/Edemium/MusicEnding.mp3")
    DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6800")
    TriggerSleepAction(10.00)
    DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6798")
    TriggerSleepAction(25.00)
    DisplayTimedTextToForce(GetPlayersAll(), 999.00, "TRIGSTR_6799")
endfunction
function InitTrig_Bad_Ending_Good_Job
    gg_trg_Bad_Ending_Good_Job = CreateTrigger()
    TriggerAddAction(gg_trg_Bad_Ending_Good_Job, function Trig_Bad_Ending_Good_Job_Actions)
endfunction
function Trig_Edemor_Transparent_2_Func004C returns boolean
    if not (udg_Transparent >= 100.00) then
        return false
    endif
    return true
endfunction
function Trig_Edemor_Transparent_2_Actions
    udg_Transparent = udg_Transparent + 3.00
    SetUnitVertexColorBJ(gg_unit_h00V_0029, 100, 100, 100, udg_Transparent)
    SetUnitVertexColorBJ(gg_unit_H000_0004, 100, 100, 100, udg_Transparent)
    if Trig_Edemor_Transparent_2_Func004C() then
        ShowUnitHide(gg_unit_h00V_0029)
        ShowUnitHide(gg_unit_H000_0004)
        udg_Transparent = 0.00
        DestroyTrigger(GetTriggeringTrigger())
    endif
endfunction
function InitTrig_Edemor_Transparent_2
    gg_trg_Edemor_Transparent_2 = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Transparent_2)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Transparent_2, 0.10)
    TriggerAddAction(gg_trg_Edemor_Transparent_2, function Trig_Edemor_Transparent_2_Actions)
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
    InitTrig_ISeeDeadPeople()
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
    call InitGlobals()
    call InitCustomTriggers()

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
