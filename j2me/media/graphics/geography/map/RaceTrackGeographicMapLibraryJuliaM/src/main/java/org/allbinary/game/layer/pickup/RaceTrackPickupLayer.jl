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
# package org.allbinary.game.layer.pickup
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.view.TileLayerPositionIntoViewPosition
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.event.ViewPositionEventHandler

# extends PickupLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackPickupLayer <: JObject
    viewPositionEventHandler_pRaceTrackPickupLayer::Any
    RaceTrackPickupLayer() = new(nothing)
end

const RaceTrackPickupLayer_NAMEValue = Ref{Any}(nothing)
const RaceTrackPickupLayer_NAMESet = Ref(false)
function staticGet_NAME(::Type{RaceTrackPickupLayer})
    if !RaceTrackPickupLayer_NAMESet[]
        RaceTrackPickupLayer_NAMESet[] = true
        RaceTrackPickupLayer_NAMEValue[] = "RaceTrackPickupLayer"
    end
    RaceTrackPickupLayer_NAMEValue[]
end
function staticSet_NAME(::Type{RaceTrackPickupLayer}, value)
    RaceTrackPickupLayer_NAMESet[] = true
    RaceTrackPickupLayer_NAMEValue[] = value
end

function initFieldsRaceTrackPickupLayer(this::RaceTrackPickupLayer)
    this.viewPositionEventHandler_pRaceTrackPickupLayer = AllBinary.getInstance(ViewPositionEventHandler)
    nothing
end


function initRaceTrackPickupLayer(this::RaceTrackPickupLayer)
        jInitBase(:PickupLayer, this, staticGet_NAME(RaceTrackPickupLayer), staticGet_REMOTE_INFO(RemoteInfo), (0 % Int32), staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory), AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32)), AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.newTileLayerPositionIntoViewPosition())
        initFieldsRaceTrackPickupLayer(this)
        nothing
end

function newRaceTrackPickupLayer()
    initializeJavaClass(RaceTrackPickupLayer)
    this = RaceTrackPickupLayer()
    initRaceTrackPickupLayer(this)
    this
end


function setTiledLayer(this::RaceTrackPickupLayer, tiledLayer::jOverloadType(:AllBinaryTiledLayer))
        local viewPosition = (AllBinary.getViewPosition(this))
        AllBinary.setTiledLayer(viewPosition, tiledLayer)
        AllBinary.addListener(this.viewPositionEventHandler_pRaceTrackPickupLayer, (this))
        nothing
end


function setDestroyed(this::RaceTrackPickupLayer, destroyed)
        jSuperInvoke(AllBinary.setDestroyed, PickupLayer, this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeListener(this.viewPositionEventHandler_pRaceTrackPickupLayer, this)
        end
        nothing
end

