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

# extends AnimationBehaviorFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct IndexedAnimationBehaviorFactory <: JObject
    frameDelayTime::Int64
    loopTotal::Int32
    IndexedAnimationBehaviorFactory() = new(Int64(0), Int32(0))
end


function initFieldsIndexedAnimationBehaviorFactory(this::IndexedAnimationBehaviorFactory)
    
    
    nothing
end


function initIndexedAnimationBehaviorFactory(this::IndexedAnimationBehaviorFactory, loopTotal, frameDelayTime)
        jInitBase(:AnimationBehaviorFactory, this)
        initFieldsIndexedAnimationBehaviorFactory(this)
        this.loopTotal = loopTotal
        this.frameDelayTime = frameDelayTime
        nothing
end

function newIndexedAnimationBehaviorFactory(loopTotal, frameDelayTime)
    initializeJavaClass(IndexedAnimationBehaviorFactory)
    this = IndexedAnimationBehaviorFactory()
    initIndexedAnimationBehaviorFactory(this, loopTotal, frameDelayTime)
    this
end


function getOrCreateInstance(this::IndexedAnimationBehaviorFactory)
        return AllBinary.newIndexedAnimationBehavior(this.loopTotal, this.frameDelayTime)
end

