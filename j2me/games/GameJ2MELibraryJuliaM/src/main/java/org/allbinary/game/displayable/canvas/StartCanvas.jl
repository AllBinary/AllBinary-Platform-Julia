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
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Item
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.IndexedAnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.business.advertisement.GameAdStateFactory
# java-import org.allbinary.canvas.BaseGameStatistics
# java-import org.allbinary.canvas.CustomGameMenuUtil
# java-import org.allbinary.canvas.FullScreenUtil
# java-import org.allbinary.canvas.GameStatisticsFactory
# java-import org.allbinary.canvas.RunnableCanvas
# java-import org.allbinary.game.GameAdState
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.configuration.event.ChangedGameFeatureListener
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.configuration.feature.MainFeatureFactory
# java-import org.allbinary.game.init.BasicBuildGameInitializerFactory
# java-import org.allbinary.game.init.GameInitializationUtil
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
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.SWTUtil
# java-import org.allbinary.game.midlet.DemoGameMidlet
# java-import org.allbinary.game.score.HighScoreCommands
# java-import org.allbinary.game.score.HighScores
# java-import org.allbinary.game.score.HighScoresFactoryInterface
# java-import org.allbinary.game.score.HighScoresHelper
# java-import org.allbinary.game.score.HighScoresPaintable
# java-import org.allbinary.game.score.NullHighScoresSingletonFactory
# java-import org.allbinary.game.state.GameState
# java-import org.allbinary.game.state.GameStateFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.ResizableListenerHandler
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEvent
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
# java-import org.allbinary.graphics.form.FormType
# java-import org.allbinary.graphics.form.FormTypeFactory
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.graphics.opengles.CurrentDisplayableFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureUtil
# java-import org.allbinary.graphics.opengles.OpenGLThreadUtil
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.graphics.paint.StatePaintable
# java-import org.allbinary.graphics.paint.StatePaintableFactory
# java-import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.system.os.OperatingSystemFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory
# java-import org.allbinary.logic.system.security.licensing.LockableFeature
# java-import org.allbinary.logic.system.security.licensing.LockableFeatureFactory
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.media.audio.AllBinaryMediaManager
# java-import org.allbinary.media.audio.EarlySoundsFactory
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces StartCanvas GameCanvasRunnableInterface MenuListener DisplayChangeEventListener

# extends RunnableCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct StartCanvas <: JObject
    basicColorFactory::Any
    features::Any
    openGLFeatureFactory::Any
    myCommandsFactory::Any
    gameAdStateFactory::Any
    gameStateFactory::Any
    gameInputStrings::Any
    formUtil::Any
    basicGameDemoPaintable::Any
    specialAnimationInterface::Any
    paintedSpecialAnimationInterface::Any
    fullScreenUtil::Any
    highScoresHelper::Any
    realHighScoresPaintable::Any
    highScoresPaintable::Any
    state::Int32
    timeDelayHelper::Any
    highScoresFactoryInterface::Any
    menuInputProcessor::Any
    menuForm::Any
    gameInitializationInterfaceFactoryInterface::Any
    initialized::Bool
    defaultPaintableInterface::Any
    paintableInterface::Any
    overlayPaintable::Any
    tempWait::Int32
    inputToGameKeyMapping::Any
    gameRunnable::Any
    progressPaintable::Any
    isSingleKeyRepeatableProcessing::Bool
    NONE::Any
    gameKeyEventFactory::Any
    SET_STATE::Any
    baseGameStatistics::Any
    StartCanvas() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), nothing, nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, Int32(0), nothing, nothing, nothing, false, nothing, nothing, nothing, nothing)
end

const StartCanvas_idValue = Ref{Any}(nothing)
const StartCanvas_idSet = Ref(false)
function staticGet_id(::Type{StartCanvas})
    if !StartCanvas_idSet[]
        StartCanvas_idSet[] = true
        StartCanvas_idValue[] = (0 % Int32)
    end
    StartCanvas_idValue[]
