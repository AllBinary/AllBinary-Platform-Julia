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
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SelectSound
# java-import org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
# java-import org.allbinary.thread.ABRunnable
# java-import org.allbinary.thread.ThreadObjectUtil
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces MapSelectionGameInputProcessor GameInputProcessorInterface PlayerGameInputCompositeInterface

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MapSelectionGameInputProcessor <: JObject
    logUtil::Any
    gameCanvas_pMapSelectionGameInputProcessor::Any
    raceTrackGeographicMapInterfaceFactoryInterface_pMapSelectionGameInputProcessor::Any
    preGameSelectorPaintable_pMapSelectionGameInputProcessor::Any
    inputTimeHelper_pMapSelectionGameInputProcessor::Any
    playerGameInput_pMapSelectionGameInputProcessor::Any
    lockedIndex_pMapSelectionGameInputProcessor::Int32
    abRunnable_pMapSelectionGameInputProcessor::Any
    MapSelectionGameInputProcessor() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), nothing)
end


function initFieldsMapSelectionGameInputProcessor(this::MapSelectionGameInputProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    this.inputTimeHelper_pMapSelectionGameInputProcessor = AllBinary.newTimeDelayHelper((650 % Int32))
    
    
    this.abRunnable_pMapSelectionGameInputProcessor = jNewInner(jEnclosing(this, MapSelectionGameInputProcessor), AllBinary.newMapSelectionRunnable, this)
    nothing
end


function initMapSelectionGameInputProcessor(this::MapSelectionGameInputProcessor, gameCanvas::jOverloadType(:AllBinaryGameCanvas), raceTrackGeographicMapInterfaceFactoryInterface::jOverloadType(:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), mapSelectorPaintable::jOverloadType(:PreGameSelectorPaintable), lockedIndex)
        jInitBase(:Processor, this)
        initFieldsMapSelectionGameInputProcessor(this)
        this.gameCanvas_pMapSelectionGameInputProcessor = gameCanvas
        this.raceTrackGeographicMapInterfaceFactoryInterface_pMapSelectionGameInputProcessor = raceTrackGeographicMapInterfaceFactoryInterface
        this.preGameSelectorPaintable_pMapSelectionGameInputProcessor = mapSelectorPaintable
        this.playerGameInput_pMapSelectionGameInputProcessor = AllBinary.newGameInputProcessorComposite("Map Selection", this)
        this.lockedIndex_pMapSelectionGameInputProcessor = lockedIndex
        nothing
end

function newMapSelectionGameInputProcessor(gameCanvas::jOverloadType(:AllBinaryGameCanvas), raceTrackGeographicMapInterfaceFactoryInterface::jOverloadType(:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface), mapSelectorPaintable::jOverloadType(:PreGameSelectorPaintable), lockedIndex)
    initializeJavaClass(MapSelectionGameInputProcessor)
    this = MapSelectionGameInputProcessor()
    initMapSelectionGameInputProcessor(this, gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex)
    this
end


function process(this::MapSelectionGameInputProcessor)
        AllBinary.update(AllBinary.getPlayerGameInput(this))
        nothing
end


function onInput(this::MapSelectionGameInputProcessor, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = AllBinary.get(list, index)
            local key::Int32 = AllBinary.getKey(GameKeyEventUtil, anyType)
            if key == staticGet_LEFT(Canvas) || key == staticGet_RIGHT(Canvas) || key == staticGet_UP(Canvas) || key == staticGet_DOWN(Canvas)
                if AllBinary.isTimeTNT(this.inputTimeHelper_pMapSelectionGameInputProcessor)
                    AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                    AllBinary.processInputKey(AllBinary.getPreGameSelectionForm(this.preGameSelectorPaintable_pMapSelectionGameInputProcessor), key)
                    break
                end
            elseif key == staticGet_KEY_NUM0(Canvas)
                local selectedIndex::Int32 = AllBinary.getSelectedIndex(AllBinary.getPreGameSelectionForm(this.preGameSelectorPaintable_pMapSelectionGameInputProcessor))
                if selectedIndex < this.lockedIndex_pMapSelectionGameInputProcessor || !AllBinary.isLocked(AllBinary.getInstance(LockedUtil))
                    if !AllBinary.isRunning(this.abRunnable_pMapSelectionGameInputProcessor)
                        AllBinary.setRunning(this.abRunnable_pMapSelectionGameInputProcessor, true)
                        AllBinary.processThread(AllBinary.getInstance(ThreadObjectUtil), this.abRunnable_pMapSelectionGameInputProcessor)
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


function processInput(this::MapSelectionGameInputProcessor, layerManager::jOverloadType(:AllBinaryLayerManager))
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
        return this.playerGameInput_pMapSelectionGameInputProcessor
end

# extends ABRunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MapSelectionRunnable <: JObject
    inputProcessor_pMapSelectionRunnable::Any
    jOuter::Any
    MapSelectionRunnable() = new(nothing, jCurrentOuter())
end


function initFieldsMapSelectionRunnable(this::MapSelectionRunnable)
        
    nothing
end
    

function initMapSelectionRunnable(this::MapSelectionRunnable, inputProcessor::jOverloadType(:MapSelectionGameInputProcessor))
        jInitBase(:ABRunnable, this)
        initFieldsMapSelectionRunnable(this)
            this.inputProcessor_pMapSelectionRunnable = inputProcessor
        nothing
end

function newMapSelectionRunnable(inputProcessor::jOverloadType(:MapSelectionGameInputProcessor))
    initializeJavaClass(MapSelectionRunnable)
    this = MapSelectionRunnable()
    initMapSelectionRunnable(this, inputProcessor)
    this
end
    

function run(this::MapSelectionRunnable)
            try
                AllBinary.setRunning(this, true)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                local track::Int32 = jAdd(AllBinary.getSelectedIndex(AllBinary.getPreGameSelectionForm(this.inputProcessor_pMapSelectionRunnable.preGameSelectorPaintable)), (1 % Int32))
                local wave::Int32 = AllBinary.getFirstWaveWithTrack(this.inputProcessor_pMapSelectionRunnable.raceTrackGeographicMapInterfaceFactoryInterface, track)
                AllBinary.setCurrentLevel(AllBinary.getGameInfo(AllBinary.getLayerManager(this.inputProcessor_pMapSelectionRunnable.gameCanvas)), wave)
                AllBinary.buildGameInit(this.inputProcessor_pMapSelectionRunnable.gameCanvas, false)
                AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), AllBinary.getPlayerGameInput(this.inputProcessor_pMapSelectionRunnable))
                AllBinary.setRunning(this, false)
            catch e
                AllBinary.setRunning(this, false)
                local logUtil = AllBinary.getInstance(LogUtil)
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            end
        nothing
end

