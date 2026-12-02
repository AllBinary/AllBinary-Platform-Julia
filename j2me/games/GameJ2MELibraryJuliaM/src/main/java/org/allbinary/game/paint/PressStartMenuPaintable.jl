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
# package org.allbinary.game.paint
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.AppletUtil
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.input.motion.button.TouchScreenFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces PressStartMenuPaintable UpdateMyFontInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PressStartMenuPaintable <: JObject
    displayInfo::Any
    PRESS_START::Any
    KEY_START::Any
    MENU_START::Any
    myFontProcessor::Any
    startString::Any
    timeDelayHelper::Any
    flash::Bool
    anchor::Int32
    beginWidth::Int32
    line::Int32
    PressStartMenuPaintable() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, Int32(0), Int32(0), Int32(0))
end


function initFieldsPressStartMenuPaintable(this::PressStartMenuPaintable)
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    this.PRESS_START = "Press Screen To Start"
    this.KEY_START = "Press or Click F2 To Begin"
    this.MENU_START = "Press Start From The Menu To Begin"
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.startString = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((1100 % Int32))
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    
    
    nothing
end


function initPressStartMenuPaintable(this::PressStartMenuPaintable)
        jInitBase(:Paintable, this)
        initFieldsPressStartMenuPaintable(this)
        if AllBinary.isTouch(AllBinary.getInstance(TouchScreenFactory))
            this.startString = this.PRESS_START
        elseif AllBinary.isAppletLoader(AppletUtil, this)
            this.startString = this.KEY_START
        else
            this.startString = this.MENU_START
        end
        nothing
end

function newPressStartMenuPaintable()
    initializeJavaClass(PressStartMenuPaintable)
    this = PressStartMenuPaintable()
    initPressStartMenuPaintable(this)
    this
end


function updateMeasurement(this::PressStartMenuPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.beginWidth = (AllBinary.stringWidth(AllBinary.getFont(graphics), this.startString) >> (1 % Int32))
        this.line = jAdd(((4 % Int32) * AllBinary.defaultCharWidth(MyFontProcessor, font)), (AllBinary.getHeight(font) >> (1 % Int32)))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::PressStartMenuPaintable, graphics::jOverloadType(:Graphics))
        if AllBinary.isTimeTNT(this.timeDelayHelper)
            if AllBinary.isFlash(this)
                AllBinary.setFlash(this, false)
            else
                AllBinary.setFlash(this, true)
            end
        end
        if AllBinary.isFlash(this)
            AllBinary.process(this.myFontProcessor, graphics)
            AllBinary.drawString(graphics, this.startString, AllBinary.getLastHalfWidth(this.displayInfo) - this.beginWidth, AllBinary.getLastHeight(this.displayInfo) - this.line, this.anchor)
        end
        nothing
end


function setFlash(this::PressStartMenuPaintable, flash)
        this.flash = flash
        nothing
end


function isFlash(this::PressStartMenuPaintable)
        return this.flash
end

