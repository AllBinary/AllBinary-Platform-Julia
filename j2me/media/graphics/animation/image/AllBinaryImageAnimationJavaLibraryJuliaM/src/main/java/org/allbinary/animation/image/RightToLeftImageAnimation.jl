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
mutable struct RightToLeftImageAnimation <: JObject
    startWidth::Int32
    currentWidth::Int32
    anchor::Int32
    RightToLeftImageAnimation() = new(Int32(0), Int32(0), Int32(0))
end


function initFieldsRightToLeftImageAnimation(this::RightToLeftImageAnimation)
    
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initRightToLeftImageAnimation(this::RightToLeftImageAnimation, image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageSegmentAnimation, this, image, AllBinary.getArrayInstance(PrimitiveIntUtil), animationBehavior)
        initFieldsRightToLeftImageAnimation(this)
        AllBinary.setFrame(this, AllBinary.getSize(this) - (1 % Int32))
        nothing
end

function newRightToLeftImageAnimation(image::jOverloadType(:Image), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(RightToLeftImageAnimation)
    this = RightToLeftImageAnimation()
    initRightToLeftImageAnimation(this, image, animationBehavior)
    this
end


function nextFrame(this::RightToLeftImageAnimation)
        jSuperInvoke(AllBinary.previousFrame, ImageSegmentAnimation, this)
        AllBinary.update(this)
        nothing
end


function previousFrame(this::RightToLeftImageAnimation)
        jSuperInvoke(AllBinary.nextFrame, ImageSegmentAnimation, this)
        AllBinary.update(this)
        nothing
end


function setFrame(this::RightToLeftImageAnimation, index)
        jSuperInvoke(AllBinary.setFrame, ImageSegmentAnimation, this, index)
        AllBinary.update(this)
        nothing
end


function update(this::RightToLeftImageAnimation)
        this.startWidth = jDivide(AllBinary.getDrawWidth(this) * AllBinary.getFrame(this), AllBinary.getSize(this))
        this.currentWidth = AllBinary.getDrawWidth(this) - this.startWidth
        nothing
end


function paintXY(this::RightToLeftImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawRegion(graphics, AllBinary.getImage(this), this.startWidth, AllBinary.getStartY(this), this.currentWidth, AllBinary.getDrawHeight(this), staticGet_TRANS_NONE(Sprite), x + this.startWidth, y, this.anchor)
        nothing
end