end
function staticSet_id(::Type{StartCanvas}, value)
    StartCanvas_idSet[] = true
    StartCanvas_idValue[] = value
end
const StartCanvas_BOT_GAME_STATSValue = Ref{Any}(nothing)
const StartCanvas_BOT_GAME_STATSSet = Ref(false)
function staticGet_BOT_GAME_STATS(::Type{StartCanvas})
    if !StartCanvas_BOT_GAME_STATSSet[]
        StartCanvas_BOT_GAME_STATSSet[] = true
        StartCanvas_BOT_GAME_STATSValue[] = "Bot Game Statistics: "
    end
    StartCanvas_BOT_GAME_STATSValue[]
end
function staticSet_BOT_GAME_STATS(::Type{StartCanvas}, value)
    StartCanvas_BOT_GAME_STATSSet[] = true
    StartCanvas_BOT_GAME_STATSValue[] = value
end

function initFieldsStartCanvas(this::StartCanvas)
    this.basicColorFactory = AllBinary.getInstance(BasicColorFactory)
    this.features = AllBinary.getInstance(Features)
    this.openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
    this.myCommandsFactory = AllBinary.getInstance(MyCommandsFactory)
    this.gameAdStateFactory = AllBinary.getInstance(GameAdStateFactory)
    this.gameStateFactory = AllBinary.getInstance(GameStateFactory)
    this.gameInputStrings = AllBinary.getInstance(GameInputStrings)
    this.formUtil = AllBinary.getInstance(FormUtil)
    this.basicGameDemoPaintable = AllBinary.getInstance(StatePaintableFactory)
    this.specialAnimationInterface = AllBinary.getInstance(SpecialAnimation)
    this.paintedSpecialAnimationInterface = AllBinary.getInstance(SpecialAnimation)
    this.fullScreenUtil = AllBinary.getInstance(FullScreenUtil)
    this.highScoresHelper = AllBinary.newHighScoresHelper()
    this.realHighScoresPaintable = AllBinary.newHighScoresPaintable()
    this.highScoresPaintable = AllBinary.getInstance(NullPaintable)
    this.state = (0 % Int32)
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((6000 % Int32))
    
    this.menuInputProcessor = AllBinary.getInstance(NoMenuInputProcessor)
    this.menuForm = AllBinary.getNullScrollSelectionForm(ScrollSelectionForm)
    
    
    this.defaultPaintableInterface = AllBinary.getInstance(NullPaintable)
    this.paintableInterface = AllBinary.getInstance(NullPaintable)
    
    this.tempWait = AllBinary.getInstance(NullWaitGameRunnable).WAIT
    this.inputToGameKeyMapping = AllBinary.getInputMapping(AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory)))
    this.gameRunnable = AllBinary.getInstance(NullWaitGameRunnable)
    this.progressPaintable = AllBinary.getLazyInstance(ProgressCanvasFactory)
    this.isSingleKeyRepeatableProcessing = AllBinary.isFeature(this.features, AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS)
    this.NONE = AllBinary.getInstance(GameKeyFactory).NONE
    this.gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
    this.SET_STATE = "setState"
    this.baseGameStatistics = AllBinary.getInstance(GameStatisticsFactory)
    nothing
end


