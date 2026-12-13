#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking
# java-import org.allbinary.util.BasicArrayList
# java-interfaces NullVehicleLayer VehicleLayerInterface

mutable struct NullVehicleLayer <: JObject
    NullVehicleLayer() = new()
end

const NullVehicleLayer_NULL_VEHICLE_LAYERValue = Ref{Any}(nothing)
const NullVehicleLayer_NULL_VEHICLE_LAYERSet = Ref(false)
function staticGet_NULL_VEHICLE_LAYER(::Type{NullVehicleLayer})
    if !NullVehicleLayer_NULL_VEHICLE_LAYERSet[]
        NullVehicleLayer_NULL_VEHICLE_LAYERSet[] = true
        NullVehicleLayer_NULL_VEHICLE_LAYERValue[] = AllBinary.newNullVehicleLayer()
    end
    NullVehicleLayer_NULL_VEHICLE_LAYERValue[]
end
function staticSet_NULL_VEHICLE_LAYER(::Type{NullVehicleLayer}, value)
    NullVehicleLayer_NULL_VEHICLE_LAYERSet[] = true
    NullVehicleLayer_NULL_VEHICLE_LAYERValue[] = value
end

function initFieldsNullVehicleLayer(this::NullVehicleLayer)
    nothing
end

function initNullVehicleLayer(this::NullVehicleLayer)
    initFieldsNullVehicleLayer(this)
end

function newNullVehicleLayer()
    this = NullVehicleLayer()
    initNullVehicleLayer(this)
    this
end


function getName(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getGroupInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function setPosition(this::NullVehicleLayer, x, y, z)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getHeight(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getWidth(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getHalfHeight(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getHalfWidth(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getXP(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getYP(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getZP(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getX2(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getY2(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getZ2(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function isVisible(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function moveDXYZ(this::NullVehicleLayer, dx, dy, dz)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function setVisible(this::NullVehicleLayer, visible)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function implmentsTickableInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function implmentsCollidableInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function implmentsGameInputInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function implmentsArtificialIntelligenceCompositeInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getType(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getVehicleProperties(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getGameKeyEventList(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getSpeedBasicDecimal(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function isReadyForExplosion(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getRotationAnimationInterface(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function setRotationAnimationInterface(this::NullVehicleLayer, animationInterface::jOverloadType(:RotationAnimation))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function isDestroyed(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function isFinish(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getFinalPosition(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function handleFinish(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getGeographicMapCellPositionTracking(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function getGeographicMapCellHistoryArray(this::NullVehicleLayer)
        throw(jNewException("RuntimeException", ""))
end


function setGeographicMapCellHistoryArray(this::NullVehicleLayer, geographicMapCellHistory)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function paint(this::NullVehicleLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function paintThreed(this::NullVehicleLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

