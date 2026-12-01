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

# extends PickupLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackPickupLayer <: JObject
    viewPositionEventHandler::Any
    RaceTrackPickupLayer() = new()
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
    this.viewPositionEventHandler = nothing
    this.viewPositionEventHandler = AllBinary.getInstance(ViewPositionEventHandler)
    nothing
end


function initRaceTrackPickupLayer(this::RaceTrackPickupLayer)
        initPickupLayer(this, staticGet_NAME(RaceTrackPickupLayer), staticGet_REMOTE_INFO(RemoteInfo), Int32(0), staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory), AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0)), newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, Int32(0), Int32(0)), newTileLayerPositionIntoViewPosition())
        initFieldsRaceTrackPickupLayer(this)
        nothing
end

function newRaceTrackPickupLayer()
    this = RaceTrackPickupLayer()
    initRaceTrackPickupLayer(this)
    this
end


function setTiledLayer(this::RaceTrackPickupLayer, tiledLayer)
        local viewPosition = (AllBinary.getViewPosition(this))
        AllBinary.setTiledLayer(viewPosition, tiledLayer)
        AllBinary.addListener(this.viewPositionEventHandler, (this))
        nothing
end


function setDestroyed(this::RaceTrackPickupLayer, destroyed)
        AllBinary.setDestroyed(this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeListener(this.viewPositionEventHandler, this)
        end
        nothing
end

