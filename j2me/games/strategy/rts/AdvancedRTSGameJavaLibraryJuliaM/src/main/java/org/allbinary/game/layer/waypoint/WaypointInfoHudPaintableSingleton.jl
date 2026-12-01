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

mutable struct WaypointInfoHudPaintableSingleton <: JObject
    WaypointInfoHudPaintableSingleton() = new()
end

const WaypointInfoHudPaintableSingleton_instanceValue = Ref{Any}(nothing)
const WaypointInfoHudPaintableSingleton_instanceSet = Ref(false)
function staticGet_instance(::Type{WaypointInfoHudPaintableSingleton})
    if !WaypointInfoHudPaintableSingleton_instanceSet[]
        WaypointInfoHudPaintableSingleton_instanceSet[] = true
        WaypointInfoHudPaintableSingleton_instanceValue[] = newWaypointInfoHudPaintable()
    end
    WaypointInfoHudPaintableSingleton_instanceValue[]
end
function staticSet_instance(::Type{WaypointInfoHudPaintableSingleton}, value)
    WaypointInfoHudPaintableSingleton_instanceSet[] = true
    WaypointInfoHudPaintableSingleton_instanceValue[] = value
end

function initFieldsWaypointInfoHudPaintableSingleton(this::WaypointInfoHudPaintableSingleton)
    nothing
end

function initWaypointInfoHudPaintableSingleton(this::WaypointInfoHudPaintableSingleton)
    initFieldsWaypointInfoHudPaintableSingleton(this)
end

function newWaypointInfoHudPaintableSingleton()
    this = WaypointInfoHudPaintableSingleton()
    initWaypointInfoHudPaintableSingleton(this)
    this
end


function getInstance(::Type{WaypointInfoHudPaintableSingleton})
        return staticGet_instance(WaypointInfoHudPaintableSingleton)
end

