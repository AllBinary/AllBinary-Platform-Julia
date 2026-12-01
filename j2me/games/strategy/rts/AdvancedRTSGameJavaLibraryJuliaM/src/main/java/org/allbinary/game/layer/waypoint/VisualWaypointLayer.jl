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
# package org.allbinary.game.layer.waypoint

# extends WaypointLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VisualWaypointLayer <: JObject
    VisualWaypointLayer() = new()
end


function initFieldsVisualWaypointLayer(this::VisualWaypointLayer)
    nothing
end


function initVisualWaypointLayer(this::VisualWaypointLayer, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        initWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        nothing
end

function newVisualWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this = VisualWaypointLayer()
    initVisualWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this
end


function createHudPaintable(this::VisualWaypointLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(WaypointInfoHudPaintableSingleton)
        AllBinary.setBasicColorP(rtsLayerHudPaintable, AllBinary.getForegroundBasicColor(this.allBinaryGameLayerManagerP))
        AllBinary.setRtsLayer(rtsLayerHudPaintable, this)
        return rtsLayerHudPaintable
end


function getHudPaintable(this::VisualWaypointLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(WaypointInfoHudPaintableSingleton)
        return rtsLayerHudPaintable
end

