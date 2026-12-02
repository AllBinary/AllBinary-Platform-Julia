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
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends BasicConstantVelocityMovement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DelayedConstantVelocityMovement <: JObject
    timeDelayHelper::Any
    DelayedConstantVelocityMovement() = new(nothing)
end


function initFieldsDelayedConstantVelocityMovement(this::DelayedConstantVelocityMovement)
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((60 % Int32))
    nothing
end


function initDelayedConstantVelocityMovement(this::DelayedConstantVelocityMovement, basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
        jInitBase(:BasicConstantVelocityMovement, this, basicDecimal, velocityProperties)
        initFieldsDelayedConstantVelocityMovement(this)
        nothing
end

function newDelayedConstantVelocityMovement(basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
    initializeJavaClass(DelayedConstantVelocityMovement)
    this = DelayedConstantVelocityMovement()
    initDelayedConstantVelocityMovement(this, basicDecimal, velocityProperties)
    this
end


function init(this::DelayedConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        nothing
        nothing
end


function process(this::DelayedConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        if AllBinary.isTime(this.timeDelayHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            jSuperInvoke(AllBinary.process, BasicConstantVelocityMovement, this, layer)
        end
        nothing
end

