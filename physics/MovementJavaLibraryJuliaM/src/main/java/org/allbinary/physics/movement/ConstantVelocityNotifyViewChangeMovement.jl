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
# package org.allbinary.physics.movement
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.game.physics.velocity.BasicVelocityProperties
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.logic.math.vector.AxisMathVectorUtil
# java-import org.allbinary.math.AngleFactory

# extends Movement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ConstantVelocityNotifyViewChangeMovement <: JObject
    basicVelocityProperties::Any
    speedBasicDecimal::Any
    axisMathVectorUtil::Any
    ConstantVelocityNotifyViewChangeMovement() = new(nothing, nothing, nothing)
end


function initFieldsConstantVelocityNotifyViewChangeMovement(this::ConstantVelocityNotifyViewChangeMovement)
    
    
    this.axisMathVectorUtil = AllBinary.getInstance(AxisMathVectorUtil)
    nothing
end


function initConstantVelocityNotifyViewChangeMovement(this::ConstantVelocityNotifyViewChangeMovement)
        jInitBase(:Movement, this)
        initFieldsConstantVelocityNotifyViewChangeMovement(this)
        this.speedBasicDecimal = staticGet_ZERO_BIGDECIMAL(BasicDecimal)
        this.basicVelocityProperties = AllBinary.newBasicVelocityProperties()
        nothing
end

function newConstantVelocityNotifyViewChangeMovement()
    initializeJavaClass(ConstantVelocityNotifyViewChangeMovement)
    this = ConstantVelocityNotifyViewChangeMovement()
    initConstantVelocityNotifyViewChangeMovement(this)
    this
end


function init(this::ConstantVelocityNotifyViewChangeMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        this.speedBasicDecimal = speedBasicDecimal
        local angleFactory = AllBinary.getInstance(AngleFactory)
        AllBinary.setVelocityWithBigDecimal(this.basicVelocityProperties, speedBasicDecimal, AllBinary.getAt(angleFactory, angle), AllBinary.getAt(angleFactory, otherAngle))
        nothing
end


function moveOutsideRadius(this::ConstantVelocityNotifyViewChangeMovement, layer::jOverloadType(:AllBinaryLayer), radius, angle, otherAngle)
        local scaleFactorValue::Int32 = AllBinary.getScaledFactorValue(this.speedBasicDecimal)
        local xVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateX(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        local yVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateY(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        local zVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateZ(this.axisMathVectorUtil, radius, otherAngle), scaleFactorValue)))
        AllBinary.moveDXYZ(layer, xVector, yVector, zVector)
        nothing
end


function process(this::ConstantVelocityNotifyViewChangeMovement, layer::jOverloadType(:AllBinaryGameLayer))
        local x::Int32 = AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(this.basicVelocityProperties))
        local y::Int32 = AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(this.basicVelocityProperties))
        local z::Int32 = AllBinary.getScaled(AllBinary.getVelocityZBasicDecimalP(this.basicVelocityProperties))
        AllBinary.moveDXYZ(layer, x, y, z)
        if x != (0 % Int32) || y != (0 % Int32) || z != (0 % Int32)
            AllBinary.onViewPositionChangeEvent(layer)
        end
        nothing
end


function stop(this::ConstantVelocityNotifyViewChangeMovement)
        AllBinary.zero(this.basicVelocityProperties)
        nothing
end

