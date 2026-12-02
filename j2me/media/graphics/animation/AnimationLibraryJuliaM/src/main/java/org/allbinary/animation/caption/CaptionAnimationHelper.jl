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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.text.TextAnimation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends CaptionAnimationHelperBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CaptionAnimationHelper <: JObject
    timeHelper::Any
    textAnimation::Any
    captionAnimation::Any
    animation::Any
    CaptionAnimationHelper() = new(nothing, nothing, nothing, nothing)
end


function initFieldsCaptionAnimationHelper(this::CaptionAnimationHelper)
    this.timeHelper = AllBinary.newTimeDelayHelper((620 % Int32))
    this.textAnimation = AllBinary.newTextAnimation(AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(AnimationBehavior))
    
    this.animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
    nothing
end


function initCaptionAnimationHelper(this::CaptionAnimationHelper, captionAnimation::jOverloadType(:Animation), captionDx, captionDy, dx, dy)
        jInitBase(:CaptionAnimationHelperBase, this)
        initFieldsCaptionAnimationHelper(this)
        this.captionAnimation = AllBinary.newCaptionAnimation(captionAnimation, this.textAnimation, captionDx, captionDy, dx, dy)
        nothing
end

function newCaptionAnimationHelper(captionAnimation::jOverloadType(:Animation), captionDx, captionDy, dx, dy)
    initializeJavaClass(CaptionAnimationHelper)
    this = CaptionAnimationHelper()
    initCaptionAnimationHelper(this, captionAnimation, captionDx, captionDy, dx, dy)
    this
end


function isShowing(this::CaptionAnimationHelper)
        if this.animation === this.captionAnimation
            return true
        else
            return false
        end
end


function tick(this::CaptionAnimationHelper)
        if AllBinary.isTime(this.timeHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            this.animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
        end
        nothing
end


function update(this::CaptionAnimationHelper, message, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBasicColorP(this.textAnimation, basicColor)
        AllBinary.setText(this.textAnimation, message)
        this.animation = this.captionAnimation
        AllBinary.setStartTimeTNT(this.timeHelper)
        nothing
end


function paintXY(this::CaptionAnimationHelper, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.animation, graphics, x, y)
        nothing
end

