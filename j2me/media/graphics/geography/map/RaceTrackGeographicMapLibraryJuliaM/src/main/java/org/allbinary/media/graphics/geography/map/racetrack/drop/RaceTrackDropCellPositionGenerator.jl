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

# extends BaseDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackDropCellPositionGenerator <: JObject
    list::Any
    timeDelayHelper::Any
    STRAIGHTAWAY::Int32
    raceTrackGeographicMap::Any
    raceTrackGeographicMapCellTypeFactory::Any
    basicArrayListUtil::Any
    RaceTrackDropCellPositionGenerator() = new()
end


function initFieldsRaceTrackDropCellPositionGenerator(this::RaceTrackDropCellPositionGenerator)
    this.list = nothing
    this.timeDelayHelper = nothing
    this.STRAIGHTAWAY = Int32(0)
    this.raceTrackGeographicMap = nothing
    this.raceTrackGeographicMapCellTypeFactory = nothing
    this.basicArrayListUtil = nothing
    this.list = newBasicArrayListD()
    
    this.STRAIGHTAWAY = Int32(4)
    this.raceTrackGeographicMap = staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP(NullRaceTrackGeographicMap)
    this.raceTrackGeographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    nothing
end


function initRaceTrackDropCellPositionGenerator(this::RaceTrackDropCellPositionGenerator)
        initBaseDropCellPositionGenerator(this)
        initFieldsRaceTrackDropCellPositionGenerator(this)
        this.timeDelayHelper = newTimeDelayHelper(Int32(10000))
        nothing
end

function newRaceTrackDropCellPositionGenerator()
    this = RaceTrackDropCellPositionGenerator()
    initRaceTrackDropCellPositionGenerator(this)
    this
end


function init(this::RaceTrackDropCellPositionGenerator)
        AllBinary.clear(this.list)
        nothing
end


function isDropAllowedAt(this::RaceTrackDropCellPositionGenerator, geographicMapCellPosition)
        local raceTrackGeographicMapCellType = (AllBinary.getCellTypeAt(this.raceTrackGeographicMap, geographicMapCellPosition))
        local raceTrackGeographicMapCellTypeFactory = (this.raceTrackGeographicMapCellTypeFactory)
        if raceTrackGeographicMapCellType === raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType === raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
            return true
        end
        return false
end


function update(this::RaceTrackDropCellPositionGenerator, allBinaryGameLayerManager, geographicMapInterface)
        AllBinary.init(this)
        local baseRaceTrackGeographicMap = (geographicMapInterface)
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap
        this.raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(baseRaceTrackGeographicMap))
        local roadGeographicMapCellHistory = AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory)
        local trackedList = AllBinary.getTracked(roadGeographicMapCellHistory)
        local geographicMapCellPosition = nothing
        local lastIndex::Int32 = AllBinary.size(trackedList) - Int32(1)
        local total::Int32 = Int32(0)
        local ahead::Int32 = Int32(0)
        let
            local index::Int32 = lastIndex
            while index > Int32(0)
            try
            geographicMapCellPosition = (AllBinary.get(trackedList, index))
            total = Int32(0)
            ahead = index
            while AllBinary.isDropAllowedAt(this, (AllBinary.get(trackedList, ahead)))
                total += Int32(1)
                if total > this.STRAIGHTAWAY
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
            index = size - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.drop(this, allBinaryGameLayerManager, index)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function processTick(this::RaceTrackDropCellPositionGenerator, allBinaryLayerManager)
        if AllBinary.isTime(this.timeDelayHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            local index::Int32 = AllBinary.getRandomIndex(this.basicArrayListUtil, this.list)
            AllBinary.drop(this, allBinaryLayerManager, index)
        end
        nothing
end


function drop(this::RaceTrackDropCellPositionGenerator, allBinaryLayerManager, index)
        throw(jNewException("Exception", AllBinary.getInstance(CommonStrings).NOT_IMPLEMENTED))
        nothing
end

