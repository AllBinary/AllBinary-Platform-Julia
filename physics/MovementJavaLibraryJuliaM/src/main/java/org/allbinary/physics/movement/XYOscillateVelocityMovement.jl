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
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.logic.math.BasicDecimal

# extends BasicConstantVelocityMovement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct XYOscillateVelocityMovement <: JObject
    oscillateMin::Int32
    oscillateMax::Int32
    oscillate::Int32
    oscillatePositive::Bool
    XYOscillateVelocityMovement() = new(Int32(0), Int32(0), Int32(0), false)
end


function initFieldsXYOscillateVelocityMovement(this::XYOscillateVelocityMovement)
    
    
    
    
    nothing
end


function initXYOscillateVelocityMovement(this::XYOscillateVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), oscillateMin, oscillateMax)
        jInitBase(:BasicConstantVelocityMovement, this, speedBasicDecimal, AllBinary.newVelocityProperties(jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal)), jNarrow(Int32, AllBinary.getUnscaled(speedBasicDecimal))))
        initFieldsXYOscillateVelocityMovement(this)
        this.oscillateMin = oscillateMin
        this.oscillateMax = oscillateMax
        nothing
end

function newXYOscillateVelocityMovement(speedBasicDecimal::jOverloadType(:BasicDecimal), oscillateMin, oscillateMax)
    initializeJavaClass(XYOscillateVelocityMovement)
    this = XYOscillateVelocityMovement()
    initXYOscillateVelocityMovement(this, speedBasicDecimal, oscillateMin, oscillateMax)
    this
end


function process(this::XYOscillateVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        jSuperInvoke(AllBinary.process, BasicConstantVelocityMovement, this, layer)
        if this.oscillate < this.oscillateMin
            this.oscillatePositive = true
            AllBinary.addint(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(this)), (3000 % Int32))
        elseif this.oscillate > this.oscillateMax
            this.oscillatePositive = false
            AllBinary.subtractint(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(this)), (3000 % Int32))
        end
        if this.oscillatePositive
            this.oscillate += Int32(1)
            AllBinary.addint(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(this)), (5000 % Int32))
        else
            this.oscillate -= Int32(1)
            AllBinary.subtractint(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(this)), (5000 % Int32))
        end
        nothing
end

