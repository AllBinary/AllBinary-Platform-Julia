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
# java-import org.allbinary.game.identification.GroupCommonFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface
# java-import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
# java-import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory
# java-import org.allbinary.util.ABHashtable

# extends RaceTrackDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackAdjacentDropCellPositionGenerator <: JObject
    layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator::Any
    groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator::Any
    surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator::Any
    hashtable_pRaceTrackAdjacentDropCellPositionGenerator::Any
    geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator::Any
    RaceTrackAdjacentDropCellPositionGenerator() = new(nothing, nothing, nothing, nothing, nothing)
end

const RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue = Ref{Any}(nothing)
const RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{RaceTrackAdjacentDropCellPositionGenerator})
    if !RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[]
        RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[] = true
        RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[] = AllBinary.newRaceTrackAdjacentDropCellPositionGenerator()
    end
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{RaceTrackAdjacentDropCellPositionGenerator}, value)
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONSet[] = true
    RaceTrackAdjacentDropCellPositionGenerator_SINGLETONValue[] = value
end

function initFieldsRaceTrackAdjacentDropCellPositionGenerator(this::RaceTrackAdjacentDropCellPositionGenerator)
    this.layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator = AllBinary.getInstance(LayerCoveringCellPositionsUtil)
    this.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator = AllBinary.getInstance(GroupCommonFactory)
    this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator = jNewArray(Any, (4 % Int32), nothing)
    this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator = AllBinary.getInstance(GeographicMapDirectionUtil)
    nothing
end


function getInstance(::Type{RaceTrackAdjacentDropCellPositionGenerator})
        return staticGet_SINGLETON(RaceTrackAdjacentDropCellPositionGenerator)
end


function initRaceTrackAdjacentDropCellPositionGenerator(this::RaceTrackAdjacentDropCellPositionGenerator)
        jInitBase(:RaceTrackDropCellPositionGenerator, this)
        initFieldsRaceTrackAdjacentDropCellPositionGenerator(this)
        nothing
        nothing
end

function newRaceTrackAdjacentDropCellPositionGenerator()
    initializeJavaClass(RaceTrackAdjacentDropCellPositionGenerator)
    this = RaceTrackAdjacentDropCellPositionGenerator()
    initRaceTrackAdjacentDropCellPositionGenerator(this)
    this
end


function getFirstNonRoadAdjacentCellPosition(this::RaceTrackAdjacentDropCellPositionGenerator, column, row)
        local nonRoadGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.raceTrackGeographicMap)
        this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator[(0 % Int32) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column, row - (1 % Int32))
        this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator[(1 % Int32) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column, row + (1 % Int32))
        this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator[(2 % Int32) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column - (1 % Int32), row)
        this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator[(3 % Int32) + 1] = AllBinary.getAt(geographicMapCellPositionFactory, column + (1 % Int32), row)
        local baseRaceTrackGeographicMap = (this.raceTrackGeographicMap)
        local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(baseRaceTrackGeographicMap))
        local geographicMapCellPosition = nothing
        local raceTrackGeographicMapCellType = nothing
        let
            local index::Int32 = jArrayLength(this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            geographicMapCellPosition = this.surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator[index + 1]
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


function update(this::RaceTrackAdjacentDropCellPositionGenerator, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        AllBinary.put(this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator, staticGet_ID(AllBinaryGameLayerManager), allBinaryGameLayerManager)
        jSuperInvoke(AllBinary.update, RaceTrackDropCellPositionGenerator, this, allBinaryGameLayerManager, geographicMapInterface)
        nothing
end


function drop(this::RaceTrackAdjacentDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), index)
        local geographicMapCellPosition = (AllBinary.get(this.list, index))
        local randomGeographicMapCellPosition = AllBinary.getFirstNonRoadAdjacentCellPosition(this, AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition))
        if randomGeographicMapCellPosition === nothing
            return
        end
        local dropCellPositionHistory = AllBinary.getInstance(DropCellPositionHistory)
        if !AllBinary.isCellPositionWithDrop(dropCellPositionHistory, geographicMapCellPosition)
            local direction = AllBinary.getDirectionFromCellPositionToAdjacentCellPosition(this.geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator, randomGeographicMapCellPosition, geographicMapCellPosition)
            local objectCanBeNull = AllBinary.get(this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator, this.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator.ID)
            if objectCanBeNull !== nothing
                nothing
            else
                AllBinary.put(this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator, this.groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator.ID, AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY)
            end
            AllBinary.put(this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator, AllBinary.getInstance(DirectionFactory).NAME, direction)
            local point = AllBinary.getPoint(randomGeographicMapCellPosition)
            local x::Int32 = AllBinary.getX(point)
            local y::Int32 = AllBinary.getY(point)
            local z::Int32 = AllBinary.getZ(point)
            local layerInterface = AllBinary.getNextInstance(AllBinary.getRandomInstance(AllBinary.getInstance(RaceTrackAdjacentDropLayerFactory)), this.hashtable_pRaceTrackAdjacentDropCellPositionGenerator, x, y, z)
            local baseRaceTrackGeographicMap = (this.raceTrackGeographicMap)
            local list = AllBinary.getAll(this.layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator, baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, AllBinary.newBasicArrayListD())
            if AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, list)
                return
            end
            local geographicMapCellType = nothing
            let
                local index2::Int32 = AllBinary.size(list)
                while (index2 -= Int32(1)) >= (0 % Int32)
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

