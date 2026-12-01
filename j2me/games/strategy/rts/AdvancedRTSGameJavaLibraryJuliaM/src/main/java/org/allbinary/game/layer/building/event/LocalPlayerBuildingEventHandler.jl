#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LocalPlayerBuildingEventHandler <: JObject
    LocalPlayerBuildingEventHandler() = new()
end

const LocalPlayerBuildingEventHandler_eventHandlerValue = Ref{Any}(nothing)
const LocalPlayerBuildingEventHandler_eventHandlerSet = Ref(false)
function staticGet_eventHandler(::Type{LocalPlayerBuildingEventHandler})
    if !LocalPlayerBuildingEventHandler_eventHandlerSet[]
        LocalPlayerBuildingEventHandler_eventHandlerSet[] = true
        LocalPlayerBuildingEventHandler_eventHandlerValue[] = newLocalPlayerBuildingEventHandler()
    end
    LocalPlayerBuildingEventHandler_eventHandlerValue[]
end
function staticSet_eventHandler(::Type{LocalPlayerBuildingEventHandler}, value)
    LocalPlayerBuildingEventHandler_eventHandlerSet[] = true
    LocalPlayerBuildingEventHandler_eventHandlerValue[] = value
end

function initFieldsLocalPlayerBuildingEventHandler(this::LocalPlayerBuildingEventHandler)
    nothing
end


function initLocalPlayerBuildingEventHandler(this::LocalPlayerBuildingEventHandler)
        initBasicEventHandler(this)
        initFieldsLocalPlayerBuildingEventHandler(this)
        nothing
        nothing
end

function newLocalPlayerBuildingEventHandler()
    this = LocalPlayerBuildingEventHandler()
    initLocalPlayerBuildingEventHandler(this)
    this
end


function getInstance(::Type{LocalPlayerBuildingEventHandler})
        return staticGet_eventHandler(LocalPlayerBuildingEventHandler)
end


function process(this::LocalPlayerBuildingEventHandler, eventObject, eventListenerInterface)
        local buildingEventListenerInterface = ((eventListenerInterface))
        AllBinary.onBuildingEvent(buildingEventListenerInterface, (eventObject))
        nothing
end

