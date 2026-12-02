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
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.ColorCompositeInterface
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonLabels
# java-interfaces SpriteIndexedAnimation ColorCompositeInterface

# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SpriteIndexedAnimation <: JObject
    sprite::Any
    image::Any
    basicColorArray::Any
    SpriteIndexedAnimation() = new(nothing, nothing, nothing)
end


function initFieldsSpriteIndexedAnimation(this::SpriteIndexedAnimation)
    
    
    
    nothing
end


function initSpriteIndexedAnimation(this::SpriteIndexedAnimation, sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), basicColorArray, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsSpriteIndexedAnimation(this)
        this.sprite = sprite
        this.image = image
        this.basicColorArray = basicColorArray
        if jArrayLength(this.basicColorArray) != (0 % Int32) && AllBinary.getSize(this) != jArrayLength(this.basicColorArray)
            throw(jNewException("Exception", AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).TOTAL_LABEL), AllBinary.getSize(this)), "!="), jArrayLength(this.basicColorArray)))))
        end
        nothing
end

function newSpriteIndexedAnimation(sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), basicColorArray, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(SpriteIndexedAnimation)
    this = SpriteIndexedAnimation()
    initSpriteIndexedAnimation(this, sprite, image, basicColorArray, animationBehavior)
    this
end


function getAnimationSize(this::SpriteIndexedAnimation)
        return AllBinary.getSize(this)
end


function setBasicColorP(this::SpriteIndexedAnimation, basicColor::jOverloadType(:BasicColor))
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(this.basicColorArray)
            try
            if basicColor === this.basicColorArray[index + 1]
                AllBinary.setFrame(this, index)
                break
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getBasicColorP(this::SpriteIndexedAnimation)
        if jArrayLength(this.basicColorArray) < AllBinary.getFrame(this)
            return this.basicColorArray[AllBinary.getFrame(this) + 1]
        else
            return AllBinary.getInstance(BasicColorFactory).WHITE
        end
end


function paintFrame(this::SpriteIndexedAnimation, graphics::jOverloadType(:Graphics), frame, x, y)
        AllBinary.setFrame(this, frame)
        AllBinary.setPosition(this.sprite, x, y)
        AllBinary.paint(this.sprite, graphics)
        nothing
end


function paintXY(this::SpriteIndexedAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setPosition(this.sprite, x, y)
        AllBinary.paint(this.sprite, graphics)
        nothing
end


function paint(this::SpriteIndexedAnimation, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.sprite, graphics)
        nothing
end


function nextFrame(this::SpriteIndexedAnimation)
        AllBinary.nextFrame(this.sprite)
        nothing
end


function previousFrame(this::SpriteIndexedAnimation)
        AllBinary.prevFrame(this.sprite)
        nothing
end


function getSize(this::SpriteIndexedAnimation)
        return AllBinary.getRawFrameCount(this.sprite)
end


function setFrame(this::SpriteIndexedAnimation, frame)
        AllBinary.setFrame(this.sprite, frame)
        nothing
end


function getFrame(this::SpriteIndexedAnimation)
        return AllBinary.getFrame(this.sprite)
end


function isLastFrame(this::SpriteIndexedAnimation)
        if AllBinary.getFrame(this.sprite) == AllBinary.getSize(this) - (1 % Int32)
            return true
        else
            return false
        end
end


function getLastFrame(this::SpriteIndexedAnimation)
        return AllBinary.getSize(this)
end


function setSequence(this::SpriteIndexedAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::SpriteIndexedAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function close(this::SpriteIndexedAnimation)
        nothing
        nothing
end


function finalize(this::SpriteIndexedAnimation)
        nothing
        nothing
end

