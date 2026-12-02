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
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimationInterface
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces ImageArraySpecialAnimation SpecialAnimationInterface

# extends ImageArrayAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageArraySpecialAnimation <: JObject
    timeDelayHelper::Any
    loopCount::Int32
    loopCountTotal::Int32
    ImageArraySpecialAnimation() = new(nothing, Int32(0), Int32(0))
end


function initFieldsImageArraySpecialAnimation(this::ImageArraySpecialAnimation)
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((270 % Int32))
    this.loopCount = (0 % Int32)
    this.loopCountTotal = (1 % Int32)
    nothing
end


function initImageArraySpecialAnimation(this::ImageArraySpecialAnimation, imageArray, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageArrayAnimation, this, imageArray, animationBehavior)
        initFieldsImageArraySpecialAnimation(this)
        AllBinary.reset(this)
        nothing
end

function newImageArraySpecialAnimation(imageArray, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(ImageArraySpecialAnimation)
    this = ImageArraySpecialAnimation()
    initImageArraySpecialAnimation(this, imageArray, animationBehavior)
    this
end


function getLoopCount(this::ImageArraySpecialAnimation)
        return this.loopCount
end


function setLastFrame(this::ImageArraySpecialAnimation)
        AllBinary.setIndex(this.circularIndexUtil, AllBinary.getSize(this.circularIndexUtil) - (1 % Int32))
        nothing
end


function reset(this::ImageArraySpecialAnimation)
        AllBinary.setFrame(this, AllBinary.getSize(this) - (1 % Int32))
        this.loopCount = (0 % Int32)
        nothing
end


function nextFrame(this::ImageArraySpecialAnimation)
        if AllBinary.getFrame(this) > (0 % Int32)
            if AllBinary.isTime(this.timeDelayHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
                AllBinary.previousFrame(this)
                if AllBinary.getFrame(this) == (0 % Int32)
                    this.loopCount += Int32(1)
                end
            end
        end
        nothing
end


function isComplete(this::ImageArraySpecialAnimation)
        if this.loopCount < this.loopCountTotal || AllBinary.getFrame(this) != (0 % Int32)
            return false
        else
            return true
        end
end


function paintXY(this::ImageArraySpecialAnimation, graphics::jOverloadType(:Graphics), x, y)
        x = AllBinary.getLastHalfWidth(AllBinary.getInstance(DisplayInfoSingleton)) - (AllBinary.getWidth(AllBinary.getImage(this, AllBinary.getIndex(this.circularIndexUtil))) >> (1 % Int32))
        y = (5 % Int32)
        jSuperInvoke(AllBinary.paintXY, ImageArrayAnimation, this, graphics, x, y)
        nothing
end

