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
mutable struct CustomGravityConstantVelocityMovement <: JObject
    customGravity::Int32
    gravityUtil::Any
    CustomGravityConstantVelocityMovement() = new(Int32(0), nothing)
end


function initFieldsCustomGravityConstantVelocityMovement(this::CustomGravityConstantVelocityMovement)
    
    this.gravityUtil = AllBinary.getInstance(GravityUtil)
    nothing
end


function initCustomGravityConstantVelocityMovement(this::CustomGravityConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), customGravity)
        jInitBase(:BasicConstantVelocityMovement, this, speedBasicDecimal, AllBinary.newVelocityProperties(jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal)), jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal))))
        initFieldsCustomGravityConstantVelocityMovement(this)
        this.customGravity = customGravity
        nothing
end

function newCustomGravityConstantVelocityMovement(speedBasicDecimal::jOverloadType(:BasicDecimal), customGravity)
    initializeJavaClass(CustomGravityConstantVelocityMovement)
    this = CustomGravityConstantVelocityMovement()
    initCustomGravityConstantVelocityMovement(this, speedBasicDecimal, customGravity)
    this
end


function process(this::CustomGravityConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        jSuperInvoke(AllBinary.process, BasicConstantVelocityMovement, this, layer)
        AllBinary.process(this.gravityUtil, AllBinary.getVelocityProperties(this), this.customGravity)
        local velocityProperties = (AllBinary.getVelocityProperties(this))
        AllBinary.limitMaxYForwardVelocity(velocityProperties)
        nothing
end

