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

# extends Waypoint: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WorkWaypoint <: JObject
    WorkWaypoint() = new()
end

const WorkWaypoint_IDValue = Ref{Any}(nothing)
const WorkWaypoint_IDSet = Ref(false)
function staticGet_ID(::Type{WorkWaypoint})
    if !WorkWaypoint_IDSet[]
        WorkWaypoint_IDSet[] = true
        WorkWaypoint_IDValue[] = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(25))
    end
    WorkWaypoint_IDValue[]
end
function staticSet_ID(::Type{WorkWaypoint}, value)
    WorkWaypoint_IDSet[] = true
    WorkWaypoint_IDValue[] = value
end

function initFieldsWorkWaypoint(this::WorkWaypoint)
    nothing
end


function initWorkWaypoint(this::WorkWaypoint, ownerLayer)
        initWaypoint(this, ownerLayer, AllBinary.getInstance(WorkSound))
        nothing
end

function newWorkWaypoint(ownerLayer)
    this = WorkWaypoint()
    initWorkWaypoint(this, ownerLayer)
    this
end


function visit(this::WorkWaypoint, unitLayer)
        if AllBinary.getGroupInterface(unitLayer)[Int32(0) + 1] != AllBinary.getGroupInterface(this.ownerLayer)[Int32(0) + 1]
            return
        end
        local size::Int32 = AllBinary.size(AllBinary.getConnectedWaypointList(this))
        if size > Int32(0)
            local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(AllBinary.getGeographicMapCellPositionArea(this.ownerLayer))
            local outOfResources::Bool = true
            local geologicalGeographicMapCellPosition = nothing
            local geologicalResource = nothing
            let
                local index::Int32 = AllBinary.size(occupyList)
                while (index -= Int32(1)) >= Int32(0)
                try
                geologicalGeographicMapCellPosition = (AllBinary.get(occupyList, index))
                geologicalResource = AllBinary.getGeologicalResource(geologicalGeographicMapCellPosition)
                if AllBinary.getTotal(geologicalResource) >= Int32(1)
                    outOfResources = false
                    local maxResourceLoad::Int32 = ((AllBinary.getMaxResourceLoad(unitLayer)) % Int32)
                    AllBinary.remove(geologicalResource, maxResourceLoad)
                    AllBinary.setLoad(unitLayer, maxResourceLoad)
                end
                finally
                end
                end
            end
            local waypointInfoHudPaintable = (AllBinary.getHudPaintable(this.ownerLayer))
            if this.ownerLayer == AllBinary.getRtsLayer(waypointInfoHudPaintable)
                AllBinary.updateSelectionInfo(waypointInfoHudPaintable)
            end
            if !outOfResources
                local unitWaypointBehavior = (AllBinary.getWaypointBehavior(unitLayer))
                local rtsLayer = nothing
                while AllBinary.size(AllBinary.getConnectedWaypointList(this)) > Int32(0)
                    rtsLayer = (AllBinary.get(AllBinary.getConnectedWaypointList(this), Int32(0)))
                    if AllBinary.isDestroyed(rtsLayer)
                        AllBinary.remove(AllBinary.getConnectedWaypointList(this), rtsLayer)
                    else
                        AllBinary.insertWaypoint(unitWaypointBehavior, Int32(0), rtsLayer)
                        break
                    end
                end
            end
        end
        nothing
end


function getType(this::WorkWaypoint)
        return Int32(2)
end

