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
# package org.allbinary.game.input.form

mutable struct AssignWaypointsUtil <: JObject
    logUtil::Any
    WAYPOINT_EVENT::Any
    AssignWaypointsUtil() = new()
end

const AssignWaypointsUtil_instanceValue = Ref{Any}(nothing)
const AssignWaypointsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{AssignWaypointsUtil})
    if !AssignWaypointsUtil_instanceSet[]
        AssignWaypointsUtil_instanceSet[] = true
        AssignWaypointsUtil_instanceValue[] = newAssignWaypointsUtil()
    end
    AssignWaypointsUtil_instanceValue[]
end
function staticSet_instance(::Type{AssignWaypointsUtil}, value)
    AssignWaypointsUtil_instanceSet[] = true
    AssignWaypointsUtil_instanceValue[] = value
end

function initFieldsAssignWaypointsUtil(this::AssignWaypointsUtil)
    this.logUtil = nothing
    this.WAYPOINT_EVENT = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.WAYPOINT_EVENT = newRTSLayerEvent(staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer))
    nothing
end

function initAssignWaypointsUtil(this::AssignWaypointsUtil)
    initFieldsAssignWaypointsUtil(this)
end

function newAssignWaypointsUtil()
    this = AssignWaypointsUtil()
    initAssignWaypointsUtil(this)
    this
end


function getInstance(::Type{AssignWaypointsUtil})
        return staticGet_instance(AssignWaypointsUtil)
end


function set(this::AssignWaypointsUtil, unitLayer, ownerAdvancedRTSGameLayer)
        try
            local list = AllBinary.getOwnedWaypointList(AllBinary.getWaypointBehavior(ownerAdvancedRTSGameLayer))
            local unitWaypointBehavior = (AllBinary.getWaypointBehavior(unitLayer))
            let
                local index::Int32 = AllBinary.size(list) - Int32(1)
                while index >= Int32(0)
                try
                local ownedWaypointLayer = (AllBinary.get(list, index))
                AllBinary.setRtsLayer(this.WAYPOINT_EVENT, ownedWaypointLayer)
                AllBinary.onWaypointEvent(unitWaypointBehavior, this.WAYPOINT_EVENT)
                finally
                    index -= Int32(1)
                end
                end
            end
            local waypointLayer = AllBinary.getWaypointLayer(AllBinary.getInstance(PrimaryWaypointHelper))
            if waypointLayer !== staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
                AllBinary.setRtsLayer(this.WAYPOINT_EVENT, waypointLayer)
                AllBinary.onWaypointEvent(unitWaypointBehavior, this.WAYPOINT_EVENT)
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "set", e)
        end
        nothing
end

