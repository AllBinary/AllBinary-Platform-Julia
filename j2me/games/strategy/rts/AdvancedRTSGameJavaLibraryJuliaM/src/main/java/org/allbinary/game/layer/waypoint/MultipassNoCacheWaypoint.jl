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
mutable struct MultipassNoCacheWaypoint <: JObject
    logUtil::Any
    ownerLayer::Any
    MultipassNoCacheWaypoint() = new()
end


function initFieldsMultipassNoCacheWaypoint(this::MultipassNoCacheWaypoint)
    this.logUtil = nothing
    this.ownerLayer = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initMultipassNoCacheWaypoint(this::MultipassNoCacheWaypoint, ownerLayer, sound)
        initWaypointBase(this, sound)
        initFieldsMultipassNoCacheWaypoint(this)
        this.ownerLayer = ownerLayer
        nothing
end

function newMultipassNoCacheWaypoint(ownerLayer, sound)
    this = MultipassNoCacheWaypoint()
    initMultipassNoCacheWaypoint(this, ownerLayer, sound)
    this
end


function setAllBinaryGameLayerManager(this::MultipassNoCacheWaypoint, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        nothing
end


function releaseCachedPaths(this::MultipassNoCacheWaypoint)
        nothing
        nothing
end


function getPathFindingInfo(this::MultipassNoCacheWaypoint, geographicMapCellPosition)
        local startGeographicMapCellPosition = geographicMapCellPosition
        local endGeographicMapCellPosition = AllBinary.getEndGeographicMapCellPosition(this, startGeographicMapCellPosition)
        if endGeographicMapCellPosition === nothing
            return staticGet_NULL_PATH_FINDING_INFO(PathFindingInfo)
        end
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            if AllBinary.shouldHandleStartSameAsEnd(this.ownerLayer)
                return staticGet_NULL_PATH_FINDING_INFO(PathFindingInfo)
            else
                throw(jNewException("Exception", jstr("Start should not be End: ") * jstr(endGeographicMapCellPosition)))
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
        return pathFindingInfo
end


function getPathsList(this::MultipassNoCacheWaypoint, geographicMapCellPosition, pathFindingInfo, multipassState)
        try
            if pathFindingInfo === nothing
                AllBinary.putF(this.logUtil, jstr("pathFindingInfo: ") * jstr(pathFindingInfo), this, "getPathsList")
                return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
            end
            local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            local list = AllBinary.createN(AllBinary.getInstance(PathGenerator), geographicMapInterface, pathFindingInfo, Int32(2), multipassState)
            if list !== nothing && list !== AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
                if AllBinary.size(list) < Int32(1)
                    throw(jNewException("Exception", "Path may have been cleared by clearing caching"))
                end
                return list
            end
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "getPathsList", e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end


function getEndGeographicMapCellPosition(this::MultipassNoCacheWaypoint, startGeographicMapCellPosition)
        local endList = AllBinary.getEndGeographicMapCellPositionList(this.ownerLayer)
        local endGeographicMapCellPosition = (AllBinary.getRandom(AllBinary.getInstance(BasicArrayListUtil), endList))
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            let
                local index::Int32 = AllBinary.size(endList) - Int32(1)
                while index >= Int32(0)
                try
                endGeographicMapCellPosition = (AllBinary.get(endList, index))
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


function onEvent(this::MultipassNoCacheWaypoint, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onBuildingEvent(this::MultipassNoCacheWaypoint, event)
        nothing
        nothing
end


function reset(this::MultipassNoCacheWaypoint)
        AllBinary.clear(AllBinary.getConnectedWaypointList(this))
        nothing
end


function visit(this::MultipassNoCacheWaypoint, unitLayer)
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

