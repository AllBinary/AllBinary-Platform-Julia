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

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectionGameInputProcessor <: JObject
    logUtil::Any
    gameCanvas::Any
    preGameSelectorPaintable::Any
    inputTimeHelper::Any
    nextGameState::Any
    playerGameInput::Any
    lockedIndex::Int32
    abRunnable::Any
    PreGameSelectionGameInputProcessor() = new()
end


function initFieldsPreGameSelectionGameInputProcessor(this::PreGameSelectionGameInputProcessor)
    this.logUtil = nothing
    this.gameCanvas = nothing
    this.preGameSelectorPaintable = nothing
    this.inputTimeHelper = nothing
    this.nextGameState = nothing
    this.playerGameInput = nothing
    this.lockedIndex = Int32(0)
    this.abRunnable = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    this.inputTimeHelper = newTimeDelayHelper(Int32(650))
    
    
    
    this.abRunnable = newPreGameSelectionRunnable(this)
    nothing
end


function initPreGameSelectionGameInputProcessor(this::PreGameSelectionGameInputProcessor, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)
        initProcessor(this)
        initFieldsPreGameSelectionGameInputProcessor(this)
        this.gameCanvas = gameCanvas
        this.preGameSelectorPaintable = preGameSelectorPaintable
        this.nextGameState = nextGameState
        this.playerGameInput = newGameInputProcessorComposite("Pre Game Selection", this)
        this.lockedIndex = lockedIndex
        nothing
end

function newPreGameSelectionGameInputProcessor(gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)
    this = PreGameSelectionGameInputProcessor()
    initPreGameSelectionGameInputProcessor(this, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex)
    this
end


function process(this::PreGameSelectionGameInputProcessor)
        AllBinary.update(AllBinary.getPlayerGameInput(this))
        nothing
end


function onInput(this::PreGameSelectionGameInputProcessor, list)
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            local anyType = AllBinary.get(list, index)
            local key::Int32 = AllBinary.getKey(GameKeyEventUtil, anyType)
            if key == staticGet_LEFT(Canvas) || key == staticGet_RIGHT(Canvas) || key == staticGet_UP(Canvas) || key == staticGet_DOWN(Canvas)
                if AllBinary.isTimeTNT(this.inputTimeHelper)
                    AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                    AllBinary.processInputKey(AllBinary.getPreGameSelectionForm(AllBinary.getPreGameSelectorPaintable(this)), key)
                    break
                end
            elseif key == staticGet_KEY_NUM0(Canvas)
                local selectedIndex::Int32 = AllBinary.getSelectedIndex(AllBinary.getPreGameSelectionForm(this.preGameSelectorPaintable))
                if selectedIndex < this.lockedIndex || !AllBinary.isLocked(AllBinary.getInstance(LockedUtil))
                    if !AllBinary.isRunning(this.abRunnable)
                        AllBinary.setRunning(this.abRunnable, true)
                        AllBinary.processThread(AllBinary.getInstance(ThreadObjectUtil), this.abRunnable)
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
        return this.preGameSelectorPaintable
end


function processInput(this::PreGameSelectionGameInputProcessor, layerManager)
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
        return this.playerGameInput
end

# extends ABRunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectionRunnable <: JObject
    inputProcessor::Any
    PreGameSelectionRunnable() = new()
end


function initFieldsPreGameSelectionRunnable(this::PreGameSelectionRunnable)
    this.inputProcessor = nothing
        
    nothing
end
    

function initPreGameSelectionRunnable(this::PreGameSelectionRunnable, inputProcessor)
        initABRunnable(this)
        initFieldsPreGameSelectionRunnable(this)
            this.inputProcessor = inputProcessor
        nothing
end

function newPreGameSelectionRunnable(inputProcessor)
    this = PreGameSelectionRunnable()
    initPreGameSelectionRunnable(this, inputProcessor)
    this
end
    

function run(this::PreGameSelectionRunnable)
            try
                AllBinary.setRunning(this, true)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                AllBinary.setGameState(this.inputProcessor.gameCanvas, this.inputProcessor.nextGameState)
                AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getPlayerGameInput(this.inputProcessor))
                AllBinary.setRunning(this, false)
            catch e
                AllBinary.setRunning(this, false)
                local logUtil = AllBinary.getInstance(LogUtil)
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            end
        nothing
end

