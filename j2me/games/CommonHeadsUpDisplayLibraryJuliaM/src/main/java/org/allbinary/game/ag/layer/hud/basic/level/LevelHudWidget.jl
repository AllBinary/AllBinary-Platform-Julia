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
# package org.allbinary.game.ag.layer.hud.basic.level
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-interfaces LevelHudWidget PaintableInterface

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LevelHudWidget <: JObject
    level::Int32
    maxlevel::Int32
    levelString::Any
    levelNumberCharArray::Any
    levelNumberTotalDigits::Int32
    offset::Int32
    primitiveLongUtil::Any
    LevelHudWidget() = new(Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0), nothing)
end


function initFieldsLevelHudWidget(this::LevelHudWidget)
    
    
    
    this.levelNumberCharArray = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    
    
    
    nothing
end


function createHud(::Type{LevelHudWidget}, maxlevel, location, direction)
        return AllBinary.newLevelHudWidget(maxlevel, location, direction)
end


function initLevelHudWidget(this::LevelHudWidget, maxlevel, location, direction)
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), AllBinary.getInstance(BasicColorFactory).GREY)
        initFieldsLevelHudWidget(this)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, (1000 % Int32))
        local LEVEL = "Lv "
        this.levelString = jToCharArray(LEVEL)
        this.maxlevel = maxlevel
        this.level = maxlevel
        AllBinary.update(this)
        this.updateMaxHeight = (14 % Int32)
        nothing
end

function newLevelHudWidget(maxlevel, location, direction)
    initializeJavaClass(LevelHudWidget)
    this = LevelHudWidget()
    initLevelHudWidget(this, maxlevel, location, direction)
    this
end


function updateMeasurement(this::LevelHudWidget, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.updateMaxWidth = AllBinary.getSize(font) * (4 % Int32)
        this.offset = jAdd(AllBinary.charsWidth(font, this.levelString, (0 % Int32), jArrayLength(this.levelString)), AllBinary.getSize(font))
        jSuperInvoke(AllBinary.updateMeasurement, BasicHud, this, graphics)
        nothing
end


function update(this::LevelHudWidget)
        this.levelNumberCharArray = AllBinary.getCharArray(this.primitiveLongUtil, this.level)
        this.levelNumberTotalDigits = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
        nothing
end


function setLevel(this::LevelHudWidget, level)
        this.level = level
        AllBinary.update(this)
        nothing
end


function nextLevel(this::LevelHudWidget)
        this.level += Int32(1)
        AllBinary.update(this)
        nothing
end


function previousLevel(this::LevelHudWidget)
        this.level -= Int32(1)
        if this.level < (0 % Int32)
            this.level = (0 % Int32)
        end
        AllBinary.update(this)
        nothing
end


function isComplete(this::LevelHudWidget)
        if this.level <= this.maxlevel
            return false
        else
            return true
        end
end


function paint(this::LevelHudWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintDX, BasicHud, this, graphics, this.levelString, (0 % Int32), jArrayLength(this.levelString), this.levelNumberCharArray, (0 % Int32), this.levelNumberTotalDigits, this.offset)
        nothing
end


function paintThreed(this::LevelHudWidget, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

