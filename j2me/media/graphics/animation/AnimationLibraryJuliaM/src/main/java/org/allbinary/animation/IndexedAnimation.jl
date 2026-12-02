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
# package org.allbinary.animation
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.string.CommonStrings
# java-interfaces IndexedAnimation IndexedAnimationInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct IndexedAnimation <: JObject
    logUtil::Any
    commonStrings::Any
    animationBehaviorP::Any
    IndexedAnimation() = new(nothing, nothing, nothing)
end


function initFieldsIndexedAnimation(this::IndexedAnimation)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    nothing
end


function initIndexedAnimation(this::IndexedAnimation, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:Animation, this)
        initFieldsIndexedAnimation(this)
        this.animationBehaviorP = animationBehavior
        nothing
end

function newIndexedAnimation(animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(IndexedAnimation)
    this = IndexedAnimation()
    initIndexedAnimation(this, animationBehavior)
    this
end


function getAnimationBehavior(this::IndexedAnimation)
        return this.animationBehaviorP
end


function reset(this::IndexedAnimation)
        AllBinary.reset(this.animationBehaviorP)
        AllBinary.setFrame(this, (0 % Int32))
        nothing
end


function setFrame(this::IndexedAnimation, index)
        nothing
        nothing
end


function getFrame(this::IndexedAnimation)
        return (0 % Int32)
end


function getAnimationSize(this::IndexedAnimation)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function getSize(this::IndexedAnimation)
        return (0 % Int32)
end


function previousFrame(this::IndexedAnimation)
        nothing
        nothing
end


function isLastFrame(this::IndexedAnimation)
        if AllBinary.getFrame(this) == AllBinary.getSize(this) - (1 % Int32)
            return true
        else
            return false
        end
end


function setSequence(this::IndexedAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::IndexedAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function setState(this::IndexedAnimation, indexedAnimation::jOverloadType(:IndexedAnimation))
        AllBinary.setFrame(this, AllBinary.getFrame(indexedAnimation))
        AllBinary.setDx(this, AllBinary.getDx(indexedAnimation))
        AllBinary.setDy(this, AllBinary.getDy(indexedAnimation))
        nothing
end


function getWidth(this::IndexedAnimation)
        return (0 % Int32)
end


function getHeight(this::IndexedAnimation)
        return (0 % Int32)
end

