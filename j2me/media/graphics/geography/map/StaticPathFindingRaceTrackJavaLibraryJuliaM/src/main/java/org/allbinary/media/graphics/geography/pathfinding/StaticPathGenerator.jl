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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct StaticPathGenerator <: JObject
    logUtil::Any
    basicArrayListUtil::Any
    StaticPathGenerator() = new()
end


function initFieldsStaticPathGenerator(this::StaticPathGenerator)
    this.logUtil = nothing
    this.basicArrayListUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    nothing
end


function initStaticPathGenerator(this::StaticPathGenerator)
        initFieldsStaticPathGenerator(this)
        AllBinary.put(PreLogUtil, "Using Static Path Finding", this, AllBinary.getInstance(CommonStrings).CONSTRUCTOR)
        nothing
end

function newStaticPathGenerator()
    this = StaticPathGenerator()
    initStaticPathGenerator(this)
    this
end


function init(this::StaticPathGenerator, geographicMapInterface, totalPaths)
        nothing
        nothing
end


function getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(this::StaticPathGenerator, geographicMapCellPositionFactory, pathList)
        local list = newBasicArrayListD()
        local size::Int32 = AllBinary.size(pathList)
        local basicGeographicMapCellPosition = nothing
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            basicGeographicMapCellPosition = (AllBinary.get(pathList, index))
            geographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(basicGeographicMapCellPosition), AllBinary.getRow(basicGeographicMapCellPosition))
            AllBinary.add(list, geographicMapCellPosition)
            finally
                index += Int32(1)
            end
            end
        end
        return list
end


function createList(this::StaticPathGenerator, geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        try
            local pathCacheFactory = AllBinary.getInstance(PathCacheFactory)
            local mapIdInteger = AllBinary.getDataId(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))
            local list = AllBinary.getOrCreate(pathCacheFactory, mapIdInteger)
            if list === AllBinary.getImmutableInstance(this.basicArrayListUtil)
                list = newBasicArrayListD()
                local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
                local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
                local id::Int32 = AllBinary.getInstance(PathData).OFFSET + AllBinary.intValue(mapIdInteger)
                local basicList = AllBinary.getOrCreate(pathCacheFactory, AllBinary.getAt(smallIntegerSingletonFactory, id))
                local size::Int32 = AllBinary.size(basicList)
                local pathList = nothing
                let
                    local index::Int32 = Int32(0)
                    while index < size
                    try
                    pathList = AllBinary.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(this, geographicMapCellPositionFactory, (AllBinary.get(basicList, index)))
                    AllBinary.add(list, pathList)
                    finally
                        index += Int32(1)
                    end
                    end
                end
                AllBinary.add(pathCacheFactory, mapIdInteger, list)
                AllBinary.remove(pathCacheFactory, AllBinary.getAt(smallIntegerSingletonFactory, id))
            end
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Using Cached Path(s): "), AllBinary.toString(AllBinary.getInstance(StringUtil), list))), this, commonStrings.GET_INSTANCE)
            return list
        catch e
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return newBasicArrayListD()
        end
end

