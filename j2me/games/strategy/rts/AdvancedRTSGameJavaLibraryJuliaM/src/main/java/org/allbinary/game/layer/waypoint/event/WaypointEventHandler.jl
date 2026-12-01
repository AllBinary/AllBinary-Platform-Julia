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
# package org.allbinary.game.layer.waypoint.event

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointEventHandler <: JObject
    WaypointEventHandler() = new()
end


function initFieldsWaypointEventHandler(this::WaypointEventHandler)
    nothing
end


function initWaypointEventHandler(this::WaypointEventHandler)
        initBasicEventHandler(this)
        initFieldsWaypointEventHandler(this)
        nothing
        nothing
end

function newWaypointEventHandler()
    this = WaypointEventHandler()
    initWaypointEventHandler(this)
    this
end


function process(this::WaypointEventHandler, eventObject, eventListenerInterface)
        local waypointEventListenerInterface = ((eventListenerInterface))
        AllBinary.onWaypointEvent(waypointEventListenerInterface, (eventObject))
        nothing
end

