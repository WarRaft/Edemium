// Places a frame's point by the screen's (the root's) anchor.
function Place takes framehandle f, framepointtype point, framepointtype anchor, real x, real y
    BlzFrameSetPoint(f, point, BlzGetOriginFrame(ORIGIN_FRAME_GAME_UI, 0), anchor, x, y)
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
    // The clock's tooltip (nameless: the clock's one child).
    Place(BlzFrameGetChild(BlzGetOriginFrame(ORIGIN_FRAME_TIME_OF_DAY_INDICATOR, 0), 0), FRAMEPOINT_TOP, FRAMEPOINT_TOP, 1.0, 0.0)
    // The inventory's cover, shown for a unit without one (nameless: after
    // the info bar's six panels and its items).
    Place(BlzFrameGetChild(BlzGetOriginFrame(ORIGIN_FRAME_INFO_BAR, 0), 7), FRAMEPOINT_BOTTOMRIGHT, FRAMEPOINT_TOPLEFT, 1.0, 0.0)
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
