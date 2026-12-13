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
# package org.allbinary.game.layer.hud.basic
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.opengles.OpenGLFeatureUtil
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.logic.math.MathUtil
# java-import org.allbinary.logic.math.PrimitiveLongSingleton
# java-import org.allbinary.logic.math.PrimitiveLongUtil

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VelocityWidget <: JObject
    KILOMETERS_PER_HOUR_STR_pVelocityWidget::Any
    totalChars_pVelocityWidget::Int32
    velocity_pVelocityWidget::Int32
    maxVelocity_pVelocityWidget::Int32
    string_pVelocityWidget::Any
    totalDigits_pVelocityWidget::Int32
    powerOfTenVelocity_pVelocityWidget::Int32
    primitiveLongUtil_pVelocityWidget::Any
    offset_pVelocityWidget::Int32
    offset2_pVelocityWidget::Int32
    VelocityWidget() = new(nothing, Int32(0), Int32(0), Int32(0), nothing, Int32(0), Int32(0), nothing, Int32(0), Int32(0))
end


function initFieldsVelocityWidget(this::VelocityWidget)
    this.KILOMETERS_PER_HOUR_STR_pVelocityWidget = UInt16[UInt16(' '), UInt16('k'), UInt16('m'), UInt16('/'), UInt16('h')]
    this.totalChars_pVelocityWidget = jArrayLength(this.KILOMETERS_PER_HOUR_STR_pVelocityWidget)
    
    
    this.string_pVelocityWidget = AllBinary.getInstance(PrimitiveLongSingleton).ZERO
    this.totalDigits_pVelocityWidget = (1 % Int32)
    
    
    this.offset_pVelocityWidget = (0 % Int32)
    this.offset2_pVelocityWidget = (0 % Int32)
    nothing
end


function initVelocityWidget(this::VelocityWidget, powerOfTenVelocity, location, direction, basicColor::jOverloadType(:BasicColor))
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), basicColor)
        initFieldsVelocityWidget(this)
        this.powerOfTenVelocity_pVelocityWidget = powerOfTenVelocity
        this.maxVelocity_pVelocityWidget = powerOfTenVelocity
        this.velocity_pVelocityWidget = (0 % Int32)
        this.primitiveLongUtil_pVelocityWidget = AllBinary.createPowerOfTen(PrimitiveLongUtil, powerOfTenVelocity)
        this.updateMaxHeight = (14 % Int32)
        nothing
end

function newVelocityWidget(powerOfTenVelocity, location, direction, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(VelocityWidget)
    this = VelocityWidget()
    initVelocityWidget(this, powerOfTenVelocity, location, direction, basicColor)
    this
end


function updateMeasurement(this::VelocityWidget, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.updateMaxWidth = AllBinary.getSize(font) * (jAdd(jAdd((5 % Int32), AllBinary.getTotalDigits(AllBinary.getInstance(MathUtil), this.powerOfTenVelocity_pVelocityWidget)), (1 % Int32)))
        jSuperInvoke(AllBinary.updateMeasurement, BasicHud, this, graphics)
        this.offset_pVelocityWidget = jAdd(AllBinary.defaultStringWidth(MyFontProcessor, font, AllBinary.getMaxDigits(this.primitiveLongUtil_pVelocityWidget)), AllBinary.defaultStringWidth(MyFontProcessor, font, (2 % Int32)))
        this.offset2_pVelocityWidget = this.offset_pVelocityWidget - AllBinary.defaultStringWidth(MyFontProcessor, font, this.totalDigits_pVelocityWidget) - AllBinary.defaultStringWidth(MyFontProcessor, font, (2 % Int32))
        nothing
end


function get(this::VelocityWidget)
        return this.velocity_pVelocityWidget
end


function add(this::VelocityWidget, value)
        AllBinary.set(this, this.velocity_pVelocityWidget + value)
        nothing
end


function set(this::VelocityWidget, value)
        local lastVelocity::Int32 = this.velocity_pVelocityWidget
        this.velocity_pVelocityWidget = value
        if this.velocity_pVelocityWidget > this.maxVelocity_pVelocityWidget
            this.velocity_pVelocityWidget = (0 % Int32)
        end
        if lastVelocity != this.velocity_pVelocityWidget
            this.string_pVelocityWidget = AllBinary.getCharArray(this.primitiveLongUtil_pVelocityWidget, this.velocity_pVelocityWidget * (18 % Int32))
            if AllBinary.isAnyThreed(AllBinary.getInstance(OpenGLFeatureUtil))
                this.totalDigits_pVelocityWidget = jAdd(AllBinary.getCurrentTotalDigits(this.primitiveLongUtil_pVelocityWidget), (1 % Int32))
            else
                this.totalDigits_pVelocityWidget = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil_pVelocityWidget)
            end
            this.myFontProcessor = this.updateMyFontProcessor
        end
        nothing
end


function reduce(this::VelocityWidget, value)
        AllBinary.set(this, this.velocity_pVelocityWidget - value)
        nothing
end


function paint(this::VelocityWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintDXY, BasicHud, this, graphics, this.string_pVelocityWidget, (0 % Int32), this.totalDigits_pVelocityWidget, this.KILOMETERS_PER_HOUR_STR_pVelocityWidget, (0 % Int32), this.totalChars_pVelocityWidget, this.offset2_pVelocityWidget, this.offset_pVelocityWidget)
        nothing
end

