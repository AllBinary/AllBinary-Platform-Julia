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
# package org.allbinary.animation.vector
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.graphics.color.BasicColor

# extends CircleAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedCircleAnimation <: JObject
    xAdjustment::Int32
    yAdjustment::Int32
    AdjustedCircleAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedCircleAnimation(this::AdjustedCircleAnimation)
    
    
    nothing
end


function createAnimation(::Type{AdjustedCircleAnimation}, width, height, xAdjustment, yAdjustment, basicColor::jOverloadType(:BasicColor))
        local adjustedCircleAnimation = AllBinary.newAdjustedCircleAnimation(width, height, basicColor)
        AllBinary.initXY(adjustedCircleAnimation, xAdjustment, yAdjustment)
        return adjustedCircleAnimation
end


function createW(::Type{AdjustedCircleAnimation}, width, height, innerWidth, basicColor::jOverloadType(:BasicColor))
        local adjustedCircleAnimation = AllBinary.newAdjustedCircleAnimation(width, height, basicColor)
        AllBinary.init(adjustedCircleAnimation, innerWidth)
        return adjustedCircleAnimation
end


function initAdjustedCircleAnimation(this::AdjustedCircleAnimation, width, height, basicColor::jOverloadType(:BasicColor))
        jInitBase(:CircleAnimation, this, width, height, basicColor)
        initFieldsAdjustedCircleAnimation(this)
        nothing
end

function newAdjustedCircleAnimation(width, height, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(AdjustedCircleAnimation)
    this = AdjustedCircleAnimation()
    initAdjustedCircleAnimation(this, width, height, basicColor)
    this
end


function initXY(this::AdjustedCircleAnimation, xAdjustment, yAdjustment)
        this.xAdjustment = xAdjustment
        this.yAdjustment = yAdjustment
        nothing
end


function init(this::AdjustedCircleAnimation, innerWidth)
        if AllBinary.isAndroid(AndroidUtil)
            local widthPortion::Int32 = (jDivide(((jDivide(innerWidth, (3 % Int32))) * (10 % Int32)), (7 % Int32)))
            this.xAdjustment = -((this.width >> (1 % Int32)) - widthPortion)
            this.yAdjustment = this.xAdjustment
        else
            this.xAdjustment = -((this.width >> (1 % Int32)) - innerWidth)
            this.yAdjustment = this.xAdjustment
        end
        nothing
end


function paintXY(this::AdjustedCircleAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
        AllBinary.drawArc(graphics, x + this.xAdjustment, y + this.yAdjustment, this.width, this.height, (0 % Int32), this.TOTAL_ANGLE)
        nothing
end

