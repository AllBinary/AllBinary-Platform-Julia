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
# package org.allbinary.animation.caption
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.media.Player
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.AnimationEventHandler
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CaptionIndexedAnimation <: JObject
    animationInterface::Any
    movieIndexedAnimationInterface::Any
    captionDx::Int32
    captionDy::Int32
    dx::Int32
    dy::Int32
    time::Int32
    END_EVENT::Any
    timeDelayHelper::Any
    player::Any
    CaptionIndexedAnimation() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing)
end


function initFieldsCaptionIndexedAnimation(this::CaptionIndexedAnimation)
    
    
    
    
    
    
    
    
    
    
    nothing
end


function initCaptionIndexedAnimation(this::CaptionIndexedAnimation, animationInterface::jOverloadType(:Animation), movieIndexedAnimationInterface::jOverloadType(:IndexedAnimation), player::jOverloadType(:Player), captionDx, captionDy, dx, dy, time, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsCaptionIndexedAnimation(this)
        this.animationInterface = animationInterface
        this.movieIndexedAnimationInterface = movieIndexedAnimationInterface
        this.captionDx = captionDx
        this.captionDy = captionDy
        this.dx = dx
        this.dy = dy
        this.time = time
        this.END_EVENT = AllBinary.newAllBinaryEventObject(this)
        local timePerFrame::Int32 = jDivide(this.time, AllBinary.getSize(this))
        this.timeDelayHelper = AllBinary.newTimeDelayHelper(timePerFrame)
        this.player = player
        AllBinary.start(this.player)
        nothing
end

function newCaptionIndexedAnimation(animationInterface::jOverloadType(:Animation), movieIndexedAnimationInterface::jOverloadType(:IndexedAnimation), player::jOverloadType(:Player), captionDx, captionDy, dx, dy, time, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(CaptionIndexedAnimation)
    this = CaptionIndexedAnimation()
    initCaptionIndexedAnimation(this, animationInterface, movieIndexedAnimationInterface, player, captionDx, captionDy, dx, dy, time, animationBehavior)
    this
end


function nextFrame(this::CaptionIndexedAnimation)
        if AllBinary.isTime(this.timeDelayHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            AllBinary.nextFrame(this.movieIndexedAnimationInterface)
        end
        if AllBinary.isLastFrame(this)
            AllBinary.fireEvent(AllBinary.getInstance(AnimationEventHandler), this.END_EVENT)
        end
        nothing
end


function isLastFrame(this::CaptionIndexedAnimation)
        if AllBinary.getFrame(this.movieIndexedAnimationInterface) == AllBinary.getSize(this) - (1 % Int32)
            return true
        else
            return false
        end
end


function previousFrame(this::CaptionIndexedAnimation)
        AllBinary.previousFrame(this.movieIndexedAnimationInterface)
        nothing
end


function setFrame(this::CaptionIndexedAnimation, index)
        AllBinary.setFrame(this.movieIndexedAnimationInterface, index)
        nothing
end


function getFrame(this::CaptionIndexedAnimation)
        return AllBinary.getFrame(this.movieIndexedAnimationInterface)
end


function getSize(this::CaptionIndexedAnimation)
        return AllBinary.getSize(this.movieIndexedAnimationInterface)
end


function setSequence(this::CaptionIndexedAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::CaptionIndexedAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function paintXY(this::CaptionIndexedAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.animationInterface, graphics, x + this.captionDx, y + this.captionDy)
        AllBinary.paintXY(this.movieIndexedAnimationInterface, graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy)
        nothing
end


function paintThreedXYZ(this::CaptionIndexedAnimation, graphics::jOverloadType(:Graphics), x, y, z)
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, x + this.captionDx, y + this.captionDy, z)
        AllBinary.paintThreedXYZ(this.movieIndexedAnimationInterface, graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy, z)
        nothing
end

