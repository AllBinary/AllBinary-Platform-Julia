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
# java-import org.allbinary.game.physics.acceleration.GravityUtil
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.logic.math.BasicDecimal

# extends BasicConstantVelocityMovement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGravityConstantVelocityMovement <: JObject
    gravityUtil::Any
    BasicGravityConstantVelocityMovement() = new(nothing)
end


function initFieldsBasicGravityConstantVelocityMovement(this::BasicGravityConstantVelocityMovement)
    this.gravityUtil = AllBinary.getInstance(GravityUtil)
    nothing
end


function initBasicGravityConstantVelocityMovement(this::BasicGravityConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal))
        jInitBase(:BasicConstantVelocityMovement, this, speedBasicDecimal, AllBinary.newVelocityProperties(jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal)), jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal))))
        initFieldsBasicGravityConstantVelocityMovement(this)
        nothing
end

function newBasicGravityConstantVelocityMovement(speedBasicDecimal::jOverloadType(:BasicDecimal))
    initializeJavaClass(BasicGravityConstantVelocityMovement)
    this = BasicGravityConstantVelocityMovement()
    initBasicGravityConstantVelocityMovement(this, speedBasicDecimal)
    this
end


function process(this::BasicGravityConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        jSuperInvoke(AllBinary.process, BasicConstantVelocityMovement, this, layer)
        AllBinary.process(this.gravityUtil, AllBinary.getVelocityProperties(this), this.gravityUtil.GAME_GRAVITY_VELOCITY)
        nothing
end

