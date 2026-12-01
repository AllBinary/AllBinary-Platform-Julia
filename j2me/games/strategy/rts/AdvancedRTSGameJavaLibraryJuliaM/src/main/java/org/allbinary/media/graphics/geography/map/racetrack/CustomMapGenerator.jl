#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

# extends CustomMapGeneratorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CustomMapGenerator <: JObject
    customMapArray::Any
    raceTrackGeographicMap::Any
    geographicMapCellTypeFactory::Any
    dropCellPositionHistory::Any
    CustomMapGenerator() = new()
end


function initFieldsCustomMapGenerator(this::CustomMapGenerator)
    this.customMapArray = nothing
    this.raceTrackGeographicMap = nothing
    this.geographicMapCellTypeFactory = nothing
    this.dropCellPositionHistory = nothing
    
    
    
    this.dropCellPositionHistory = AllBinary.getInstance(DropCellPositionHistory)
    nothing
end


function initCustomMapGenerator(this::CustomMapGenerator, raceTrackGeographicMap)
        initCustomMapGeneratorBase(this)
        initFieldsCustomMapGenerator(this)
        this.raceTrackGeographicMap = raceTrackGeographicMap
        this.geographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(this.raceTrackGeographicMap)
        local mapArray = AllBinary.getMapArray(AllBinary.getRaceTrackData(raceTrackGeographicMap))
        local size2::Int32 = jArrayLength(mapArray[Int32(0) + 1])
        this.customMapArray = jNewArrayOf(Vector{Int32}, jArrayLength(mapArray), () -> jNewArray(Int32, size2, Int32(0)))
        if jArrayLength(mapArray) != jArrayLength(this.customMapArray) || jArrayLength(mapArray[Int32(0) + 1]) != jArrayLength(this.customMapArray[Int32(0) + 1])
            throw(jNewException("Exception", "Array Incorrect"))
        end
        nothing
end

function newCustomMapGenerator(raceTrackGeographicMap)
    this = CustomMapGenerator()
    initCustomMapGenerator(this, raceTrackGeographicMap)
    this
end


function copyMapIntoCustomMap(this::CustomMapGenerator)
        local mapArray = AllBinary.getMapArray(AllBinary.getRaceTrackData(this.raceTrackGeographicMap))
        local startIndex2::Int32 = jArrayLength(mapArray[Int32(0) + 1]) - Int32(1)
        let
            local index::Int32 = jArrayLength(mapArray) - Int32(1)
            while index >= Int32(0)
            try
            let
                local index2::Int32 = startIndex2
                while index2 >= Int32(0)
                try
                this.customMapArray[index + 1][index2 + 1] = AllBinary.getCustomType(this, index2, index, mapArray[index + 1][index2 + 1])
                finally
                    index2 -= Int32(1)
                end
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function getCustomType(this::CustomMapGenerator, column, row, currentType)
        local emptyType::Int32 = AllBinary.getEmptyType(this.geographicMapCellTypeFactory)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.raceTrackGeographicMap)
        local cellPosition = AllBinary.getAt(geographicMapCellPositionFactory, column, row)
        if AllBinary.isCellPositionWithDrop(this.dropCellPositionHistory, cellPosition)
            local layer = AllBinary.getLayerInterface(this.dropCellPositionHistory, cellPosition)
            if layer === staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
                return emptyType
            end
            local rtsLayer = (layer)
            if !(AllBinary.getType(rtsLayer) == AllBinary.getStaticType(WaypointLayer))
                return emptyType
            end
        end
        return currentType
end


function getCustomMapArray(this::CustomMapGenerator)
        return this.customMapArray
end

