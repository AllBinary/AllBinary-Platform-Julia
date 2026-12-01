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

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectionHudPaintable <: JObject
    y::Int32
    primitiveLongUtil::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    x::Int32
    textX::Int32
    imageX::Int32
    basicColor::Any
    color::Int32
    width::Int32
    height::Int32
    name::Any
    animationInterface::Any
    backgroundColor::Int32
    SelectionHudPaintable() = new()
end


function initFieldsSelectionHudPaintable(this::SelectionHudPaintable)
    this.y = Int32(0)
    this.primitiveLongUtil = nothing
    this.updateMyFontProcessor = nothing
    this.myFontProcessor = nothing
    this.x = Int32(0)
    this.textX = Int32(0)
    this.imageX = Int32(0)
    this.basicColor = nothing
    this.color = Int32(0)
    this.width = Int32(0)
    this.height = Int32(0)
    this.name = nothing
    this.animationInterface = nothing
    this.backgroundColor = Int32(0)
    this.y = AllBinary.getInstance(CommonButtons).STANDARD_BUTTON_SIZE + Int32(17)
    
    this.updateMyFontProcessor = newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.x = Int32(0)
    this.textX = Int32(0)
    this.imageX = Int32(0)
    this.basicColor = AllBinary.getInstance(BasicColorFactory).BLACK
    this.color = Int32(0)
    this.width = Int32(0)
    this.height = Int32(0)
    this.name = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0))
    this.backgroundColor = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREY)
    nothing
end


function initSelectionHudPaintable(this::SelectionHudPaintable)
        initInitUpdatePaintable(this)
        initFieldsSelectionHudPaintable(this)
        AllBinary.update(this)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, Int32(10000))
        nothing
end

function newSelectionHudPaintable()
    this = SelectionHudPaintable()
    initSelectionHudPaintable(this)
    this
end


function updateMeasurement(this::SelectionHudPaintable, graphics)
        local commonButtons = AllBinary.getInstance(CommonButtons)
        local font = AllBinary.getFont(graphics)
        AllBinary.setHeight(this, commonButtons.STANDARD_BUTTON_SIZE + AllBinary.getHeight(font))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function update(this::SelectionHudPaintable)
        local commonButtons = AllBinary.getInstance(CommonButtons)
        local touchButtonLocationHelper = newTouchButtonLocationHelper()
        local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        this.x = commonButtons.STANDARD_BUTTON_SIZE + AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper)
        this.textX = AllBinary.getX(this) + Int32(4)
        this.width = AllBinary.getLastWidth(displayInfoSingleton) - AllBinary.getX(this) * Int32(2)
        this.imageX = AllBinary.getWidth(this) + AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper) - Int32(10)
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
        return this.primitiveLongUtil
end


function setAnimationInterface(this::SelectionHudPaintable, animationInterface)
        this.animationInterface = animationInterface
        nothing
end


function getAnimationInterface(this::SelectionHudPaintable)
        return this.animationInterface
end


function setName(this::SelectionHudPaintable, name)
        this.name = name
        nothing
end


function getName(this::SelectionHudPaintable)
        return this.name
end


function setBasicColorP(this::SelectionHudPaintable, basicColor)
        this.basicColor = basicColor
        AllBinary.setColor(this, AllBinary.intValue(basicColor))
        nothing
end


function getBasicColorP(this::SelectionHudPaintable)
        return this.basicColor
end


function setColor(this::SelectionHudPaintable, color)
        this.color = color
        nothing
end


function getColor(this::SelectionHudPaintable)
        return this.color
end


function getWidth(this::SelectionHudPaintable)
        return this.width
end


function setHeight(this::SelectionHudPaintable, height)
        this.height = height
        nothing
end


function getHeight(this::SelectionHudPaintable)
        return this.height
end


function getX(this::SelectionHudPaintable)
        return this.x
end


function paint(this::SelectionHudPaintable, graphics)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.setColor(graphics, this.backgroundColor)
        AllBinary.drawRect(graphics, AllBinary.getX(this), this.y, AllBinary.getWidth(this), AllBinary.getHeight(this))
        AllBinary.setColor(graphics, AllBinary.getColor(this))
        AllBinary.drawString(graphics, AllBinary.getName(this), this.textX, this.y, Int32(0))
        nothing
end

