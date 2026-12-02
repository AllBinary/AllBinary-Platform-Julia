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
# package org.allbinary.graphics.canvas.transition.progress
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullCanvas
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.canvas.RunnableCanvas
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.form.item.ABCustomGaugeItem
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.midlet.AllBinaryMidlet
# java-import org.allbinary.thread.PathFindingThreadPool
# java-import org.allbinary.thread.ThreadPool
# java-interfaces ProgressCanvas PaintableInterface UpdateMyFontInterface

# extends RunnableCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ProgressCanvas <: JObject
    hasPainted::Bool
    backgroundBasicColor::Any
    GAUGE_PAINTABLE::Any
    maxValue::Float32
    gauge::Any
    TEXT::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    allbinaryMidlet::Any
    value::Float32
    text::Any
    background::Bool
    paintable::Any
    inProgress::Bool
    IN_GAME_PROCESSOR::Any
    inGameProcessor::Any
    progressEndListener::Any
    backgroundLabel::Any
    START_BACKGROUND::Any
    ADD_PORTION::Any
    ADD_EARLY_PORTION::Any
    ProgressCanvas() = new(false, nothing, nothing, 0.0f0, nothing, nothing, nothing, nothing, nothing, 0.0f0, nothing, false, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsProgressCanvas(this::ProgressCanvas)
    
    
    this.GAUGE_PAINTABLE = AllBinary.newProgressPaintable(this)
    this.maxValue = 100.0f0
    
    this.TEXT = this.commonStrings.LOADING
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.allbinaryMidlet = AllBinary.getNullInstance(AllBinaryMidlet)
    
    this.text = this.TEXT
    this.background = true
    this.paintable = this.GAUGE_PAINTABLE
    this.inProgress = false
    this.IN_GAME_PROCESSOR = (let jObject = JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1()
    jObject.jmethod1 = function (jAnonThis)
            AllBinary.runAPriorityTask(jAnonThis.pathFindingThreadPool)
        nothing
    end
    jAnonymousInit(jObject, :Processor)
    jObject.pathFindingThreadPool = AllBinary.getInstance(PathFindingThreadPool)
    jObject
end)
    this.inGameProcessor = AllBinary.getInstance(Processor)
    this.progressEndListener = staticGet_instance(ProgressEndListener)
    this.backgroundLabel = "Background AI Game Loading..."
    this.START_BACKGROUND = "startBackground"
    this.ADD_PORTION = "addPortion"
    this.ADD_EARLY_PORTION = "addEarlyPortion"
    nothing
end


function initProgressCanvas(this::ProgressCanvas, title, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:RunnableCanvas, this, staticGet_NULL_COMMAND_LISTENER(NullCommandListener), AllBinary.getInstance(CanvasStrings).EMPTY_CHILD_NAME_LIST, false)
        initFieldsProgressCanvas(this)
        this.backgroundBasicColor = backgroundBasicColor
        this.gauge = AllBinary.newABCustomGaugeItem(AllBinary.getInstance(StringUtil).EMPTY_STRING, (jToInt32(this.maxValue) % Int32), (0 % Int32), backgroundBasicColor, foregroundBasicColor)
        nothing
end

function newProgressCanvas(title, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(ProgressCanvas)
    this = ProgressCanvas()
    initProgressCanvas(this, title, backgroundBasicColor, foregroundBasicColor)
    this
end


function updateMeasurement(this::ProgressCanvas, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        AllBinary.setHeight(this.gauge, jAdd(AllBinary.getHeight(font), (2 % Int32)))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function init(this::ProgressCanvas, gameMidlet::jOverloadType(:AllBinaryMidlet))
        this.allbinaryMidlet = gameMidlet
        nothing
end


function update(this::ProgressCanvas, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function initCommands(this::ProgressCanvas, cmdListener::jOverloadType(:CommandListener))
        nothing
        nothing
end


function getMaxValue(this::ProgressCanvas)
        return this.maxValue
end


function start(this::ProgressCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME)
        AllBinary.setBackground(this, true)
        AllBinary.setHeight(this.gauge, (30 % Int32))
        AllBinary.setLabel(this.gauge, this.commonStrings.PLEASE_WAIT)
        AllBinary.setText(this, this.TEXT)
        AllBinary.setValue(this, (0 % Int32))
        this.inGameProcessor = AllBinary.getInstance(Processor)
        this.paintable = this.GAUGE_PAINTABLE
        this.inProgress = true
        nothing
end


function startBackground(this::ProgressCanvas, background)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.START_BACKGROUND)
        AllBinary.setBackground(this, background)
        this.myFontProcessor = this.updateMyFontProcessor
        AllBinary.setLabel(this.gauge, this.backgroundLabel)
        AllBinary.setText(this, this.TEXT)
        AllBinary.setValue(this, (0 % Int32))
        this.inGameProcessor = AllBinary.getInstance(Processor)
        this.paintable = this.GAUGE_PAINTABLE
        nothing
end


function endActual(this::ProgressCanvas)
        AllBinary.commandAction(this.allbinaryMidlet, AllBinary.getInstance(GameCommandsFactory).SHOW_GAME_CANVAS, staticGet_NULL_CANVAS(NullCanvas))
        this.inProgress = false
        AllBinary.inGame(this)
        nothing
end


function inGame(this::ProgressCanvas)
        AllBinary.onEndEvent(this.progressEndListener)
        this.inGameProcessor = this.IN_GAME_PROCESSOR
        nothing
end


function end_(this::ProgressCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
        AllBinary.setValue(this.gauge, AllBinary.getMaxValue(this))
        AllBinary.endActual(this)
        this.paintable = AllBinary.getInstance(NullPaintable)
        nothing
end


function endFromInitialLazyLoadingComplete(this::ProgressCanvas)
        AllBinary.onEndEvent(this.progressEndListener)
        AllBinary.setValue(this.gauge, AllBinary.getMaxValue(this))
        this.inGameProcessor = this.IN_GAME_PROCESSOR
        nothing
end


function isInGame(this::ProgressCanvas)
        if this.inGameProcessor === this.IN_GAME_PROCESSOR
            return true
        end
        return false
end


function endIfPaintedSinceStart(this::ProgressCanvas)
        nothing
        nothing
end


function addEarlyPortion(this::ProgressCanvas, value, text, index)
        AllBinary.setText(this, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), text), AllBinary.toString(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), index)))))
        AllBinary.setValue(this.gauge, jAdd(AllBinary.getValue(this.gauge), jDivide(AllBinary.getMaxValue(this), Float32(value))))
        nothing
