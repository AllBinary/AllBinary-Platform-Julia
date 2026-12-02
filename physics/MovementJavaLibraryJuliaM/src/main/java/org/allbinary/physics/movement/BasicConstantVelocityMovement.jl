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
# java-import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.logic.math.vector.AxisMathVectorUtil
# java-import org.allbinary.math.AngleFactory
# java-interfaces BasicConstantVelocityMovement VelocityInterfaceCompositeInterface

# extends Movement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicConstantVelocityMovement <: JObject
    velocityProperties::Any
    speedBasicDecimal::Any
    axisMathVectorUtil::Any
    BasicConstantVelocityMovement() = new(nothing, nothing, nothing)
end


function initFieldsBasicConstantVelocityMovement(this::BasicConstantVelocityMovement)
    
    this.speedBasicDecimal = staticGet_ZERO_BIGDECIMAL(BasicDecimal)
    this.axisMathVectorUtil = AllBinary.getInstance(AxisMathVectorUtil)
    nothing
end


function initBasicConstantVelocityMovement(this::BasicConstantVelocityMovement, basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
        jInitBase(:Movement, this)
        initFieldsBasicConstantVelocityMovement(this)
        AllBinary.setSpeedBasicDecimal(this, basicDecimal)
        this.velocityProperties = velocityProperties
        nothing
end

function newBasicConstantVelocityMovement(basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
    initializeJavaClass(BasicConstantVelocityMovement)
    this = BasicConstantVelocityMovement()
    initBasicConstantVelocityMovement(this, basicDecimal, velocityProperties)
    this
end


function init(this::BasicConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        this.speedBasicDecimal = speedBasicDecimal
        local angleFactory = AllBinary.getInstance(AngleFactory)
        AllBinary.setVelocityWithBigDecimal(this.velocityProperties, speedBasicDecimal, AllBinary.getAt(angleFactory, angle), AllBinary.getAt(angleFactory, otherAngle))
        nothing
end


function moveOutsideRadius(this::BasicConstantVelocityMovement, layer::jOverloadType(:AllBinaryLayer), radius, angle, otherAngle)
        local scaleFactorValue::Int32 = AllBinary.getScaledFactorValue(this.speedBasicDecimal)
        local xVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateX(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        local yVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateY(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        local zVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateZ(this.axisMathVectorUtil, radius, otherAngle), scaleFactorValue)))
        AllBinary.moveDXYZ(layer, xVector, yVector, zVector)
        nothing
end


function process(this::BasicConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        AllBinary.moveDXYZ(layer, AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(this.velocityProperties)), AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(this.velocityProperties)), AllBinary.getScaled(AllBinary.getVelocityZBasicDecimalP(this.velocityProperties)))
        nothing
end


function toString(this::BasicConstantVelocityMovement)
        return AllBinary.toString(this.velocityProperties)
end


function stop(this::BasicConstantVelocityMovement)
        AllBinary.zero(this.velocityProperties)
        nothing
end


function getVelocityProperties(this::BasicConstantVelocityMovement)
        return this.velocityProperties
end


function setVelocityProperties(this::BasicConstantVelocityMovement, velocityProperties::jOverloadType(:BasicVelocityProperties))
        this.velocityProperties = velocityProperties
        nothing
end


function setSpeedBasicDecimal(this::BasicConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal))
        this.speedBasicDecimal = speedBasicDecimal
        nothing
end


function getSpeedBasicDecimal(this::BasicConstantVelocityMovement)
        return this.speedBasicDecimal
end

