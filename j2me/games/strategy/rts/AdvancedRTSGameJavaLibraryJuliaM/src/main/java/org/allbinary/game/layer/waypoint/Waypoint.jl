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
# package org.allbinary.game.layer.waypoint

# extends WaypointBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Waypoint <: JObject
    logUtil::Any
    basicArrayListUtil::Any
    ownerLayer::Any
    endList::Any
    paths::Any
    Waypoint() = new()
end


function initFieldsWaypoint(this::Waypoint)
    this.logUtil = nothing
    this.basicArrayListUtil = nothing
    this.ownerLayer = nothing
    this.endList = nothing
    this.paths = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    
    this.endList = AllBinary.getImmutableInstance(this.basicArrayListUtil)
    this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
    nothing
end


function initWaypoint(this::Waypoint, ownerLayer, sound)
        initWaypointBase(this, sound)
        initFieldsWaypoint(this)
        this.ownerLayer = ownerLayer
        nothing
end

function newWaypoint(ownerLayer, sound)
    this = Waypoint()
    initWaypoint(this, ownerLayer, sound)
    this
end


function setAllBinaryGameLayerManager(this::Waypoint, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        if this.paths !== this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
            throw(jNewException("RuntimeException", ""))
        end
        this.endList = AllBinary.getEndGeographicMapCellPositionList(this.ownerLayer)
        this.paths = jNewArrayOf(Vector{Any}, AllBinary.getColumns(tiledLayer), () -> jNewArray(Any, AllBinary.getRows(tiledLayer), nothing))
        AllBinary.clearPaths(this)
        nothing
end


function releaseCachedPaths(this::Waypoint)
        let
            local columnIndex::Int32 = jArrayLength(this.paths)
            while (columnIndex -= Int32(1)) >= Int32(0)
            try
            let
                local rowIndex::Int32 = jArrayLength(this.paths)
                while (rowIndex -= Int32(1)) >= Int32(0)
                try
                local pathsList = this.paths[columnIndex + 1][rowIndex + 1]
                if pathsList !== AllBinary.getImmutableInstance(this.basicArrayListUtil)
                    AllBinary.release(AllBinary.getInstance(BasicGeographicMapExtractedPathsCacheFactory), pathsList)
                end
                finally
                end
                end
            end
            finally
            end
            end
        end
        nothing
end


function getPathsListFromCacheOnly(this::Waypoint, geographicMapCellPosition)
        return this.paths[AllBinary.getColumn(geographicMapCellPosition) + 1][AllBinary.getRow(geographicMapCellPosition) + 1]
end


function getPathsListRunnable(this::Waypoint, geographicMapCellPosition)
        local pathsList = this.paths[AllBinary.getColumn(geographicMapCellPosition) + 1][AllBinary.getRow(geographicMapCellPosition) + 1]
        if pathsList === AllBinary.getImmutableInstance(this.basicArrayListUtil)
            pathsList = AllBinary.createPaths(this, geographicMapCellPosition)
            this.paths[AllBinary.getColumn(geographicMapCellPosition) + 1][AllBinary.getRow(geographicMapCellPosition) + 1] = pathsList
        end
        return pathsList
end


function getEndGeographicMapCellPosition(this::Waypoint, startGeographicMapCellPosition)
        local endGeographicMapCellPosition = (AllBinary.getRandom(this.basicArrayListUtil, this.endList))
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            let
                local index::Int32 = AllBinary.size(this.endList) - Int32(1)
                while index >= Int32(0)
                try
                endGeographicMapCellPosition = (AllBinary.get(this.endList, index))
                if startGeographicMapCellPosition !== endGeographicMapCellPosition
                    break
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        return endGeographicMapCellPosition
end


function createPaths(this::Waypoint, startGeographicMapCellPosition)
        if AllBinary.size(this.endList) == Int32(0)
            return AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
        local endGeographicMapCellPosition = AllBinary.getEndGeographicMapCellPosition(this, startGeographicMapCellPosition)
        if endGeographicMapCellPosition === nothing
            return AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            if AllBinary.shouldHandleStartSameAsEnd(this.ownerLayer)
                return AllBinary.getImmutableInstance(this.basicArrayListUtil)
            else
                throw(jNewException("Exception", jstr("Start should not be End: ") * jstr(AllBinary.size(this.endList))))
            end
        end
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local raceTrackGeographicMap = (geographicMapInterface)
        local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(raceTrackGeographicMap)
        local customMapGenerator = (AllBinary.getCustomMapGenerator(raceTrackGeographicMap))
        AllBinary.copyMapIntoCustomMap(customMapGenerator)
        local customMapArray = AllBinary.getCustomMapArray(customMapGenerator)
        customMapArray[AllBinary.getRow(startGeographicMapCellPosition) + 1][AllBinary.getColumn(startGeographicMapCellPosition) + 1] = AllBinary.getStartType(raceTrackGeographicMapCellTypeFactory)
        customMapArray[AllBinary.getRow(endGeographicMapCellPosition) + 1][AllBinary.getColumn(endGeographicMapCellPosition) + 1] = AllBinary.getEndType(raceTrackGeographicMapCellTypeFactory)
        local pathFindingInfo = AllBinary.getInstancePathFindingInfo(AllBinary.getInstance(PathFindingInfoFactory), raceTrackGeographicMap, customMapArray)
        local list = AllBinary.getInstanceNoCache(AllBinary.getInstance(PathGenerator), geographicMapInterface, pathFindingInfo, Int32(2))
        if AllBinary.size(list) < Int32(1)
            throw(jNewException("Exception", "Path may have been cleared by clearing caching"))
        end
        return list
end


function onEvent(this::Waypoint, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onBuildingEvent(this::Waypoint, event)
        AllBinary.clearPaths(this)
        nothing
end


function clearPaths(this::Waypoint)
        let
            local columnIndex::Int32 = jArrayLength(this.paths)
            while (columnIndex -= Int32(1)) >= Int32(0)
            try
            let
                local rowIndex::Int32 = jArrayLength(this.paths)
                while (rowIndex -= Int32(1)) >= Int32(0)
                try
                this.paths[columnIndex + 1][rowIndex + 1] = AllBinary.getImmutableInstance(this.basicArrayListUtil)
                finally
                end
                end
            end
            finally
            end
            end
        end
        nothing
end


function reset(this::Waypoint)
        AllBinary.clear(AllBinary.getConnectedWaypointList(this))
        AllBinary.releaseCachedPaths(this)
        nothing
end


function visit(this::Waypoint, unitLayer)
        if AllBinary.getGroupInterface(unitLayer)[Int32(0) + 1] != AllBinary.getGroupInterface(this.ownerLayer)[Int32(0) + 1]
            return
        end
        local size::Int32 = AllBinary.size(AllBinary.getConnectedWaypointList(this))
        if size > Int32(0)
            local unitWaypointBehavior = (AllBinary.getWaypointBehavior(unitLayer))
            while AllBinary.size(AllBinary.getConnectedWaypointList(this)) > Int32(0)
                local rtsLayer = (AllBinary.get(AllBinary.getConnectedWaypointList(this), Int32(0)))
                if AllBinary.isDestroyed(rtsLayer)
                    AllBinary.remove(AllBinary.getConnectedWaypointList(this), rtsLayer)
                else
                    AllBinary.handleCost(unitLayer, this.ownerLayer)
                    AllBinary.insertWaypoint(unitWaypointBehavior, Int32(0), rtsLayer)
                    break
                end
            end
        end
        nothing
end

