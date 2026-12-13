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
# package org.allbinary.game.input
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
# java-import org.allbinary.logic.system.security.licensing.LockedUtil
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable
# java-import org.allbinary.game.input.event.GameKeyEventHandler
# java-import org.allbinary.game.input.event.GameKeyEventUtil
# java-import org.allbinary.game.state.GameState
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SelectSound
# java-import org.allbinary.thread.ABRunnable
# java-import org.allbinary.thread.ThreadObjectUtil
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces PreGameSelectionGameInputProcessor GameInputProcessorInterface PlayerGameInputCompositeInterface

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectionGameInputProcessor <: JObject
    logUtil::Any
    gameCanvas_pPreGameSelectionGameInputProcessor::Any
    preGameSelectorPaintable_pPreGameSelectionGameInputProcessor::Any
    inputTimeHelper_pPreGameSelectionGameInputProcessor::Any
    nextGameState_pPreGameSelectionGameInputProcessor::Any
    playerGameInput_pPreGameSelectionGameInputProcessor::Any
    lockedIndex_pPreGameSelectionGameInputProcessor::Int32
    abRunnable_pPreGameSelectionGameInputProcessor::Any
    PreGameSelectionGameInputProcessor() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), nothing)
end


function initFieldsPreGameSelectionGameInputProcessor(this::PreGameSelectionGameInputProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    this.inputTimeHelper_pPreGameSelectionGameInputProcessor = AllBinary.newTimeDelayHelper((650 % Int32))
    
    
    
    this.abRunnable_pPreGameSelectionGameInputProcessor = jNewInner(jEnclosing(this, PreGameSelectionGameInputProcessor), AllBinary.newPreGameSelectionRunnable, this)
    nothing
end


function initPreGameSelectionGameInputProcessor(this::PreGameSelectionGameInputProcessor, gameCanvas::jOverloadType(:AllBinaryGameCanvas), preGameSelectorPaintable::jOverloadType(:PreGameSelectorPaintable), nextGameState::jOverloadType(:GameState), lockedIndex)
        jInitBase(:Processor, this)
        initFieldsPreGameSelectionGameInputProcessor(this)
        this.gameCanvas_pPreGameSelectionGameInputProcessor = gameCanvas
        this.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor = preGameSelectorPaintable
        this.nextGameState_pPreGameSelectionGameInputProcessor = nextGameState
        this.playerGameInput_pPreGameSelectionGameInputProcessor = AllBinary.newGameInputProcessorComposite("Pre Game Selection", this)
        this.lockedIndex_pPreGameSelectionGameInputProcessor = lockedIndex
        nothing
end

function newPreGameSelectionGameInputProcessor(gameCanvas::jOverloadType(:AllBinaryGameCanvas), preGameSelectorPaintable::jOverloadType(:PreGameSelectorPaintable), nextGameState::jOverloadType(:GameState), lockedIndex)
    initializeJavaClass(PreGameSelectionGameInputProcessor)
    this = PreGameSelectionGameInputProcessor()
    initPreGameSelectionGameInputProcessor(this, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)
    this
end


function process(this::PreGameSelectionGameInputProcessor)
        AllBinary.update(AllBinary.getPlayerGameInput(this))
        nothing
end


function onInput(this::PreGameSelectionGameInputProcessor, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = AllBinary.get(list, index)
            local key::Int32 = AllBinary.getKey(GameKeyEventUtil, anyType)
            if key == staticGet_LEFT(Canvas) || key == staticGet_RIGHT(Canvas) || key == staticGet_UP(Canvas) || key == staticGet_DOWN(Canvas)
                if AllBinary.isTimeTNT(this.inputTimeHelper_pPreGameSelectionGameInputProcessor)
                    AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                    AllBinary.processInputKey(AllBinary.getPreGameSelectionForm(AllBinary.getPreGameSelectorPaintable(this)), key)
                    break
                end
            elseif key == staticGet_KEY_NUM0(Canvas)
                local selectedIndex::Int32 = AllBinary.getSelectedIndex(AllBinary.getPreGameSelectionForm(this.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor))
                if selectedIndex < this.lockedIndex_pPreGameSelectionGameInputProcessor || !AllBinary.isLocked(AllBinary.getInstance(LockedUtil))
                    if !AllBinary.isRunning(this.abRunnable_pPreGameSelectionGameInputProcessor)
                        AllBinary.setRunning(this.abRunnable_pPreGameSelectionGameInputProcessor, true)
                        AllBinary.processThread(AllBinary.getInstance(ThreadObjectUtil), this.abRunnable_pPreGameSelectionGameInputProcessor)
                    end
                    break
                else
                    AllBinary.fire(AllBinary.getInstance(LockedFeatureNotificationUtil))
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(list)
        nothing
end


function getPreGameSelectorPaintable(this::PreGameSelectionGameInputProcessor)
        return this.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor
end


function processInput(this::PreGameSelectionGameInputProcessor, layerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end


function initInputProcessors(this::PreGameSelectionGameInputProcessor)
        nothing
        nothing
end


function getName(this::PreGameSelectionGameInputProcessor)
        return AllBinary.toString(this)
end


function getPlayerGameInput(this::PreGameSelectionGameInputProcessor)
        return this.playerGameInput_pPreGameSelectionGameInputProcessor
end

# extends ABRunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectionRunnable <: JObject
    inputProcessor_pPreGameSelectionRunnable::Any
    jOuter::Any
    PreGameSelectionRunnable() = new(nothing, jCurrentOuter())
end


function initFieldsPreGameSelectionRunnable(this::PreGameSelectionRunnable)
        
    nothing
end
    

function initPreGameSelectionRunnable(this::PreGameSelectionRunnable, inputProcessor::jOverloadType(:PreGameSelectionGameInputProcessor))
        jInitBase(:ABRunnable, this)
        initFieldsPreGameSelectionRunnable(this)
            this.inputProcessor_pPreGameSelectionRunnable = inputProcessor
        nothing
end

function newPreGameSelectionRunnable(inputProcessor::jOverloadType(:PreGameSelectionGameInputProcessor))
    initializeJavaClass(PreGameSelectionRunnable)
    this = PreGameSelectionRunnable()
    initPreGameSelectionRunnable(this, inputProcessor)
    this
end
    

function run(this::PreGameSelectionRunnable)
            try
                AllBinary.setRunning(this, true)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                AllBinary.setGameState(this.inputProcessor_pPreGameSelectionRunnable.gameCanvas, this.inputProcessor_pPreGameSelectionRunnable.nextGameState)
                AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getPlayerGameInput(this.inputProcessor_pPreGameSelectionRunnable))
                AllBinary.setRunning(this, false)
            catch e
                AllBinary.setRunning(this, false)
                local logUtil = AllBinary.getInstance(LogUtil)
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            end
        nothing
end

