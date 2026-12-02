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
# package org.allbinary.animation.image.sprite
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo

# extends HackRotationSpriteIndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinarySpriteRotationAnimation <: JObject
    AllBinarySpriteRotationAnimation() = new()
end


function initFieldsAllBinarySpriteRotationAnimation(this::AllBinarySpriteRotationAnimation)
    nothing
end


function initAllBinarySpriteRotationAnimation(this::AllBinarySpriteRotationAnimation, sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:HackRotationSpriteIndexedAnimation, this, sprite, image, AllBinary.getInstance(AngleInfo, jNarrow(Int16, (jDivide(AllBinary.getInstance(AngleFactory).TOTAL_ANGLE, AllBinary.getRawFrameCount(sprite))))), animationBehavior)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this.sprite))
        nothing
end

function newAllBinarySpriteRotationAnimation(sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AllBinarySpriteRotationAnimation)
    this = AllBinarySpriteRotationAnimation()
    initAllBinarySpriteRotationAnimation(this, sprite, image, animationBehavior)
    this
end


function nextRotation(this::AllBinarySpriteRotationAnimation)
        AllBinary.nextFrame(this.sprite)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this.sprite))
        nothing
end


function previousRotation(this::AllBinarySpriteRotationAnimation)
        AllBinary.prevFrame(this.sprite)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this.sprite))
        nothing
end


function setFrameByDirection(this::AllBinarySpriteRotationAnimation, direction::jOverloadType(:Direction))
        local angle = AllBinary.getFrameAngle(this.directionUtil, direction)
        AllBinary.adjustFrameToAngle(this, angle)
        nothing
end


function setFrameToAngle(this::AllBinarySpriteRotationAnimation, angle::jOverloadType(:Angle))
        AllBinary.adjustFrameToAngle(this, angle)
        nothing
end


function setFrame(this::AllBinarySpriteRotationAnimation, index)
        AllBinary.setFrame(this.sprite, index)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this))
        nothing
end


function adjustFrameToAngle(this::AllBinarySpriteRotationAnimation, angle::jOverloadType(:Angle))
        AllBinary.adjustFrame(this, AllBinary.getValue(angle))
        nothing
end


function adjustFrame(this::AllBinarySpriteRotationAnimation, angle)
        AllBinary.setFrame(this, AllBinary.getFrameForAngle(this.frameUtil, angle, jNarrow(Int32, AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(this.angleInfo)))))
        nothing
end