end


function addPortion(this::ProgressCanvas, value, text, index)
        AllBinary.setText(this, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), text), AllBinary.toString(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), index)))))
        AllBinary.put(PreLogUtil, this.text, this, this.ADD_PORTION)
        AllBinary.setValue(this.gauge, jAdd(AllBinary.getValue(this.gauge), jDivide(AllBinary.getMaxValue(this), Float32(value))))
        nothing
end


function addNormalPortion(this::ProgressCanvas, value, text)
        if this.text != text
            AllBinary.put(PreLogUtil, text, this, this.ADD_PORTION)
        end
        AllBinary.setText(this, text)
        AllBinary.setValue(this.gauge, jAdd(AllBinary.getValue(this.gauge), jDivide(AllBinary.getMaxValue(this), Float32(value))))
        nothing
end


function setValue(this::ProgressCanvas, value)
        this.value = Float32(value)
        AllBinary.setValue(this.gauge, Float32(value))
        nothing
end


function paint(this::ProgressCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.paintable, graphics)
        nothing
end


function paint2(this::ProgressCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.setColor(graphics, AllBinary.intValue(this.backgroundBasicColor))
        AllBinary.fillRect(graphics, (0 % Int32), (0 % Int32), AllBinary.getLastWidth(this.displayInfo), AllBinary.getLastHeight(this.displayInfo))
        AllBinary.paintXY(this.gauge, graphics, (0 % Int32), (0 % Int32))
        this.hasPainted = true
        nothing
end


function paintThreed(this::ProgressCanvas, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getValue(this::ProgressCanvas)
        return this.value
end


function setText(this::ProgressCanvas, text)
        this.text = text
        nothing
end


function getText(this::ProgressCanvas)
        return this.text
end


function setBackground(this::ProgressCanvas, background)
        this.background = background
        nothing
end


function isBackground(this::ProgressCanvas)
        return this.background
end

# extends Processor: Java anonymous class
mutable struct JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1 <: JObject
    jmethod1::Any
    pathFindingThreadPool::Any
    JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1() = new()
end
function process(this::JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1)
    this.jmethod1(this)
end

