#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.displayable.RepaintBehavior
# java-import org.allbinary.game.input.GameInputStrings
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.input.PlatformInputMappingFactory
# java-import org.allbinary.game.input.event.DownGameKeyEventHandler
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.GameKeyEventFactory
# java-import org.allbinary.game.input.event.GameKeyEventHandler
# java-import org.allbinary.game.input.event.UpGameKeyEventHandler
# java-import org.allbinary.game.input.mapping.InputToGameKeyMapping
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEvent
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
# java-import org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory
# java-import org.allbinary.graphics.form.FormPaintable
# java-import org.allbinary.graphics.form.FormTypeFactory
# java-import org.allbinary.graphics.form.PaintableForm
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory
# java-import org.allbinary.graphics.form.item.CommandTextItemArrayFactory
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.graphics.form.item.validation.AllCommandsVisitor
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces GameCommandCanvas MenuListener DisplayChangeEventListener UpdateMyFontInterface

# extends MyCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameCommandCanvas <: JObject
    repaintProcessor::Any
    gameInputStrings::Any
    foregroundBasicColor::Any
    backgroundBasicColor::Any
    inputToGameKeyMapping::Any
    gameKeyFactory::Any
    gameKeyEventFactory::Any
    downGameKeyEventHandler::Any
    upGameKeyEventHandler::Any
    repaintBehavior::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    foregroundColor::Int32
    backgroundColor::Int32
    menuInputProcessor::Any
    menuPaintable::Any
    menuForm::Any
    isSingleKeyRepeatableProcessing::Bool
    fontHeight::Int32
    GameCommandCanvas() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, nothing, false, Int32(0))
end

const GameCommandCanvas_idValue = Ref{Any}(nothing)
const GameCommandCanvas_idSet = Ref(false)
function staticGet_id(::Type{GameCommandCanvas})
    if !GameCommandCanvas_idSet[]
        GameCommandCanvas_idSet[] = true
        GameCommandCanvas_idValue[] = (0 % Int32)
    end
    GameCommandCanvas_idValue[]
end
function staticSet_id(::Type{GameCommandCanvas}, value)
    GameCommandCanvas_idSet[] = true
    GameCommandCanvas_idValue[] = value
end

function initFieldsGameCommandCanvas(this::GameCommandCanvas)
    this.repaintProcessor = AllBinary.create(AllBinary.getInstance(ScreenRepaintProcessorFactory), this)
    this.gameInputStrings = AllBinary.getInstance(GameInputStrings)
    
    
    this.inputToGameKeyMapping = AllBinary.getInputMapping(AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory)))
    this.gameKeyFactory = AllBinary.getInstance(GameKeyFactory)
    this.gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
    this.downGameKeyEventHandler = AllBinary.getInstance(DownGameKeyEventHandler)
    this.upGameKeyEventHandler = AllBinary.getInstance(UpGameKeyEventHandler)
    
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    
    
    this.menuInputProcessor = AllBinary.getInstance(NoMenuInputProcessor)
    this.menuPaintable = AllBinary.getInstance(NullPaintable)
    this.menuForm = AllBinary.getNullPaintableForm(PaintableForm)
    this.isSingleKeyRepeatableProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS)
    this.fontHeight = (0 % Int32)
    nothing
end


function initGameCommandCanvas(this::GameCommandCanvas, cmdListener::jOverloadType(:CommandListener), name, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:MyCanvas, this, name, AllBinary.getInstance(CanvasStrings).EMPTY_CHILD_NAME_LIST)
        initFieldsGameCommandCanvas(this)
        this.repaintBehavior = AllBinary.getInstance(RepaintBehavior)
        this.foregroundBasicColor = foregroundBasicColor
        this.backgroundBasicColor = backgroundBasicColor
        this.foregroundColor = AllBinary.intValue(this.foregroundBasicColor)
        this.backgroundColor = AllBinary.intValue(this.backgroundBasicColor)
        AllBinary.initCommands(this, cmdListener)
        if cmdListener !== staticGet_NULL_COMMAND_LISTENER(NullCommandListener)
            try
                AllBinary.initMenu(this)
                AllBinary.process(this.repaintProcessor)
            catch e
                throw(jNewException("RuntimeException", ""))
            end
        end
        nothing
end

function newGameCommandCanvas(cmdListener::jOverloadType(:CommandListener), name, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(GameCommandCanvas)
    this = GameCommandCanvas()
    initGameCommandCanvas(this, cmdListener, name, backgroundBasicColor, foregroundBasicColor)
    this
end


function updateMeasurement(this::GameCommandCanvas, graphics::jOverloadType(:Graphics))
        try
            local font = AllBinary.getFont(graphics)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.START), this.canvasStrings.FD_WIDTH), jNarrow(Int32, AllBinary.defaultCharWidth(MyFontProcessor, font))), this.canvasStrings.FD_HEIGHT), jNarrow(Int32, AllBinary.getHeight(font)))), this, this.canvasStrings.UPDATE_MEASUREMENT)
            this.fontHeight = AllBinary.getHeight(font)
            local rectangle = AllBinary.createRectangle(this, AllBinary.size(this.menuForm))
            AllBinary.init(this.menuForm, rectangle, AllBinary.getInstance(FormTypeFactory).VERTICAL_CENTER_FORM)
            AllBinary.update(this)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
        end
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function onEvent(this::GameCommandCanvas, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onDisplayChangeEvent(this::GameCommandCanvas, displayChangeEvent::jOverloadType(:DisplayChangeEvent))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.START), AllBinary.toString(AllBinary.getInstance(DisplayInfoSingleton)))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function initCommands(this::GameCommandCanvas, cmdListener::jOverloadType(:CommandListener))
        AllBinary.removeAllCommands(this)
        AllBinary.addCommand(this, AllBinary.getInstance(GameCommandsFactory).CLOSE_AND_SHOW_GAME_CANVAS)
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function initMenu(this::GameCommandCanvas)
        local form = AllBinary.createForm(this)
        this.menuForm = form
        if form !== AllBinary.getInstance(ScrollSelectionFormNoneFactory)
            AllBinary.setMenuInputProcessor(this, AllBinary.newImmediateCommandFormInputProcessor(AllBinary.newBasicArrayListD(), -(1 % Int32), this, form))
            this.menuPaintable = AllBinary.newFormPaintable(form)
        end
        AllBinary.onChangeRepaint(this.repaintBehavior, this)
        nothing
