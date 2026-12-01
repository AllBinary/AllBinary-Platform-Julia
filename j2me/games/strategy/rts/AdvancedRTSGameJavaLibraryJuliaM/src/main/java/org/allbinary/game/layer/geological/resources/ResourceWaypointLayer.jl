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
# package org.allbinary.game.layer.geological.resources

# extends WaypointLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ResourceWaypointLayer <: JObject
    ResourceWaypointLayer() = new()
end


function initFieldsResourceWaypointLayer(this::ResourceWaypointLayer)
    nothing
end


function initResourceWaypointLayer(this::ResourceWaypointLayer, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        initWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        nothing
end

function newResourceWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this = ResourceWaypointLayer()
    initResourceWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this
end


function createHudPaintable(this::ResourceWaypointLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(GeologicalResourceInfoHudPaintableSingleton)
        AllBinary.setBasicColorP(rtsLayerHudPaintable, AllBinary.getForegroundBasicColor(this.allBinaryGameLayerManagerP))
        AllBinary.setRtsLayer(rtsLayerHudPaintable, this)
        return rtsLayerHudPaintable
end


function getHudPaintable(this::ResourceWaypointLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(GeologicalResourceInfoHudPaintableSingleton)
        return rtsLayerHudPaintable
end

