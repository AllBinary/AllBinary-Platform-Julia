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
# java-import org.allbinary.DisposalUtil
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.util.CircularIndexUtil

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageBaseRotationAnimation <: JObject
    image::Any
    anchor::Int32
    ImageBaseRotationAnimation() = new(nothing, Int32(0))
end


function initFieldsImageBaseRotationAnimation(this::ImageBaseRotationAnimation)
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initImageBaseRotationAnimation(this::ImageBaseRotationAnimation, image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), totalAngle, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, angleInfo, AllBinary.createInstance(CircularIndexUtil, jDivide(totalAngle, AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo)))), animationBehavior)
        initFieldsImageBaseRotationAnimation(this)
        this.image = image
        nothing
end

function newImageBaseRotationAnimation(image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), totalAngle, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(ImageBaseRotationAnimation)
    this = ImageBaseRotationAnimation()
    initImageBaseRotationAnimation(this, image, angleInfo, totalAngle, animationBehavior)
    this
end


function getAnimationSize(this::ImageBaseRotationAnimation)
        return AllBinary.getSize(this)
end


function setSequence(this::ImageBaseRotationAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::ImageBaseRotationAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function paintXY(this::ImageBaseRotationAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawImage(graphics, this.image, x, y, this.anchor)
        nothing
end


function getImage(this::ImageBaseRotationAnimation)
        return this.image
end


function getWidth(this::ImageBaseRotationAnimation)
        return AllBinary.getWidth(this.image)
end


function getHeight(this::ImageBaseRotationAnimation)
        return AllBinary.getHeight(this.image)
end


function close(this::ImageBaseRotationAnimation)
        AllBinary.disposeImage(AllBinary.getInstance(DisposalUtil), this.image)
        nothing
end


function finalize(this::ImageBaseRotationAnimation)
        AllBinary.disposeImage(AllBinary.getInstance(DisposalUtil), this.image)
        nothing
end

