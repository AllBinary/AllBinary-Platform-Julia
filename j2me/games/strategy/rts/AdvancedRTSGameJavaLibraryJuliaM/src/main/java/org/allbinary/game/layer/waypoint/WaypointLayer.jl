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

# extends AdvancedRTSGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointLayer <: JObject
    WaypointLayer() = new()
end


function initFieldsWaypointLayer(this::WaypointLayer)
    nothing
end


function initWaypointLayer(this::WaypointLayer, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        initAdvancedRTSGameLayer(this, remoteInfo, parentLayer, AllBinary.createProperties(AdvancedRTSProperties), groupInterface, rootName, name, newHealth(Int32(1000)), AllBinary.getInstance(NullRTSFormInputFactory), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, newTileLayerPositionIntoViewPosition())
        AllBinary.setCollidableInferface(this, newCollidableWaypointBehavior(true))
        AllBinary.setWaypoint(AllBinary.getWaypointBehavior(this), newWaypoint(this, AllBinary.getInstance(AttackSound)))
        AllBinary.setAnimationInterface(this, this.indexedButShouldBeRotationAnimationInterface)
        nothing
end

function newWaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this = WaypointLayer()
    initWaypointLayer(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this
end


function construct(this::WaypointLayer, rtsPlayerLayerInterface)
        this.percentCompleteP = Int32(100)
        AllBinary.initVisibility(this, rtsPlayerLayerInterface)
        nothing
end


function paint(this::WaypointLayer, graphics)
        if AllBinary.isVisible(this)
            AllBinary.paint(this, graphics)
        end
        nothing
end


function processTick(this::WaypointLayer, allBinaryLayerManager)
        try
            AllBinary.nextFrame(this.indexedButShouldBeRotationAnimationInterface)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "processTick", e)
        end
        nothing
end


function damage(this::WaypointLayer, damage, damageType)
        nothing
        nothing
end


function getDamage(this::WaypointLayer, damageType)
        return Int32(0)
end


function setDestroyed(this::WaypointLayer, destroyed)
        AllBinary.setDestroyed(this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeLayer(AllBinary.getInstance(WaypointCellPositionHistory), this)
        end
        nothing
end


function getType(this::WaypointLayer)
        return AllBinary.getStaticType(WaypointLayer)
end


function getStaticType(::Type{WaypointLayer})
        return Int32(4)
end


function isSelfUpgradeable(this::WaypointLayer)
        return false
end

