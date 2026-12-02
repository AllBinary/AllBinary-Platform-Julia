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
# java-interfaces NoZBasicConstantVelocityMovement VelocityInterfaceCompositeInterface

# extends Movement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NoZBasicConstantVelocityMovement <: JObject
    velocityProperties::Any
    speedBasicDecimal::Any
    axisMathVectorUtil::Any
    NoZBasicConstantVelocityMovement() = new(nothing, nothing, nothing)
end


function initFieldsNoZBasicConstantVelocityMovement(this::NoZBasicConstantVelocityMovement)
    
    this.speedBasicDecimal = staticGet_ZERO_BIGDECIMAL(BasicDecimal)
    this.axisMathVectorUtil = AllBinary.getInstance(AxisMathVectorUtil)
    nothing
end


function initNoZBasicConstantVelocityMovement(this::NoZBasicConstantVelocityMovement, basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
        jInitBase(:Movement, this)
        initFieldsNoZBasicConstantVelocityMovement(this)
        AllBinary.setSpeedBasicDecimal(this, basicDecimal)
        this.velocityProperties = velocityProperties
        nothing
end

function newNoZBasicConstantVelocityMovement(basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
    initializeJavaClass(NoZBasicConstantVelocityMovement)
    this = NoZBasicConstantVelocityMovement()
    initNoZBasicConstantVelocityMovement(this, basicDecimal, velocityProperties)
    this
end


function init(this::NoZBasicConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        this.speedBasicDecimal = speedBasicDecimal
        local angleFactory = AllBinary.getInstance(AngleFactory)
        AllBinary.setVelocityWithBigDecimal(this.velocityProperties, speedBasicDecimal, AllBinary.getAt(angleFactory, angle), AllBinary.getAt(angleFactory, otherAngle))
        nothing
end


function moveOutsideRadius(this::NoZBasicConstantVelocityMovement, layer::jOverloadType(:AllBinaryLayer), radius, angle, otherAngle)
        local scaleFactorValue::Int32 = AllBinary.getScaledFactorValue(this.speedBasicDecimal)
        local xVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateX(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        local yVector::Int32 = jNarrow(Int32, (jDivide(AllBinary.calculateY(this.axisMathVectorUtil, radius, angle), scaleFactorValue)))
        AllBinary.moveDXYZ(layer, xVector, yVector, (0 % Int32))
        nothing
end


function process(this::NoZBasicConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        AllBinary.moveDXYZ(layer, AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(this.velocityProperties)), AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(this.velocityProperties)), (0 % Int32))
        nothing
end


function toString(this::NoZBasicConstantVelocityMovement)
        return AllBinary.toString(this.velocityProperties)
end


function stop(this::NoZBasicConstantVelocityMovement)
        AllBinary.zero(this.velocityProperties)
        nothing
end


function getVelocityProperties(this::NoZBasicConstantVelocityMovement)
        return this.velocityProperties
end


function setVelocityProperties(this::NoZBasicConstantVelocityMovement, velocityProperties::jOverloadType(:BasicVelocityProperties))
        this.velocityProperties = velocityProperties
        nothing
end


function setSpeedBasicDecimal(this::NoZBasicConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal))
        this.speedBasicDecimal = speedBasicDecimal
        nothing
end


function getSpeedBasicDecimal(this::NoZBasicConstantVelocityMovement)
        return this.speedBasicDecimal
end