function initStartCanvas(this::StartCanvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), paintable::jOverloadType(:Paintable), overlayPaintable::jOverloadType(:InitUpdatePaintable), gameInitializationInterfaceFactoryInterface::jOverloadType(:BasicBuildGameInitializerFactory), isContinue)
        jInitBase(:RunnableCanvas, this, commandListener, AllBinary.getInstance(CurrentDisplayableFactory).DEFAULT_CHILD_NAME_LIST, true)
        initFieldsStartCanvas(this)
        AllBinary.setWait(this, AllBinary.getInstance(NullWaitGameRunnable).WAIT)
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface
        AllBinary.initDemo(AllBinary.getInstance(GameInitializationUtil), abeClientInformation, this, gameInitializationInterfaceFactoryInterface)
        AllBinary.fireEvent(AllBinary.getInstance(ResizableListenerHandler), false)
        this.overlayPaintable = overlayPaintable
        this.highScoresFactoryInterface = highScoresFactoryInterface
        AllBinary.setDefaultPaintableInterface(this, paintable)
        AllBinary.setPaintableInterface(this, AllBinary.getDefaultPaintableInterface(this))
        if isContinue
            AllBinary.addCommand(this, AllBinary.getInstance(GameCommandsFactory).CONTINUE_COMMAND)
        end
        if AllBinary.isChangedFeature(AllBinary.getInstance(ChangedGameFeatureListener), AllBinary.getInstance(GameFeatureFactory).SOUND)
            AllBinary.mediaInit(this)
        end
        AllBinary.addListenerInterface(AllBinary.getInstance(DisplayChangeEventHandler), this)
        nothing
end

function newStartCanvas(abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), paintable::jOverloadType(:Paintable), overlayPaintable::jOverloadType(:InitUpdatePaintable), gameInitializationInterfaceFactoryInterface::jOverloadType(:BasicBuildGameInitializerFactory), isContinue)
    initializeJavaClass(StartCanvas)
    this = StartCanvas()
    initStartCanvas(this, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue)
    this
end


