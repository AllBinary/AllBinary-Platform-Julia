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

# extends ImageSegmentAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TopToBottomImageAnimation <: JObject
    currentHeight::Int32
    anchor::Int32
    TopToBottomImageAnimation() = new(Int32(0), Int32(0))
end


function initFieldsTopToBottomImageAnimation(this::TopToBottomImageAnimation)
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initTopToBottomImageAnimation(this::TopToBottomImageAnimation, image::jOverloadType(:Image), sequenceArray, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageSegmentAnimation, this, image, sequenceArray, animationBehavior)
        initFieldsTopToBottomImageAnimation(this)
        this.currentHeight = (0 % Int32)
        if AllBinary.getSequence(this)[(0 % Int32) + 1] == -(1 % Int32)
            AllBinary.setFrame(this, AllBinary.getSize(this) - (1 % Int32))
        end
        nothing
end

function newTopToBottomImageAnimation(image::jOverloadType(:Image), sequenceArray, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(TopToBottomImageAnimation)
    this = TopToBottomImageAnimation()
    initTopToBottomImageAnimation(this, image, sequenceArray, animationBehavior)
    this
end


function nextFrame(this::TopToBottomImageAnimation)
        if AllBinary.getSequence(this)[(0 % Int32) + 1] == -(1 % Int32)
            jSuperInvoke(AllBinary.previousFrame, ImageSegmentAnimation, this)
        else
            jSuperInvoke(AllBinary.nextFrame, ImageSegmentAnimation, this)
        end
        AllBinary.update(this)
        nothing
end


function previousFrame(this::TopToBottomImageAnimation)
        if AllBinary.getSequence(this)[(0 % Int32) + 1] == -(1 % Int32)
            jSuperInvoke(AllBinary.nextFrame, ImageSegmentAnimation, this)
        else
            jSuperInvoke(AllBinary.previousFrame, ImageSegmentAnimation, this)
        end
        AllBinary.update(this)
        nothing
end


function setFrame(this::TopToBottomImageAnimation, index)
        jSuperInvoke(AllBinary.setFrame, ImageSegmentAnimation, this, index)
        AllBinary.update(this)
        nothing
end


function update(this::TopToBottomImageAnimation)
        this.currentHeight = jDivide(AllBinary.getDrawHeight(this) * AllBinary.getFrame(this), AllBinary.getSize(this))
        nothing
end


function paintXY(this::TopToBottomImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawRegion(graphics, AllBinary.getImage(this), AllBinary.getStartX(this), AllBinary.getStartY(this), AllBinary.getDrawWidth(this), this.currentHeight, staticGet_TRANS_NONE(Sprite), x, y, this.anchor)
        nothing
end

