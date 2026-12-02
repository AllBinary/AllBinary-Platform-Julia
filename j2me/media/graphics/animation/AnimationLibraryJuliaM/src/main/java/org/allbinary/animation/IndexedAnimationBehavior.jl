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
# package org.allbinary.animation

# extends AnimationBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct IndexedAnimationBehavior <: JObject
    frameDelayTime::Int64
    loopTotal::Int32
    elapsedTime::Int64
    loopIndex::Int32
    IndexedAnimationBehavior() = new(Int64(0), Int32(0), Int64(0), Int32(0))
end


function initFieldsIndexedAnimationBehavior(this::IndexedAnimationBehavior)
    
    
    
    
    nothing
end


function initIndexedAnimationBehavior(this::IndexedAnimationBehavior, loopTotal, frameDelayTime)
        jInitBase(:AnimationBehavior, this)
        initFieldsIndexedAnimationBehavior(this)
        this.loopTotal = loopTotal
        this.frameDelayTime = frameDelayTime
        nothing
end

function newIndexedAnimationBehavior(loopTotal, frameDelayTime)
    initializeJavaClass(IndexedAnimationBehavior)
    this = IndexedAnimationBehavior()
    initIndexedAnimationBehavior(this, loopTotal, frameDelayTime)
    this
end


function reset(this::IndexedAnimationBehavior)
        this.loopIndex = (0 % Int32)
        nothing
end