function onEvent(this::StartCanvas, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onDisplayChangeEvent(this::StartCanvas, displayChangeEvent::jOverloadType(:DisplayChangeEvent))
        try
            local scrollSelectionForm = AllBinary.getMenuForm(this)
            if scrollSelectionForm !== nothing
                local formType = AllBinary.getFormType(AllBinary.getInstance(FormTypeFactory))
                local rectangle = AllBinary.createFormRectangle(this.formUtil)
                AllBinary.init(scrollSelectionForm, rectangle, formType)
            end
            AllBinary.init(this.overlayPaintable)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
        end
        nothing
end


function getCustomCommands(this::StartCanvas)
        local gameCommandsFactory = AllBinary.getInstance(GameCommandsFactory)
        if AllBinary.isHTML(J2MEUtil)
            commandArray = Any[gameCommandsFactory.START_COMMAND, AllBinary.getInstance(HighScoreCommands).DISPLAY, staticGet_DISPLAY(GameInputMappingCanvas), gameCommandsFactory.DISPLAY_ABOUT]
            return commandArray
        else
            local commandList = AllBinary.newBasicArrayListD()
            AllBinary.add(commandList, gameCommandsFactory.START_COMMAND)
            local inApplicationPurchaseFactory = AllBinary.getInstance(InApplicationPurchaseFactory)
            if AllBinary.isEnabled(inApplicationPurchaseFactory)
                local list = AllBinary.getList(AllBinary.getInstance(LockableFeatureFactory))
                if AllBinary.size(list) > (0 % Int32) && !AllBinary.isPurchased(inApplicationPurchaseFactory, (AllBinary.get(list, (0 % Int32))))
                    AllBinary.add(commandList, gameCommandsFactory.BUY_COMMAND)
                end
            end
            AllBinary.add(commandList, AllBinary.getInstance(HighScoreCommands).DISPLAY)
            try
                local isOverScan::Bool = AllBinary.isOverScan(AllBinary.getOperatingSystemInstance(AllBinary.getInstance(OperatingSystemFactory)))
                if staticGet_isSWT(SWTUtil)
                    AllBinary.add(commandList, staticGet_DISPLAY(GameInputMappingCanvas))
                elseif !isOverScan
                    AllBinary.add(commandList, gameCommandsFactory.DISPLAY_OPTIONS)
                    AllBinary.add(commandList, gameCommandsFactory.DISPLAY_LOAD_FORM)
                    AllBinary.add(commandList, staticGet_DISPLAY(GameInputMappingCanvas))
                end
            catch e
                nothing
            end
            AllBinary.add(commandList, gameCommandsFactory.DISPLAY_ABOUT)
            local commandArray = AllBinary.toArray(commandList)
            return commandArray
        end
end


function initCommands(this::StartCanvas, cmdListener::jOverloadType(:CommandListener))
        AllBinary.removeAllCommands(this)
        local commandArray = AllBinary.getCustomCommands(this)
        local size::Int32 = jArrayLength(commandArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.addCommand(this, (commandArray[index + 1]))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.add(CustomGameMenuUtil, this)
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function initPostPaint(this::StartCanvas)
        nothing
        nothing
end


function mediaInit(this::StartCanvas)
        AllBinary.init(AllBinaryMediaManager, AllBinary.getInstance(EarlySoundsFactory))
        nothing
end


function itemStateChanged(this::StartCanvas, item::jOverloadType(:Item))
        AllBinary.log(ForcedLogUtil, this.commonStrings.NOT_IMPLEMENTED, this)
        nothing
end


function initMenu(this::StartCanvas)
        AllBinary.close(this)
        AllBinary.open(this)
        nothing
end


function open(this::StartCanvas)
        AllBinary.addListenerInterface(AllBinary.getInstance(BasicMotionGesturesHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.addListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getMenuInputProcessor(this))
        nothing
end


function close(this::StartCanvas)
        AllBinary.removeListener(AllBinary.getInstance(BasicMotionGesturesHandler), AllBinary.getMenuInputProcessor(this))
        AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getMenuInputProcessor(this))
        nothing
end


function getSourceId(this::StartCanvas)
        return staticGet_id(StartCanvas)
end


function keyPressed(this::StartCanvas, keyCode)
        AllBinary.keyPressedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyReleased(this::StartCanvas, keyCode)
        AllBinary.keyReleasedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyRepeated(this::StartCanvas, keyCode)
        AllBinary.keyRepeatedByDevice(this, keyCode, (0 % Int32))
        nothing
end


function keyPressedByDevice(this::StartCanvas, keyCode, deviceId)
        AllBinary.addGameKeyEvent(this, keyCode, false)
        nothing
end


function keyReleasedByDevice(this::StartCanvas, keyCode, deviceId)
        AllBinary.removeGameKeyEvent(this, keyCode, false)
        nothing
end


function keyRepeatedByDevice(this::StartCanvas, keyCode, deviceId)
        if this.isSingleKeyRepeatableProcessing
            AllBinary.addGameKeyEvent(this, keyCode, true)
        end
        nothing
end


function addGameKeyEvent(this::StartCanvas, keyCode, repeated)
        try
            local gameKey = AllBinary.getInstanceForCanvas(this.inputToGameKeyMapping, this, keyCode)
            if gameKey !== this.NONE
                local gameKeyEvent = AllBinary.getInstanceForInput(this.gameKeyEventFactory, this, gameKey)
                AllBinary.fireEvent(AllBinary.getInstance(DownGameKeyEventHandler), gameKeyEvent)
            else
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.gameInputStrings.NO_KEY), keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT)
            end
        catch e
            AllBinary.put(this.logUtil, "Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e)
        end
        nothing
end


function removeGameKeyEvent(this::StartCanvas, keyCode, repeated)
        try
            local gameKey = AllBinary.getInstanceForCanvas(this.inputToGameKeyMapping, this, keyCode)
            if gameKey !== this.NONE
                local gameKeyEvent = AllBinary.getInstanceForInput(this.gameKeyEventFactory, this, gameKey)
                AllBinary.fireEvent(AllBinary.getInstance(UpGameKeyEventHandler), gameKeyEvent)
            else
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.gameInputStrings.NO_KEY), keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT)
            end
        catch e
            AllBinary.put(this.logUtil, "Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e)
        end
        nothing
end


function pause(this::StartCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.close(this)
        AllBinary.setPaused(this, true)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function unPause(this::StartCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.open(this)
        AllBinary.setPaused(this, false)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function isPausable(this::StartCanvas)
        if AllBinary.getUsedRunnable(AllBinary.getInstance(CurrentDisplayableFactory)) == AllBinary.getInstance(NullWaitGameRunnable)
            return true
        else
            return false
        end
end


function isGameOver(this::StartCanvas)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.NOT_IMPLEMENTED), " since not a game")), this, "isGameOver")
        return false
