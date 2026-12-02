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
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.logic.math.PrimitiveIntUtil

# extends ImageSegmentAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BottomToTopImageAnimation <: JObject
    startHeight::Int32
    currentHeight::Int32
    anchor::Int32
    BottomToTopImageAnimation() = new(Int32(0), Int32(0), Int32(0))
end


function initFieldsBottomToTopImageAnimation(this::BottomToTopImageAnimation)
    
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initBottomToTopImageAnimation(this::BottomToTopImageAnimation, image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageSegmentAnimation, this, image, AllBinary.getArrayInstance(PrimitiveIntUtil), animationBehavior)
        initFieldsBottomToTopImageAnimation(this)
        AllBinary.setFrame(this, AllBinary.getSize(this) - (1 % Int32))
        nothing
end

function newBottomToTopImageAnimation(image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(BottomToTopImageAnimation)
    this = BottomToTopImageAnimation()
    initBottomToTopImageAnimation(this, image, animationBehavior)
    this
end


function nextFrame(this::BottomToTopImageAnimation)
        jSuperInvoke(AllBinary.previousFrame, ImageSegmentAnimation, this)
        AllBinary.update(this)
        nothing
end


function previousFrame(this::BottomToTopImageAnimation)
        jSuperInvoke(AllBinary.nextFrame, ImageSegmentAnimation, this)
        AllBinary.update(this)
        nothing
end


function setFrame(this::BottomToTopImageAnimation, index)
        jSuperInvoke(AllBinary.setFrame, ImageSegmentAnimation, this, index)
        AllBinary.update(this)
        nothing
end


function update(this::BottomToTopImageAnimation)
        this.startHeight = jDivide(AllBinary.getDrawHeight(this) * AllBinary.getFrame(this), AllBinary.getSize(this))
        this.currentHeight = AllBinary.getDrawHeight(this) - this.startHeight
        nothing
end


function paintXY(this::BottomToTopImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawRegion(graphics, AllBinary.getImage(this), AllBinary.getStartX(this), this.startHeight, AllBinary.getDrawWidth(this), this.currentHeight, staticGet_TRANS_NONE(Sprite), x, y + this.startHeight, this.anchor)
        nothing
end

