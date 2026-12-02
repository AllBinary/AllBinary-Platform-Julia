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
# package org.allbinary.game.physics.velocity
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.direction.DirectionUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.logic.math.vector.AxisMathVectorUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonSeps
# java-interfaces BasicVelocityProperties BasicVelocityInterface

mutable struct BasicVelocityProperties <: JObject
    logUtil::Any
    velocityXBasicDecimal::Any
    velocityYBasicDecimal::Any
    velocityZBasicDecimal::Any
    axisMathVectorUtil::Any
    directionUtil::Any
    BasicVelocityProperties() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBasicVelocityProperties(this::BasicVelocityProperties)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    this.axisMathVectorUtil = AllBinary.getInstance(AxisMathVectorUtil)
    this.directionUtil = AllBinary.getInstance(DirectionUtil)
    nothing
end


function initBasicVelocityProperties(this::BasicVelocityProperties)
        initFieldsBasicVelocityProperties(this)
        this.velocityXBasicDecimal = AllBinary.newBasicDecimal((0 % Int32))
        this.velocityYBasicDecimal = AllBinary.newBasicDecimal((0 % Int32))
        this.velocityZBasicDecimal = AllBinary.newBasicDecimal((0 % Int32))
        nothing
end

function newBasicVelocityProperties()
    initializeJavaClass(BasicVelocityProperties)
    this = BasicVelocityProperties()
    initBasicVelocityProperties(this)
    this
end


function zero(this::BasicVelocityProperties)
        AllBinary.setint(this.velocityXBasicDecimal, (0 % Int32))
        AllBinary.setint(this.velocityYBasicDecimal, (0 % Int32))
        AllBinary.setint(this.velocityZBasicDecimal, (0 % Int32))
        nothing
end


function getVelocityXBasicDecimalP(this::BasicVelocityProperties)
        return this.velocityXBasicDecimal
end


function getVelocityYBasicDecimalP(this::BasicVelocityProperties)
        return this.velocityYBasicDecimal
end


function getVelocityZBasicDecimalP(this::BasicVelocityProperties)
        return this.velocityZBasicDecimal
end


function setVelocityWithBigDecimalAndDirection(this::BasicVelocityProperties, magnitudeBasicDecimal::jOverloadType(:BasicDecimal), direction::jOverloadType(:Direction), otherDirection::jOverloadType(:Direction))
        local angle = AllBinary.getAngle(this.directionUtil, direction)
        local otherAngle = AllBinary.getAngle(this.directionUtil, otherDirection)
        AllBinary.setVelocityWithBigDecimal(this, magnitudeBasicDecimal, angle, otherAngle)
        nothing
end


function setVelocityWithDirection(this::BasicVelocityProperties, magnitude, direction::jOverloadType(:Direction), otherDirection::jOverloadType(:Direction))
        local angle = AllBinary.getAngle(this.directionUtil, direction)
        local otherAngle = AllBinary.getAngle(this.directionUtil, otherDirection)
        AllBinary.setVelocity(this, magnitude, angle, otherAngle)
        nothing
end


function addVelocityWithBigDecimalAndDirection(this::BasicVelocityProperties, magnitudeBasicDecimal::jOverloadType(:BasicDecimal), direction::jOverloadType(:Direction), otherDirection::jOverloadType(:Direction))
        local angle = AllBinary.getAngle(this.directionUtil, direction)
        local otherAngle = AllBinary.getAngle(this.directionUtil, otherDirection)
        AllBinary.addVelocityWithBigDecimal(this, magnitudeBasicDecimal, angle, otherAngle)
        nothing
end


function addVelocityWithDirection(this::BasicVelocityProperties, magnitude, direction::jOverloadType(:Direction), otherDirection::jOverloadType(:Direction))
        local angle = AllBinary.getAngle(this.directionUtil, direction)
        local otherAngle = AllBinary.getAngle(this.directionUtil, otherDirection)
        AllBinary.addVelocity(this, magnitude, angle, otherAngle)
        nothing
