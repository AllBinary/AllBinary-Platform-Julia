#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

# extends GameLayerBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TopViewGameLayerBehavior <: JObject
    maxGravityActionIndex::Int32
    isJumpAction::Bool
    isJumpOver::Bool
    isFallingWithoutJumpAttempt::Bool
    gravityActionIndex::Int32
    TopViewGameLayerBehavior() = new()
end


function initFieldsTopViewGameLayerBehavior(this::TopViewGameLayerBehavior)
    this.maxGravityActionIndex = Int32(0)
    this.isJumpAction = false
    this.isJumpOver = false
    this.isFallingWithoutJumpAttempt = false
    this.gravityActionIndex = Int32(0)
    
    this.isJumpAction = true
    this.isJumpOver = false
    this.isFallingWithoutJumpAttempt = false
    this.gravityActionIndex = Int32(0)
    nothing
end


function initTopViewGameLayerBehavior(this::TopViewGameLayerBehavior, maxGravityActionIndex)
        initGameLayerBehavior(this)
        initFieldsTopViewGameLayerBehavior(this)
        this.maxGravityActionIndex = maxGravityActionIndex
        nothing
end

function newTopViewGameLayerBehavior(maxGravityActionIndex)
    this = TopViewGameLayerBehavior()
    initTopViewGameLayerBehavior(this, maxGravityActionIndex)
    this
end


function gravity(this::TopViewGameLayerBehavior)
        if this.gravityActionIndex == Int32(0)
            this.gravityActionIndex += Int32(1)
            this.isFallingWithoutJumpAttempt = true
        end
        nothing
end


function land(this::TopViewGameLayerBehavior, velocityProperties)
        AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(velocityProperties), Int32(0))
        AllBinary.landReset(this)
        nothing
end


function landReset(this::TopViewGameLayerBehavior)
        this.gravityActionIndex = Int32(0)
        this.isFallingWithoutJumpAttempt = false
        this.isJumpAction = true
        this.isJumpOver = false
        nothing
end


function up(this::TopViewGameLayerBehavior, velocityProperties, acceleration, jumpBehavior, accelerationMultiplier)
        if !this.isJumpOver
            if this.gravityActionIndex < this.maxGravityActionIndex
                local acceleration2::Int32 = -AllBinary.getForward(acceleration) * accelerationMultiplier
                AllBinary.addint(AllBinary.getVelocityYBasicDecimalP(velocityProperties), acceleration2)
                AllBinary.limitXYToForwardAndReverseMaxVelocity(velocityProperties)
                this.gravityActionIndex += Int32(1)
            else
                nothing
            end
        else
            nothing
        end
        if this.isJumpAction
            AllBinary.process(jumpBehavior)
            this.isJumpAction = false
        end
        nothing
end


function inputFrames(this::TopViewGameLayerBehavior, velocityProperties)
        if this.gravityActionIndex > Int32(0) && AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(velocityProperties)) > Int32(0)
            this.isJumpOver = true
        end
        nothing
end

