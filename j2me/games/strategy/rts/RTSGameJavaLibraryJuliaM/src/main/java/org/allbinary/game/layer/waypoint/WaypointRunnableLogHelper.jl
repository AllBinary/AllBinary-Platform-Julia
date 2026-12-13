#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
# java-import org.allbinary.game.layer.PathFindingLayerInterface

mutable struct WaypointRunnableLogHelper <: JObject
    WaypointRunnableLogHelper() = new()
end

const WaypointRunnableLogHelper_instanceValue = Ref{Any}(nothing)
const WaypointRunnableLogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{WaypointRunnableLogHelper})
    if !WaypointRunnableLogHelper_instanceSet[]
        WaypointRunnableLogHelper_instanceSet[] = true
        WaypointRunnableLogHelper_instanceValue[] = AllBinary.newWaypointRunnableLogHelper()
    end
    WaypointRunnableLogHelper_instanceValue[]
end
function staticSet_instance(::Type{WaypointRunnableLogHelper}, value)
    WaypointRunnableLogHelper_instanceSet[] = true
    WaypointRunnableLogHelper_instanceValue[] = value
end

function initFieldsWaypointRunnableLogHelper(this::WaypointRunnableLogHelper)
    nothing
end

function initWaypointRunnableLogHelper(this::WaypointRunnableLogHelper)
    initFieldsWaypointRunnableLogHelper(this)
end

function newWaypointRunnableLogHelper()
    this = WaypointRunnableLogHelper()
    initWaypointRunnableLogHelper(this)
    this
end


function getInstance(::Type{WaypointRunnableLogHelper})
        return staticGet_instance(WaypointRunnableLogHelper)
end


function start(this::WaypointRunnableLogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function end_(this::WaypointRunnableLogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end

