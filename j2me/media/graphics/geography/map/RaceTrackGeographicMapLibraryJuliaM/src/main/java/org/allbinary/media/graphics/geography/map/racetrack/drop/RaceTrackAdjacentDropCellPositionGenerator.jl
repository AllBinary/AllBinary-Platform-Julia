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

# extends RaceTrackDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackAdjacentDropCellPositionGenerator <: JObject
    layerCoveringCellPositionsUtil::Any
    groupCommonFactory::Any
    surroundingCellPositions::Any
    hashtable::Any
    geographicMapDirectionUtil::Any
    RaceTrackAdjacentDropCellPositionGenerator() = new()
end

const RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue = Ref{Any}(nothing)
const RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{RaceTrackAdjacentDropCellPositionGenerator})
    if !RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[]
        RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[] = true
        RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[] = newRaceTrackAdjacentDropCellPositionGenerator()
    end
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{RaceTrackAdjacentDropCellPositionGenerator}, value)
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[] = true
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[] = value
end

function initFieldsRaceTrackAdjacentDropCellPositionGenerator(this::RaceTrackAdjacentDropCellPositionGenerator)
    this.layerCoveringCellPositionsUtil = nothing
    this.groupCommonFactory = nothing
    this.surroundingCellPositions = nothing
    this.hashtable = nothing
    this.geographicMapDirectionUtil = nothing
    this.layerCoveringCellPositionsUtil = AllBinary.getInstance(LayerCoveringCellPositionsUtil)
    this.groupCommonFactory = AllBinary.getInstance(GroupCommonFactory)
    this.surroundingCellPositions = jNewArray(Any, Int32(4), nothing)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.geographicMapDirectionUtil = AllBinary.getInstance(GeographicMapDirectionUtil)
    nothing
end


function getInstance(::Type{RaceTrackAdjacentDropCellPositionGenerator})
        return staticGet_SINGLETON(RaceTrackAdjacentDropCellPositionGenerator)
end


function initRaceTrackAdjacentDropCellPositionGenerator(this::RaceTrackAdjacentDropCellPositionGenerator)
        initRaceTrackDropCellPositionGenerator(this)
        initFieldsRaceTrackAdjacentDropCellPositionGenerator(this)
        nothing
        nothing
end

function newRaceTrackAdjacentDropCellPositionGenerator()
    this = RaceTrackAdjacentDropCellPositionGenerator()
    initRaceTrackAdjacentDropCellPositionGenerator(this)
    this
end


function getFirstNonRoadAdjacentCellPosition(this::RaceTrackAdjacentDropCellPositionGenerator, column, row)
        local nonRoadGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.raceTrackGeographicMap)
        this.surroundingCellPositions[Int32(0) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column, row - Int32(1))
        this.surroundingCellPositions[Int32(1) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column, row + Int32(1))
        this.surroundingCellPositions[Int32(2) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column - Int32(1), row)
        this.surroundingCellPositions[Int32(3) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column + Int32(1), row)
        local baseRaceTrackGeographicMap = (this.raceTrackGeographicMap)
        local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(baseRaceTrackGeographicMap))
        local geographicMapCellPosition = nothing
        local raceTrackGeographicMapCellType = nothing
        let
            local index::Int32 = jArrayLength(this.surroundingCellPositions)
            while (index -= Int32(1)) >= Int32(0)
            try
            geographicMapCellPosition = this.surroundingCellPositions[index + 1]
            raceTrackGeographicMapCellType = (AllBinary.getCellTypeAt(this.raceTrackGeographicMap, geographicMapCellPosition))
            if !AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, raceTrackGeographicMapCellType)
                nonRoadGeographicMapCellPosition = geographicMapCellPosition
                break
            end
            finally
            end
            end
        end
        return nonRoadGeographicMapCellPosition
end


function update(this::RaceTrackAdjacentDropCellPositionGenerator, allBinaryGameLayerManager, geographicMapInterface)
        AllBinary.put(this.hashtable, staticGet_ID(AllBinaryGameLayerManager), allBinaryGameLayerManager)
        AllBinary.update(this, allBinaryGameLayerManager, geographicMapInterface)
        nothing
end


function drop(this::RaceTrackAdjacentDropCellPositionGenerator, allBinaryLayerManager, index)
        local geographicMapCellPosition = (AllBinary.get(this.list, index))
        local randomGeographicMapCellPosition = AllBinary.getFirstNonRoadAdjacentCellPosition(this, AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition))
        if randomGeographicMapCellPosition === nothing
            return
        end
        local dropCellPositionHistory = AllBinary.getInstance(DropCellPositionHistory)
        if !AllBinary.isCellPositionWithDrop(dropCellPositionHistory, geographicMapCellPosition)
            local direction = AllBinary.getDirectionFromCellPositionToAdjacentCellPosition(this.geographicMapDirectionUtil, randomGeographicMapCellPosition, geographicMapCellPosition)
            local objectCanBeNull = AllBinary.get(this.hashtable, this.groupCommonFactory.ID)
            if objectCanBeNull !== nothing
                nothing
            else
                AllBinary.put(this.hashtable, this.groupCommonFactory.ID, AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY)
            end
            AllBinary.put(this.hashtable, AllBinary.getInstance(DirectionFactory).NAME, direction)
            local point = AllBinary.getPoint(randomGeographicMapCellPosition)
            local x::Int32 = AllBinary.getX(point)
            local y::Int32 = AllBinary.getY(point)
            local z::Int32 = AllBinary.getZ(point)
            local layerInterface = AllBinary.getNextInstance(AllBinary.getRandomInstance(AllBinary.getInstance(RaceTrackAdjacentDropLayerFactory)), this.hashtable, x, y, z)
            local baseRaceTrackGeographicMap = (this.raceTrackGeographicMap)
            local list = AllBinary.getAll(this.layerCoveringCellPositionsUtil, baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, newBasicArrayListD())
            if AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, list)
                return
            end
            local geographicMapCellType = nothing
            let
                local index2::Int32 = AllBinary.size(list)
                while (index2 -= Int32(1)) >= Int32(0)
                try
                geographicMapCellType = AllBinary.getCellTypeAt(this.raceTrackGeographicMap, (AllBinary.get(list, index2)))
                if AllBinary.isPath(this.raceTrackGeographicMapCellTypeFactory, geographicMapCellType)
                    return
                end
                finally
                end
                end
            end
            AllBinary.addAll(dropCellPositionHistory, list, layerInterface)
            AllBinary.append(allBinaryLayerManager, layerInterface)
        end
        nothing
end

