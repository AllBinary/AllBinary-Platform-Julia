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
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorUtil

# extends SpriteIndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedSpriteIndexedAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedSpriteIndexedAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedSpriteIndexedAnimation(this::AdjustedSpriteIndexedAnimation)
    
    
    nothing
end


function initAdjustedSpriteIndexedAnimation(this::AdjustedSpriteIndexedAnimation, sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), basicColorArray, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:SpriteIndexedAnimation, this, sprite, image, basicColorArray, animationBehavior)
        initFieldsAdjustedSpriteIndexedAnimation(this)
        this.dx = dx
        this.dy = dy
        nothing
end

function newAdjustedSpriteIndexedAnimation(sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), basicColorArray, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedSpriteIndexedAnimation)
    this = AdjustedSpriteIndexedAnimation()
    initAdjustedSpriteIndexedAnimation(this, sprite, image, basicColorArray, dx, dy, animationBehavior)
    this
end


function paintFrame(this::AdjustedSpriteIndexedAnimation, graphics::jOverloadType(:Graphics), frame, x, y)
        AllBinary.setFrame(this, frame)
        AllBinary.setPosition(this.sprite, x + this.dx, y + this.dy)
        jSuperInvoke(AllBinary.paint, SpriteIndexedAnimation, this, graphics)
        nothing
end


function paintXY(this::AdjustedSpriteIndexedAnimation, g::jOverloadType(:Graphics), x, y)
        AllBinary.setPosition(this.sprite, x + this.dx, y + this.dy)
        jSuperInvoke(AllBinary.paint, SpriteIndexedAnimation, this, g)
        nothing
end


function paint(this::AdjustedSpriteIndexedAnimation, g::jOverloadType(:Graphics))
        AllBinary.setPosition(this.sprite, this.dx, this.dy)
        jSuperInvoke(AllBinary.paint, SpriteIndexedAnimation, this, g)
        nothing
end

