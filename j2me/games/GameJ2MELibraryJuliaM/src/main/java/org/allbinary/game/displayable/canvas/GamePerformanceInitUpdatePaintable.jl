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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.canvas.GameStatisticsFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-interfaces GamePerformanceInitUpdatePaintable UpdateMyFontInterface

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GamePerformanceInitUpdatePaintable <: JObject
    halfHeight::Int32
    yArray::Any
    myFontProcessor::Any
    baseRefreshHelperCharArray::Any
    defaultStringWidth::Int32
    RED::Int32
    GamePerformanceInitUpdatePaintable() = new(Int32(0), nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsGamePerformanceInitUpdatePaintable(this::GamePerformanceInitUpdatePaintable)
    this.halfHeight = AllBinary.getLastHalfHeight(AllBinary.getInstance(DisplayInfoSingleton))
    this.yArray = Int32[this.halfHeight + (30 % Int32), this.halfHeight + (30 % Int32), this.halfHeight + (30 % Int32) + (15 % Int32), this.halfHeight + (30 % Int32) + (15 % Int32), this.halfHeight + (30 % Int32) + (30 % Int32), this.halfHeight + (30 % Int32) + (30 % Int32), this.halfHeight + (30 % Int32) + (45 % Int32), this.halfHeight + (30 % Int32) + (45 % Int32)]
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.baseRefreshHelperCharArray = jNewArrayOf(Vector{UInt16}, (0 % Int32), () -> jNewArray(UInt16, (0 % Int32), UInt16(0)))
    
    this.RED = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED)
    nothing
end

function initGamePerformanceInitUpdatePaintable(this::GamePerformanceInitUpdatePaintable)
    jInitBase(:InitUpdatePaintable, this)
    initFieldsGamePerformanceInitUpdatePaintable(this)
end

function newGamePerformanceInitUpdatePaintable()
    this = GamePerformanceInitUpdatePaintable()
    initGamePerformanceInitUpdatePaintable(this)
    this
end


function updateMeasurement(this::GamePerformanceInitUpdatePaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.defaultStringWidth = AllBinary.defaultStringWidth(MyFontProcessor, font, (2 % Int32))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function init(this::GamePerformanceInitUpdatePaintable)
        nothing
        nothing
end


function update(this::GamePerformanceInitUpdatePaintable)
        this.baseRefreshHelperCharArray = AllBinary.to2DCharArray(AllBinary.getInstance(GameStatisticsFactory))
        nothing
end


function paint(this::GamePerformanceInitUpdatePaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.setColor(graphics, this.RED)
        local charArray = nothing
        local charArray2 = nothing
        local size2::Int32 = Int32(0)
        local size3::Int32 = Int32(0)
        local size::Int32 = jArrayLength(this.baseRefreshHelperCharArray) - (2 % Int32)
        let
            local index::Int32 = size
            while index >= (0 % Int32)
            try
            charArray = this.baseRefreshHelperCharArray[index + 1]
            charArray2 = this.baseRefreshHelperCharArray[index + (1 % Int32) + 1]
            size2 = jArrayLength(charArray)
            size3 = jArrayLength(charArray2)
            AllBinary.drawChars(graphics, charArray, (0 % Int32), size2, (0 % Int32), this.yArray[index + 1], (0 % Int32))
            AllBinary.drawChars(graphics, charArray2, (0 % Int32), size3, size2 * this.defaultStringWidth, this.yArray[index + (1 % Int32) + 1], (0 % Int32))
            finally
                index -= (2 % Int32)
            end
            end
        end
        nothing
end

