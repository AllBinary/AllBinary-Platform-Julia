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
# package org.allbinary.game.layer.building.event

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingEventHandler <: JObject
    BuildingEventHandler() = new()
end

const BuildingEventHandler_eventHandlerValue = Ref{Any}(nothing)
const BuildingEventHandler_eventHandlerSet = Ref(false)
function staticGet_eventHandler(::Type{BuildingEventHandler})
    if !BuildingEventHandler_eventHandlerSet[]
        BuildingEventHandler_eventHandlerSet[] = true
        BuildingEventHandler_eventHandlerValue[] = newBuildingEventHandler()
    end
    BuildingEventHandler_eventHandlerValue[]
end
function staticSet_eventHandler(::Type{BuildingEventHandler}, value)
    BuildingEventHandler_eventHandlerSet[] = true
    BuildingEventHandler_eventHandlerValue[] = value
end

function initFieldsBuildingEventHandler(this::BuildingEventHandler)
    nothing
end


function initBuildingEventHandler(this::BuildingEventHandler)
        initBasicEventHandler(this)
        initFieldsBuildingEventHandler(this)
        nothing
        nothing
end

function newBuildingEventHandler()
    this = BuildingEventHandler()
    initBuildingEventHandler(this)
    this
end


function getInstance(::Type{BuildingEventHandler})
        return staticGet_eventHandler(BuildingEventHandler)
end


function process(this::BuildingEventHandler, eventObject, eventListenerInterface)
        local buildingEventListenerInterface = ((eventListenerInterface))
        AllBinary.onBuildingEvent(buildingEventListenerInterface, (eventObject))
        nothing
end