end


function setLoadStateHashtable(this::StartCanvas, hashtable::jOverloadType(:ABHashtable))
        AllBinary.putF(this.logUtil, "Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable")
        nothing
end


function getLoadStateHashtable(this::StartCanvas)
        AllBinary.putF(this.logUtil, "Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable")
        return this.stdUtil.NULL_TABLE
end


function getCurrentStateHashtable(this::StartCanvas)
        AllBinary.putF(this.logUtil, "Trying to save the AI lol", this, "getCurrentStateHashtable")
        return this.stdUtil.NULL_TABLE
end


function setHighScoreSubmitted(this::StartCanvas, isNotUsed)
        nothing
        nothing
end


function paint(this::StartCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.paintableInterface, graphics)
        AllBinary.paintXY(this.paintedSpecialAnimationInterface, graphics, (0 % Int32), (0 % Int32))
        AllBinary.paint(this.highScoresPaintable, graphics)
        AllBinary.paint(AllBinary.getBasicGameDemoPaintable(this), graphics)
        AllBinary.paint(this.overlayPaintable, graphics)
        AllBinary.paint(this.progressPaintable, graphics)
        nothing
end


function paintThreed(this::StartCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.paintThreed(this.paintableInterface, graphics)
        AllBinary.paintThreedXYZ(this.paintedSpecialAnimationInterface, graphics, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end


function processGameOver(this::StartCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.putF(this.logUtil, "Not Implemented since not a game", this, "setGameOver")
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function demoStateChange(this::StartCanvas)
        local newState::Int32 = this.state + (1 % Int32)
        if newState > (2 % Int32)
            newState = (0 % Int32)
        elseif newState == (2 % Int32)
            if !AllBinary.isAnyHighScores(this.highScoresHelper)
                newState = (0 % Int32)
            else
                local highScores = AllBinary.getNextHighScores(this.highScoresHelper)
                if highScores === AllBinary.getInstance(NullHighScoresSingletonFactory)
                    newState = (0 % Int32)
                else
                    AllBinary.setHighScores(AllBinary.getRealHighScoresPaintable(this), highScores)
                end
            end
        end
        AllBinary.setState(this, newState)
        AllBinary.updateDemoState(this)
        nothing
end


function updateDemoState(this::StartCanvas)
        AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.createInstance(AllBinary.getInstance(SmallIntegerSingletonFactory), this.state)), this, this.SET_STATE)
        AllBinary.setState(AllBinary.getBasicGameDemoPaintable(this), this.state)
        if this.state == (0 % Int32)
            this.highScoresPaintable = AllBinary.getInstance(NullPaintable)
            this.paintedSpecialAnimationInterface = AllBinary.getSpecialAnimationInterface(this)
            AllBinary.reset(AllBinary.getSpecialAnimationInterface(this))
        elseif this.state == (1 % Int32)
            this.paintedSpecialAnimationInterface = AllBinary.getInstance(SpecialAnimation)
        elseif this.state == (2 % Int32)
            this.highScoresPaintable = AllBinary.getRealHighScoresPaintable(this)
        end
        local gameAdState = AllBinary.getCurrentInstance(this.gameAdStateFactory)
        AllBinary.processPageAdState(gameAdState)
        nothing
end


function getNextRandom(this::StartCanvas)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function createGameLayerManager(this::StartCanvas, randomValue)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function createRunnable(this::StartCanvas, randomLevel)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function createCanvas(this::StartCanvas)
        this.highScoresPaintable = AllBinary.getInstance(NullPaintable)
        local randomLevel::Int32 = AllBinary.getNextRandom(this)
        nothing
end


function start(this::StartCanvas)
        nothing
        nothing
end


function preDemoProcess(this::StartCanvas)
        AllBinary.update(this.overlayPaintable)
        nothing
end


function process(this::StartCanvas)
        AllBinary.processInputList(AllBinary.getMenuInputProcessor(this))
        AllBinary.preDemoProcess(this)
        if this.state == (0 % Int32)
            local indexedAnimationBehavior = (AllBinary.getAnimationBehavior(AllBinary.getSpecialAnimationInterface(this)))
            if indexedAnimationBehavior.loopIndex < (1 % Int32)
                AllBinary.setStartTimeTNT(this.timeDelayHelper)
            end
            local demoGameMidlet = (AllBinary.getCustomCommandListener(this))
        end
        nothing
end


function startDemoGame(this::StartCanvas)
        nothing
        nothing
end


function processGame(this::StartCanvas)
        AllBinary.run(this.gameRunnable)
        AllBinary.nextFrame(this.specialAnimationInterface)
        AllBinary.process(this)
        nothing
end


function run(this::StartCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
        try
            local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
            AllBinary.addNormalPortion(progressCanvas, (50 % Int32), "Demo Thread")
            AllBinary.setCurrentThread(this)
            AllBinary.setRunning(this, true)
            if AllBinary.isFeature(this.features, AllBinary.getInstance(MainFeatureFactory).LOAD_ONDEMAND)
                AllBinary.end_(progressCanvas)
            else
                AllBinary.addNormalPortion(progressCanvas, (50 % Int32), "Demo Thread Running")
            end
            AllBinary.initOnRun(this.fullScreenUtil, this, AllBinary.getCustomCommandListener(this))
            AllBinary.initMenu(this)
            AllBinary.initPostPaint(this)
            AllBinary.updateDemoState(this)
            if AllBinary.isDefault(this.features, this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
                AllBinary.onResume(AllBinary.getInstance(OpenGLThreadUtil))
            end
            if AllBinary.isDefault(this.features, this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || AllBinary.isHTML(J2MEUtil)
                nothing
            else
                while AllBinary.isRunning(this)
                    AllBinary.setStartTimeTNT(this.loopTimeHelper)
                    AllBinary.processGame(this)
                    AllBinary.processLoopSleep(this)
                end
                AllBinary.end_(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
        end
        AllBinary.putF(this.logUtil, this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
        nothing
end


function setRunning(this::StartCanvas, running)
        jSuperInvoke(AllBinary.setRunning, RunnableCanvas, this, running)
        try
            if (AllBinary.isDefault(this.features, this.openGLFeatureFactory.OPENGL) || AllBinary.isHTML(J2MEUtil)) && !running
                local currentDisplayableFactory = AllBinary.getInstance(CurrentDisplayableFactory)
                AllBinary.clearRunnable(currentDisplayableFactory)
                AllBinary.end_(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e)
        end
        nothing
end


function end_(this::StartCanvas)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.add(this.baseGameStatistics, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), staticGet_BOT_GAME_STATS(StartCanvas)), AllBinary.toString(this.baseGameStatistics)), AllBinary.getInstance(CommonSeps).NEW_LINE)))
        AllBinary.init(this.baseGameStatistics)
        if AllBinary.isFeature(this.features, AllBinary.getInstance(MainFeatureFactory).LOAD_ONDEMAND)
            AllBinary.start(progressCanvas)
        end
        AllBinary.putF(this.logUtil, "Demo End", this, this.commonStrings.RUN)
        AllBinary.close(this)
        AllBinary.removeListener(AllBinary.getInstance(DisplayChangeEventHandler), this)
        nothing
end


function setGameState(this::StartCanvas, gameState::jOverloadType(:GameState))
        nothing
        nothing
end


function getGameState(this::StartCanvas)
        return this.gameStateFactory.PLAYING_GAME_STATE
end


function getState(this::StartCanvas)
        return this.state
end


function setState(this::StartCanvas, state)
        this.state = state
        nothing
end


function isHighScoreSubmitted(this::StartCanvas)
        AllBinary.putF(this.logUtil, "Wow the AI got a high score!", this, "isHighScoreSubmitted")
        return false
end


function getRealHighScoresPaintable(this::StartCanvas)
        return this.realHighScoresPaintable
end


function setSpecialAnimationInterface(this::StartCanvas, specialAnimationInterface::jOverloadType(:SpecialAnimation))
        AllBinary.setFrame(specialAnimationInterface, (0 % Int32))
        this.specialAnimationInterface = specialAnimationInterface
        nothing
end


function getSpecialAnimationInterface(this::StartCanvas)
        return this.specialAnimationInterface
end


function setPaintableInterface(this::StartCanvas, paintableInterface::jOverloadType(:PaintableInterface))
        this.paintableInterface = paintableInterface
        nothing
end


function getPaintableInterface(this::StartCanvas)
        return this.paintableInterface
end


function setDefaultPaintableInterface(this::StartCanvas, defaultPaintableInterface::jOverloadType(:Paintable))
        this.defaultPaintableInterface = defaultPaintableInterface
        nothing
end


function getDefaultPaintableInterface(this::StartCanvas)
        return this.defaultPaintableInterface
end


function getHighScoresFactoryInterface(this::StartCanvas)
        return this.highScoresFactoryInterface
end


function setMenuInputProcessor(this::StartCanvas, menuInputProcessor::jOverloadType(:BasicMenuInputProcessor))
        this.menuInputProcessor = menuInputProcessor
        nothing
end


function getMenuInputProcessor(this::StartCanvas)
        return this.menuInputProcessor
end


function getMenuForm(this::StartCanvas)
        return this.menuForm
end


function setMenuForm(this::StartCanvas, menuForm::jOverloadType(:ScrollSelectionForm))
        this.menuForm = menuForm
        nothing
end


function isInitialized(this::StartCanvas)
        return this.initialized
end


function getOverlayPaintable(this::StartCanvas)
        return this.overlayPaintable
end


function setBasicGameDemoPaintable(this::StartCanvas, basicGameDemoPaintable::jOverloadType(:StatePaintable))
        this.basicGameDemoPaintable = basicGameDemoPaintable
        nothing
end


function getBasicGameDemoPaintable(this::StartCanvas)
        return this.basicGameDemoPaintable
end


function setTempWait(this::StartCanvas, tempWait)
        this.tempWait = tempWait
        nothing
end


function getTempWait(this::StartCanvas)
        return this.tempWait
end


function isSingleThread(this::StartCanvas)
        return AllBinary.isAnyThreed(AllBinary.getInstance(OpenGLFeatureUtil)) || staticGet_isSWT(SWTUtil)
end


function isRunningInAnotherThread(this::StartCanvas)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isDefault(features, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
            return true
        else
            return AllBinary.isRunning(this)
        end
end


function getGameInitializationInterfaceFactoryInterface(this::StartCanvas)
        return this.gameInitializationInterfaceFactoryInterface
end


function getTitle(this::StartCanvas)
        return jSuperInvoke(AllBinary.getTitle, RunnableCanvas, this)
end


function isPaused(this::StartCanvas)
        return jSuperInvoke(AllBinary.isPaused, RunnableCanvas, this)
end


function getType(this::StartCanvas)
        return jSuperInvoke(AllBinary.getType, RunnableCanvas, this)
end

