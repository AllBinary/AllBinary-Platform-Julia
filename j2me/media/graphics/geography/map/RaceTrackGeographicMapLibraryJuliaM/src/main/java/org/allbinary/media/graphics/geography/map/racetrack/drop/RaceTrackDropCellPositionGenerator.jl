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
# package org.allbinary.media.graphics.geography.map.racetrack.drop
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
# java-import org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator
# java-import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends BaseDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackDropCellPositionGenerator <: JObject
    list::Any
    timeDelayHelper_pRaceTrackDropCellPositionGenerator::Any
    STRAIGHTAWAY_pRaceTrackDropCellPositionGenerator::Int32
    raceTrackGeographicMap::Any
    raceTrackGeographicMapCellTypeFactory::Any
    basicArrayListUtil_pRaceTrackDropCellPositionGenerator::Any
    RaceTrackDropCellPositionGenerator() = new(nothing, nothing, Int32(0), nothing, nothing, nothing)
end


function initFieldsRaceTrackDropCellPositionGenerator(this::RaceTrackDropCellPositionGenerator)
    this.list = AllBinary.newBasicArrayListD()
    
    this.STRAIGHTAWAY_pRaceTrackDropCellPositionGenerator = (4 % Int32)
    this.raceTrackGeographicMap = staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP(NullRaceTrackGeographicMap)
    this.raceTrackGeographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
    this.basicArrayListUtil_pRaceTrackDropCellPositionGenerator = AllBinary.getInstance(BasicArrayListUtil)
    nothing
end


function initRaceTrackDropCellPositionGenerator(this::RaceTrackDropCellPositionGenerator)
        jInitBase(:BaseDropCellPositionGenerator, this)
        initFieldsRaceTrackDropCellPositionGenerator(this)
        this.timeDelayHelper_pRaceTrackDropCellPositionGenerator = AllBinary.newTimeDelayHelper((10000 % Int32))
        nothing
end

function newRaceTrackDropCellPositionGenerator()
    initializeJavaClass(RaceTrackDropCellPositionGenerator)
    this = RaceTrackDropCellPositionGenerator()
    initRaceTrackDropCellPositionGenerator(this)
    this
end


function init(this::RaceTrackDropCellPositionGenerator)
        AllBinary.clear(this.list)
        nothing
end


function isDropAllowedAt(this::RaceTrackDropCellPositionGenerator, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local raceTrackGeographicMapCellType = (AllBinary.getCellTypeAt(this.raceTrackGeographicMap, geographicMapCellPosition))
        local raceTrackGeographicMapCellTypeFactory = (this.raceTrackGeographicMapCellTypeFactory)
        if raceTrackGeographicMapCellType === raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType === raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
            return true
        end
        return false
end


function update(this::RaceTrackDropCellPositionGenerator, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        AllBinary.init(this)
        local baseRaceTrackGeographicMap = (geographicMapInterface)
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap
        this.raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(baseRaceTrackGeographicMap))
        local roadGeographicMapCellHistory = AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory)
        local trackedList = AllBinary.getTracked(roadGeographicMapCellHistory)
        local geographicMapCellPosition = nothing
        local lastIndex::Int32 = AllBinary.size(trackedList) - (1 % Int32)
        local total::Int32 = Int32(0)
        local ahead::Int32 = Int32(0)
        let
            local index::Int32 = lastIndex
            while index > (0 % Int32)
            try
            geographicMapCellPosition = (AllBinary.get(trackedList, index))
            total = (0 % Int32)
            ahead = index
            while AllBinary.isDropAllowedAt(this, (AllBinary.get(trackedList, ahead)))
                total += Int32(1)
                if total > this.STRAIGHTAWAY_pRaceTrackDropCellPositionGenerator
                    AllBinary.add(this.list, geographicMapCellPosition)
                    break
                end
                ahead += Int32(1)
                if ahead > lastIndex
                    break
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        local size::Int32 = AllBinary.size(this.list)
        let
            index = size - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.drop(this, allBinaryGameLayerManager, index)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function processTick(this::RaceTrackDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if AllBinary.isTime(this.timeDelayHelper_pRaceTrackDropCellPositionGenerator, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            local index::Int32 = AllBinary.getRandomIndex(this.basicArrayListUtil_pRaceTrackDropCellPositionGenerator, this.list)
            AllBinary.drop(this, allBinaryLayerManager, index)
        end
        nothing
end


function drop(this::RaceTrackDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), index)
        throw(jNewException("Exception", AllBinary.getInstance(CommonStrings).NOT_IMPLEMENTED))
        nothing
end

