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
# package org.allbinary.game.media.graphics.geography.map.racetrack

#1.4.2
# extends BasePathFindingInfoFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingInfoFactory <: JObject
    pathFindingInfo::Any
    pathFinder::Any
    PathFindingInfoFactory() = new()
end

const PathFindingInfoFactory_instanceValue = Ref{Any}(nothing)
const PathFindingInfoFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{PathFindingInfoFactory})
    if !PathFindingInfoFactory_instanceSet[]
        PathFindingInfoFactory_instanceSet[] = true
        PathFindingInfoFactory_instanceValue[] = newPathFindingInfoFactory()
    end
    PathFindingInfoFactory_instanceValue[]
end
function staticSet_instance(::Type{PathFindingInfoFactory}, value)
    PathFindingInfoFactory_instanceSet[] = true
    PathFindingInfoFactory_instanceValue[] = value
end
const PathFindingInfoFactory_MAXValue = Ref{Any}(nothing)
const PathFindingInfoFactory_MAXSet = Ref(false)
function staticGet_MAX(::Type{PathFindingInfoFactory})
    if !PathFindingInfoFactory_MAXSet[]
        PathFindingInfoFactory_MAXSet[] = true
        PathFindingInfoFactory_MAXValue[] = Int32(32768)
    end
    PathFindingInfoFactory_MAXValue[]
end
function staticSet_MAX(::Type{PathFindingInfoFactory}, value)
    PathFindingInfoFactory_MAXSet[] = true
    PathFindingInfoFactory_MAXValue[] = value
end

function initFieldsPathFindingInfoFactory(this::PathFindingInfoFactory)
    this.pathFindingInfo = nothing
    this.pathFinder = nothing
    
    
    nothing
end


function getInstance(::Type{PathFindingInfoFactory})
        return staticGet_instance(PathFindingInfoFactory)
end


function initMax(::Type{PathFindingInfoFactory}, max)
        staticSet_MAX(PathFindingInfoFactory, max)
        nothing
end


function initPathFindingInfoFactory(this::PathFindingInfoFactory)
        initBasePathFindingInfoFactory(this)
        initFieldsPathFindingInfoFactory(this)
        this.pathFindingInfo = newPathFindingInfo(newPathFindingNodeCostInfoFactory(staticGet_MAX(PathFindingInfoFactory)), newBasicArrayListS(Int32(1)), newBasicArrayListS(Int32(1)))
        this.pathFinder = newPathFinder()
        nothing
end

function newPathFindingInfoFactory()
    this = PathFindingInfoFactory()
    initPathFindingInfoFactory(this)
    this
end


function getInstancePathFindingInfo(this::PathFindingInfoFactory, geographicMapInterface, mapArray)
        local pathFindingInfo = newPathFindingInfo(AllBinary.getPathFindingNodeCostInfoFactoryInterface(this.pathFindingInfo), newBasicArrayListS(Int32(1)), newBasicArrayListS(Int32(1)))
        AllBinary.init(AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory))
        AllBinary.init(this, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.init(this.pathFinder, geographicMapInterface)
        AllBinary.setPathFinder(pathFindingInfo, this.pathFinder)
        return pathFindingInfo
end


function init(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.init(this, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.buildPathFindingNodes(this, geographicMapInterface, pathFindingInfo, mapArray)
        nothing
end


function buildPathFindingNodesForCellPosition(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray, cellPosition)
        nothing
        nothing
end


function buildPathFindingNodes(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local totalColumns::Int32 = AllBinary.getColumns(allBinaryTiledLayer)
        local totalRows::Int32 = AllBinary.getRows(allBinaryTiledLayer)
        let
            local column::Int32 = Int32(0)
            while column < totalColumns
            try
            let
                local row::Int32 = Int32(0)
                while row < totalRows
                try
                AllBinary.buildPathFindingNodesForCellPosition(this, geographicMapInterface, pathFindingInfo, mapArray, AllBinary.getAt(geographicMapCellPositionFactory, column, row))
                finally
                    row += Int32(1)
                end
                end
            end
            finally
                column += Int32(1)
            end
            end
        end
        nothing
end

