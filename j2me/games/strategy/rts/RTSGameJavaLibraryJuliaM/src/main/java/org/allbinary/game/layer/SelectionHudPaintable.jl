#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-import org.allbinary.input.motion.button.CommonButtons
# java-import org.allbinary.input.motion.button.TouchButtonLocationHelper
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-interfaces SelectionHudPaintable UpdateMyFontInterface

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectionHudPaintable <: JObject
    y::Int32
    primitiveLongUtil_pSelectionHudPaintable::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    x_pSelectionHudPaintable::Int32
    textX::Int32
    imageX::Int32
    basicColor_pSelectionHudPaintable::Any
    color_pSelectionHudPaintable::Int32
    width_pSelectionHudPaintable::Int32
    height_pSelectionHudPaintable::Int32
    name_pSelectionHudPaintable::Any
    animationInterface_pSelectionHudPaintable::Any
    backgroundColor_pSelectionHudPaintable::Int32
    SelectionHudPaintable() = new(Int32(0), nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, Int32(0), Int32(0), Int32(0), nothing, nothing, Int32(0))
end


function initFieldsSelectionHudPaintable(this::SelectionHudPaintable)
    this.y = jAdd(AllBinary.getInstance(CommonButtons).STANDARD_BUTTON_SIZE, (17 % Int32))
    
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    
    
    
    this.basicColor_pSelectionHudPaintable = AllBinary.getInstance(BasicColorFactory).BLACK
    
    
    
    this.name_pSelectionHudPaintable = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.animationInterface_pSelectionHudPaintable = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
    this.backgroundColor_pSelectionHudPaintable = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREY)
    nothing
end


function initSelectionHudPaintable(this::SelectionHudPaintable)
        jInitBase(:InitUpdatePaintable, this)
        initFieldsSelectionHudPaintable(this)
        AllBinary.update(this)
        this.primitiveLongUtil_pSelectionHudPaintable = AllBinary.createPowerOfTen(PrimitiveLongUtil, (10000 % Int32))
        nothing
end

function newSelectionHudPaintable()
    initializeJavaClass(SelectionHudPaintable)
    this = SelectionHudPaintable()
    initSelectionHudPaintable(this)
    this
end


function updateMeasurement(this::SelectionHudPaintable, graphics::jOverloadType(:Graphics))
        local commonButtons = AllBinary.getInstance(CommonButtons)
        local font = AllBinary.getFont(graphics)
        AllBinary.setHeight(this, jAdd(commonButtons.STANDARD_BUTTON_SIZE, AllBinary.getHeight(font)))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function update(this::SelectionHudPaintable)
        local commonButtons = AllBinary.getInstance(CommonButtons)
        local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
        local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        this.x_pSelectionHudPaintable = jAdd(commonButtons.STANDARD_BUTTON_SIZE, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper))
        this.textX = AllBinary.getX(this) + (4 % Int32)
        this.width_pSelectionHudPaintable = AllBinary.getLastWidth(displayInfoSingleton) - AllBinary.getX(this) * (2 % Int32)
        this.imageX = jAdd(AllBinary.getWidth(this), AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper)) - (10 % Int32)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function updateSelectionInfo(this::SelectionHudPaintable)
        nothing
        nothing
end


function updateInfo(this::SelectionHudPaintable)
        nothing
        nothing
end


function getPrimitiveLongUtil(this::SelectionHudPaintable)
        return this.primitiveLongUtil_pSelectionHudPaintable
end


function setAnimationInterface(this::SelectionHudPaintable, animationInterface::jOverloadType(:Animation))
        this.animationInterface_pSelectionHudPaintable = animationInterface
        nothing
end


function getAnimationInterface(this::SelectionHudPaintable)
        return this.animationInterface_pSelectionHudPaintable
end


function setName(this::SelectionHudPaintable, name)
        this.name_pSelectionHudPaintable = name
        nothing
end


function getName(this::SelectionHudPaintable)
        return this.name_pSelectionHudPaintable
end


function setBasicColorP(this::SelectionHudPaintable, basicColor::jOverloadType(:BasicColor))
        this.basicColor_pSelectionHudPaintable = basicColor
        AllBinary.setColor(this, AllBinary.intValue(basicColor))
        nothing
end


function getBasicColorP(this::SelectionHudPaintable)
        return this.basicColor_pSelectionHudPaintable
end


function setColor(this::SelectionHudPaintable, color)
        this.color_pSelectionHudPaintable = color
        nothing
end


function getColor(this::SelectionHudPaintable)
        return this.color_pSelectionHudPaintable
end


function getWidth(this::SelectionHudPaintable)
        return this.width_pSelectionHudPaintable
end


function setHeight(this::SelectionHudPaintable, height)
        this.height_pSelectionHudPaintable = height
        nothing
end


function getHeight(this::SelectionHudPaintable)
        return this.height_pSelectionHudPaintable
end


function getX(this::SelectionHudPaintable)
        return this.x_pSelectionHudPaintable
end


function paint(this::SelectionHudPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.setColor(graphics, this.backgroundColor_pSelectionHudPaintable)
        AllBinary.drawRect(graphics, AllBinary.getX(this), this.y, AllBinary.getWidth(this), AllBinary.getHeight(this))
        AllBinary.setColor(graphics, AllBinary.getColor(this))
        AllBinary.drawString(graphics, AllBinary.getName(this), this.textX, this.y, (0 % Int32))
        nothing
end

