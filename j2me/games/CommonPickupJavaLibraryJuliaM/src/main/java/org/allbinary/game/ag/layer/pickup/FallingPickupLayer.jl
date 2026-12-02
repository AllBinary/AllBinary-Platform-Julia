#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.PickupLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.tick.TickableInterface
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.view.ViewPosition
# java-interfaces FallingPickupLayer TickableInterface

# extends PickupLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FallingPickupLayer <: JObject
    FallingPickupLayer() = new()
end

const FallingPickupLayer_NAMEValue = Ref{Any}(nothing)
const FallingPickupLayer_NAMESet = Ref(false)
function staticGet_NAME(::Type{FallingPickupLayer})
    if !FallingPickupLayer_NAMESet[]
        FallingPickupLayer_NAMESet[] = true
        FallingPickupLayer_NAMEValue[] = "FallingPickupLayer"
    end
    FallingPickupLayer_NAMEValue[]
end
function staticSet_NAME(::Type{FallingPickupLayer}, value)
    FallingPickupLayer_NAMESet[] = true
    FallingPickupLayer_NAMEValue[] = value
end

function initFieldsFallingPickupLayer(this::FallingPickupLayer)
    nothing
end


function initFallingPickupLayer(this::FallingPickupLayer, remoteInfo::jOverloadType(:RemoteInfo))
        jInitBase(:PickupLayer, this, staticGet_NAME(FallingPickupLayer), remoteInfo, (0 % Int32), staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory), AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32)), AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.getInstanceD(ViewPosition))
        nothing
end

function newFallingPickupLayer(remoteInfo::jOverloadType(:RemoteInfo))
    initializeJavaClass(FallingPickupLayer)
    this = FallingPickupLayer()
    initFallingPickupLayer(this, remoteInfo)
    this
end


function processTick(this::FallingPickupLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        AllBinary.setPosition(this, this.x, jAdd(this.y, (1 % Int32)), this.z)
        nothing
end


function implmentsTickableInterface(this::FallingPickupLayer)
        return true
end

