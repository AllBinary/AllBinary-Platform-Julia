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
mutable struct MapSelectionGameInputProcessor <: JObject
    logUtil::Any
    gameCanvas::Any
    raceTrackGeographicMapInterfaceFactoryInterface::Any
    preGameSelectorPaintable::Any
    inputTimeHelper::Any
    playerGameInput::Any
    lockedIndex::Int32
    abRunnable::Any
    MapSelectionGameInputProcessor() = new()
end


function initFieldsMapSelectionGameInputProcessor(this::MapSelectionGameInputProcessor)
    this.logUtil = nothing
    this.gameCanvas = nothing
    this.raceTrackGeographicMapInterfaceFactoryInterface = nothing
    this.preGameSelectorPaintable = nothing
    this.inputTimeHelper = nothing
    this.playerGameInput = nothing
    this.lockedIndex = Int32(0)
    this.abRunnable = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    this.inputTimeHelper = newTimeDelayHelper(Int32(650))
    
    
    this.abRunnable = newMapSelectionRunnable(this)
    nothing
end


function initMapSelectionGameInputProcessor(this::MapSelectionGameInputProcessor, gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)
        initProcessor(this)
        initFieldsMapSelectionGameInputProcessor(this)
        this.gameCanvas = gameCanvas
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface
        this.preGameSelectorPaintable = mapSelectorPaintable
        this.playerGameInput = newGameInputProcessorComposite("Map Selection", this)
        this.lockedIndex = lockedIndex
        nothing
end

function newMapSelectionGameInputProcessor(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)
    this = MapSelectionGameInputProcessor()
    initMapSelectionGameInputProcessor(this, gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)
    this
end


function process(this::MapSelectionGameInputProcessor)
        AllBinary.update(AllBinary.getPlayerGameInput(this))
        nothing
end


function onInput(this::MapSelectionGameInputProcessor, list)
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
                    AllBinary.processInputKey(AllBinary.getPreGameSelectionForm(this.preGameSelectorPaintable), key)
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
            AllBinary.clear(list)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function processInput(this::MapSelectionGameInputProcessor, layerManager)
        nothing
        nothing
end


function initInputProcessors(this::MapSelectionGameInputProcessor)
        nothing
        nothing
end


function getName(this::MapSelectionGameInputProcessor)
        return AllBinary.toString(this)
end


function getPlayerGameInput(this::MapSelectionGameInputProcessor)
        return this.playerGameInput
end

# extends ABRunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MapSelectionRunnable <: JObject
    inputProcessor::Any
    MapSelectionRunnable() = new()
end


function initFieldsMapSelectionRunnable(this::MapSelectionRunnable)
    this.inputProcessor = nothing
        
    nothing
end
    

function initMapSelectionRunnable(this::MapSelectionRunnable, inputProcessor)
        initABRunnable(this)
        initFieldsMapSelectionRunnable(this)
            this.inputProcessor = inputProcessor
        nothing
end

function newMapSelectionRunnable(inputProcessor)
    this = MapSelectionRunnable()
    initMapSelectionRunnable(this, inputProcessor)
    this
end
    

function run(this::MapSelectionRunnable)
            try
                AllBinary.setRunning(this, true)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                local track::Int32 = AllBinary.getSelectedIndex(AllBinary.getPreGameSelectionForm(this.inputProcessor.preGameSelectorPaintable)) + Int32(1)
                local wave::Int32 = AllBinary.getFirstWaveWithTrack(this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface, track)
                AllBinary.setCurrentLevel(AllBinary.getGameInfo(AllBinary.getLayerManager(this.inputProcessor.gameCanvas)), wave)
                AllBinary.buildGameInit(this.inputProcessor.gameCanvas, false)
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

