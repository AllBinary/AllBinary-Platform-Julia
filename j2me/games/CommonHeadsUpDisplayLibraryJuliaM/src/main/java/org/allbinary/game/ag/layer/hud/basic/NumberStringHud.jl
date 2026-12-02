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
# package org.allbinary.game.ag.layer.hud.basic
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.game.graphics.hud.BasicHudFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.logic.math.PrimitiveLongSingleton
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-interfaces NumberStringHud PaintableInterface

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NumberStringHud <: JObject
    primitiveLongUtil::Any
    prependString::Any
    PREPEND_STRING::Any
    value::Int32
    max::Int32
    offset::Int32
    valueString::Any
    valueTotalDigits::Int32
    NumberStringHud() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, Int32(0))
end


function initFieldsNumberStringHud(this::NumberStringHud)
    
    
    
    
    
    
    
    
    nothing
end


function initNumberStringHud(this::NumberStringHud, prependString, max, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
        jInitBase(:BasicHud, this, location, direction, bufferZone, basicColor)
        initFieldsNumberStringHud(this)
        this.prependString = prependString
        this.PREPEND_STRING = jToCharArray(prependString)
        this.valueString = AllBinary.getInstance(PrimitiveLongSingleton).NUMBER_CHAR_ARRAYS[(0 % Int32) + 1]
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, max + (1 % Int32))
        this.max = max
        this.value = (0 % Int32)
        if direction == (0 % Int32)
            throw(jNewException("RuntimeException", AllBinary.getInstance(BasicHudFactory).DIRECTION_EXCEPTION))
        end
        nothing
end

function newNumberStringHud(prependString, max, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(NumberStringHud)
    this = NumberStringHud()
    initNumberStringHud(this, prependString, max, location, direction, bufferZone, basicColor)
    this
end


function updateMeasurement(this::NumberStringHud, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.offset = jAdd(AllBinary.stringWidth(font, this.prependString), AllBinary.defaultCharWidth(MyFontProcessor, font))
        jSuperInvoke(AllBinary.updateMeasurement, BasicHud, this, graphics)
        nothing
end


function get(this::NumberStringHud)
        return this.value
end


function add(this::NumberStringHud, value)
        AllBinary.set(this, this.value + value)
        nothing
end


function set(this::NumberStringHud, value)
        this.value = value
        if this.value > this.max
            this.value = (0 % Int32)
        end
        this.valueString = AllBinary.getCharArray(this.primitiveLongUtil, this.value)
        this.valueTotalDigits = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
        nothing
end


function reduce(this::NumberStringHud, value)
        AllBinary.set(this, this.value - value)
        nothing
end


function paint(this::NumberStringHud, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintDX, BasicHud, this, graphics, this.PREPEND_STRING, (0 % Int32), jArrayLength(this.PREPEND_STRING), this.valueString, (0 % Int32), this.valueTotalDigits, this.offset)
        nothing
end


function paintXY(this::NumberStringHud, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.process(this.myFontProcessor, graphics)
        local charArray = this.PREPEND_STRING
        local len::Int32 = jArrayLength(this.PREPEND_STRING)
        local charArray2 = this.valueString
        local len2::Int32 = this.valueTotalDigits
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this))
        AllBinary.drawChars(graphics, charArray, (0 % Int32), len, x, y, (0 % Int32))
        AllBinary.drawChars(graphics, charArray2, (0 % Int32), len2, x - this.offset, y, (0 % Int32))
        nothing
end


function paintThreed(this::NumberStringHud, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