end


function setVelocityWithBigDecimal(this::BasicVelocityProperties, magnitudeBasicDecimal::jOverloadType(:BasicDecimal), angle::jOverloadType(:Angle), otherAngle::jOverloadType(:Angle))
        local magnitude::Int64 = AllBinary.getUnscaled(magnitudeBasicDecimal)
        AllBinary.setVelocity(this, magnitude, angle, otherAngle)
        nothing
end


function addVelocityWithBigDecimal(this::BasicVelocityProperties, magnitudeBasicDecimal::jOverloadType(:BasicDecimal), angle::jOverloadType(:Angle), otherAngle::jOverloadType(:Angle))
        local magnitude::Int64 = AllBinary.getUnscaled(magnitudeBasicDecimal)
        AllBinary.addVelocity(this, magnitude, angle, otherAngle)
        nothing
end


function setVelocity(this::BasicVelocityProperties, magnitude, angle::jOverloadType(:Angle), otherAngle::jOverloadType(:Angle))
        AllBinary.setVelocityi(this, magnitude, jNarrow(Int32, AllBinary.getValue(angle)), jNarrow(Int32, AllBinary.getValue(otherAngle)))
        nothing
end


function addVelocity(this::BasicVelocityProperties, magnitude, angle::jOverloadType(:Angle), otherAngle::jOverloadType(:Angle))
        AllBinary.addVelocityi(this, magnitude, jNarrow(Int32, AllBinary.getValue(angle)), jNarrow(Int32, AllBinary.getValue(otherAngle)))
        nothing
end


function setVelocityi(this::BasicVelocityProperties, magnitude, angle, otherAngle)
        local xVector::Int64 = (jDivide(AllBinary.calculateX(this.axisMathVectorUtil, magnitude, angle), AllBinary.getScaledFactorValue(this.velocityXBasicDecimal)))
        local yVector::Int64 = (jDivide(AllBinary.calculateY(this.axisMathVectorUtil, magnitude, angle), AllBinary.getScaledFactorValue(this.velocityYBasicDecimal)))
        local zVector::Int64 = (jDivide(AllBinary.calculateZ(this.axisMathVectorUtil, magnitude, otherAngle), AllBinary.getScaledFactorValue(this.velocityZBasicDecimal)))
        AllBinary.setlong(this.velocityXBasicDecimal, xVector)
        AllBinary.setlong(this.velocityYBasicDecimal, yVector)
        AllBinary.setlong(this.velocityZBasicDecimal, zVector)
        nothing
end


function addVelocityi(this::BasicVelocityProperties, magnitude, angle, otherAngle)
        local xVector::Int64 = (jDivide(AllBinary.calculateX(this.axisMathVectorUtil, magnitude, angle), AllBinary.getScaledFactorValue(this.velocityXBasicDecimal)))
        local yVector::Int64 = (jDivide(AllBinary.calculateY(this.axisMathVectorUtil, magnitude, angle), AllBinary.getScaledFactorValue(this.velocityYBasicDecimal)))
        local zVector::Int64 = (jDivide(AllBinary.calculateZ(this.axisMathVectorUtil, magnitude, otherAngle), AllBinary.getScaledFactorValue(this.velocityZBasicDecimal)))
        AllBinary.addlong(this.velocityXBasicDecimal, xVector)
        AllBinary.addlong(this.velocityYBasicDecimal, yVector)
        AllBinary.addlong(this.velocityZBasicDecimal, zVector)
        nothing
end


function toString(this::BasicVelocityProperties)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        local stringBuffer = AllBinary.newStringMaker()
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.append(stringBuffer, "Velocity ")
        AllBinary.append(stringBuffer, positionStrings.X_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.velocityXBasicDecimal))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Y_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.velocityYBasicDecimal))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Z_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.velocityZBasicDecimal))
        return AllBinary.toString(stringBuffer)
end

