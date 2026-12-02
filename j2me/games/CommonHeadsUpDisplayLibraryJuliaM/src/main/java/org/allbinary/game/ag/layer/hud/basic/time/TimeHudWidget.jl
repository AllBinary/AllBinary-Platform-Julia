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
# package org.allbinary.game.ag.layer.hud.basic.time
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.logic.math.PrimitiveLongSingleton

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TimeHudWidget <: JObject
    TIME_STRING::Any
    TIME_CHAR_ARRAY::Any
    offset::Int32
    string::Any
    totalDigits::Int32
    timer::Any
    TimeHudWidget() = new(nothing, nothing, Int32(0), nothing, Int32(0), nothing)
end


function initFieldsTimeHudWidget(this::TimeHudWidget)
    this.TIME_STRING = "Time "
    this.TIME_CHAR_ARRAY = UInt16[UInt16('T'), UInt16('i'), UInt16('m'), UInt16('e'), UInt16(' ')]
    
    this.string = AllBinary.getInstance(PrimitiveLongSingleton).ZERO
    this.totalDigits = (1 % Int32)
    
    nothing
end


function getInstance(::Type{TimeHudWidget}, location, direction, basicColor::jOverloadType(:BasicColor), timer::jOverloadType(:HudTimer))
        return AllBinary.newTimeHudWidget(location, direction, (2 % Int32), basicColor, timer)
end


function initTimeHudWidget(this::TimeHudWidget, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor), timer::jOverloadType(:HudTimer))
        jInitBase(:BasicHud, this, location, direction, bufferZone, basicColor)
        initFieldsTimeHudWidget(this)
        this.timer = timer
        AllBinary.set(this)
        this.updateMaxHeight = (14 % Int32)
        nothing
end

function newTimeHudWidget(location, direction, bufferZone, basicColor::jOverloadType(:BasicColor), timer::jOverloadType(:HudTimer))
    initializeJavaClass(TimeHudWidget)
    this = TimeHudWidget()
    initTimeHudWidget(this, location, direction, bufferZone, basicColor, timer)
    this
end


function updateMeasurement(this::TimeHudWidget, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.updateMaxWidth = AllBinary.getSize(font) * (5 % Int32)
        this.offset = jAdd(AllBinary.stringWidth(font, this.TIME_STRING), AllBinary.defaultStringWidth(MyFontProcessor, font, (3 % Int32)))
        jSuperInvoke(AllBinary.updateMeasurement, BasicHud, this, graphics)
        nothing
end


function update(this::TimeHudWidget)
        AllBinary.update(this.timer)
        AllBinary.set(this)
        nothing
end


function set(this::TimeHudWidget)
        this.string = AllBinary.getTimeChars(this.timer)
        this.totalDigits = AllBinary.getCurrentTotalDigits(this.timer)
        nothing
end


function getTimer(this::TimeHudWidget)
        return this.timer
end


function paint(this::TimeHudWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintDX, BasicHud, this, graphics, this.TIME_CHAR_ARRAY, (0 % Int32), jArrayLength(this.TIME_CHAR_ARRAY), this.string, (0 % Int32), this.totalDigits, this.offset)
        nothing
end

