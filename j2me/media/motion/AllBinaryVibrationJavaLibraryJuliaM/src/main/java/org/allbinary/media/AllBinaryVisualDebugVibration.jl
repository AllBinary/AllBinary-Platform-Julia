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
# package org.allbinary.media
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces AllBinaryVisualDebugVibration UpdateMyFontInterface

# extends AllBinaryVibrationME: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryVisualDebugVibration <: JObject
    displayInfoSingleton::Any
    timeDelayHelper::Any
    VIBRATING::Any
    myFontProcessor::Any
    anchor::Int32
    width::Int32
    AllBinaryVisualDebugVibration() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsAllBinaryVisualDebugVibration(this::AllBinaryVisualDebugVibration)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.timeDelayHelper = AllBinary.newTimeDelayHelper(staticGet_MAX_VALUE(Integer))
    this.VIBRATING = "Vibrating"
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    
    nothing
end

function initAllBinaryVisualDebugVibration(this::AllBinaryVisualDebugVibration)
    jInitBase(:AllBinaryVibrationME, this)
    initFieldsAllBinaryVisualDebugVibration(this)
end

function newAllBinaryVisualDebugVibration()
    this = AllBinaryVisualDebugVibration()
    initAllBinaryVisualDebugVibration(this)
    this
end


function updateMeasurement(this::AllBinaryVisualDebugVibration, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.width = AllBinary.stringWidth(font, this.VIBRATING)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function vibrate(this::AllBinaryVisualDebugVibration, duration, type_, volume)
        this.timeDelayHelper.delay = duration
        nothing
end


function paint(this::AllBinaryVisualDebugVibration, graphics::jOverloadType(:Graphics))
        if AllBinary.isTimeTNT(this.timeDelayHelper)
            this.timeDelayHelper.delay = staticGet_MAX_VALUE(Integer)
            AllBinary.process(this.myFontProcessor, graphics)
            AllBinary.drawString(graphics, this.VIBRATING, AllBinary.getLastHalfWidth(this.displayInfoSingleton) - (this.width >> (1 % Int32)), (0 % Int32), this.anchor)
        end
        nothing
end