end


function createForm(this::GameCommandCanvas)
        local items = AllBinary.getInstance(AllBinary.newCommandTextItemArrayFactory(AllBinary.newAllCommandsVisitor()), AllBinary.getCommandStack(this), this.backgroundBasicColor, this.foregroundBasicColor)
        local rectangle = AllBinary.createRectangle(this, jArrayLength(items))
        return AllBinary.getInstance(CommandCurrentSelectionFormFactory, AllBinary.getInstance(StringUtil).EMPTY_STRING, items, rectangle, AllBinary.getInstance(FormTypeFactory).VERTICAL_CENTER_FORM, (15 % Int32), false, this.backgroundBasicColor, this.foregroundBasicColor)
end


function createRectangle(this::GameCommandCanvas, size)
        local height::Int32 = size * this.fontHeight
        local startY::Int32 = (jDivide(AllBinary.getLastHeight(this.displayInfo) * (2 % Int32), (3 % Int32))) - height
        local pointFactory = AllBinary.getInstance(PointFactory)
        local rectangle = AllBinary.newRectangle(AllBinary.createXY(pointFactory, (30 % Int32), startY), AllBinary.getLastWidth(this.displayInfo) - (30 % Int32), startY)
        return rectangle
end


function open(this::GameCommandCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "open")
        AllBinary.addListenerInterface(AllBinary.getInstance(BasicMotionGesturesHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.addListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.addListenerInterface(AllBinary.getInstance(DisplayChangeEventHandler), this)
        nothing
end


function close(this::GameCommandCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CLOSE)
        AllBinary.removeListener(AllBinary.getInstance(BasicMotionGesturesHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.removeListener(AllBinary.getInstance(DisplayChangeEventHandler), this)
        nothing
end


function update(this::GameCommandCanvas)
        AllBinary.process(this.repaintProcessor)
        nothing
end


function getSourceId(this::GameCommandCanvas)
        return staticGet_id(GameCommandCanvas)
end


function keyPressed(this::GameCommandCanvas, keyCode)
        AllBinary.keyPressedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyReleased(this::GameCommandCanvas, keyCode)
        AllBinary.keyReleasedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyRepeated(this::GameCommandCanvas, keyCode)
        AllBinary.keyRepeatedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyPressedByDevice(this::GameCommandCanvas, keyCode, deviceId)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonSeps).SPACE), keyCode)), this, this.gameInputStrings.KEY_PRESSED)
        AllBinary.addGameKeyEvent(this, keyCode, (0 % Int32), false)
        nothing
end


function keyReleasedByDevice(this::GameCommandCanvas, keyCode, deviceId)
        AllBinary.removeGameKeyEvent(this, keyCode, deviceId, false)
        nothing
end


function keyRepeatedByDevice(this::GameCommandCanvas, keyCode, deviceId)
        if this.isSingleKeyRepeatableProcessing
            AllBinary.addGameKeyEvent(this, keyCode, deviceId, true)
        end
        nothing
end


function addGameKeyEvent(this::GameCommandCanvas, keyCode, deviceId, repeated)
        try
            local gameKey = AllBinary.getInstanceForCanvas(this.inputToGameKeyMapping, this, keyCode)
            if gameKey !== this.gameKeyFactory.NONE
                local gameKeyEvent = AllBinary.getInstanceForInput(this.gameKeyEventFactory, this, gameKey)
                AllBinary.fireEvent(this.downGameKeyEventHandler, gameKeyEvent)
                AllBinary.fireEvent(AllBinary.getInstanceForDevice(this.downGameKeyEventHandler, deviceId), gameKeyEvent)
            else
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.gameInputStrings.NO_KEY), keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT)
            end
        catch e
            AllBinary.put(this.logUtil, "Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e)
        end
        nothing
end


function removeGameKeyEvent(this::GameCommandCanvas, keyCode, deviceId, repeated)
        try
            local gameKey = AllBinary.getInstanceForCanvas(this.inputToGameKeyMapping, this, keyCode)
            if gameKey !== this.gameKeyFactory.NONE
                local gameKeyEvent = AllBinary.getInstanceForInput(this.gameKeyEventFactory, this, gameKey)
                AllBinary.fireEvent(this.upGameKeyEventHandler, gameKeyEvent)
                AllBinary.fireEvent(AllBinary.getInstanceForDevice(this.upGameKeyEventHandler, deviceId), gameKeyEvent)
            else
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.gameInputStrings.NO_KEY), keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT)
            end
        catch e
            AllBinary.put(this.logUtil, "Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e)
        end
        nothing
end


function paint(this::GameCommandCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paint(this.menuPaintable, graphics)
        AllBinary.repaint(this.repaintBehavior, this)
        nothing
end


function setMenuInputProcessor(this::GameCommandCanvas, menuInputProcessor::jOverloadType(:BasicMenuInputProcessor))
        this.menuInputProcessor = menuInputProcessor
        nothing
end


function getMenuInputProcessor(this::GameCommandCanvas)
        return this.menuInputProcessor
end

