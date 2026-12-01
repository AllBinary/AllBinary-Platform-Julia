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
# package org.allbinary.game.layer.waypoint.event

mutable struct WaypointEventHandlerFactory <: JObject
    WaypointEventHandlerFactory() = new()
end

const WaypointEventHandlerFactory_eventHandlerArrayValue = Ref{Any}(nothing)
const WaypointEventHandlerFactory_eventHandlerArraySet = Ref(false)
function staticGet_eventHandlerArray(::Type{WaypointEventHandlerFactory})
    if !WaypointEventHandlerFactory_eventHandlerArraySet[]
        WaypointEventHandlerFactory_eventHandlerArraySet[] = true
        WaypointEventHandlerFactory_eventHandlerArrayValue[] = Any[newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler(), newWaypointEventHandler()]
    end
    WaypointEventHandlerFactory_eventHandlerArrayValue[]
end
function staticSet_eventHandlerArray(::Type{WaypointEventHandlerFactory}, value)
    WaypointEventHandlerFactory_eventHandlerArraySet[] = true
    WaypointEventHandlerFactory_eventHandlerArrayValue[] = value
end

function initFieldsWaypointEventHandlerFactory(this::WaypointEventHandlerFactory)
    nothing
end

function initWaypointEventHandlerFactory(this::WaypointEventHandlerFactory)
    initFieldsWaypointEventHandlerFactory(this)
end

function newWaypointEventHandlerFactory()
    this = WaypointEventHandlerFactory()
    initWaypointEventHandlerFactory(this)
    this
end


function getInstance(::Type{WaypointEventHandlerFactory}, groupInterface)
        local groupId::Int32 = ((AllBinary.getGroupId(groupInterface)) % Int32)
        return staticGet_eventHandlerArray(WaypointEventHandlerFactory)[groupId + 1]
end


function removeAll(::Type{WaypointEventHandlerFactory})
        let
            local index::Int32 = jArrayLength(staticGet_eventHandlerArray(WaypointEventHandlerFactory)) - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.removeAllListeners(staticGet_eventHandlerArray(WaypointEventHandlerFactory)[index + 1])
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

