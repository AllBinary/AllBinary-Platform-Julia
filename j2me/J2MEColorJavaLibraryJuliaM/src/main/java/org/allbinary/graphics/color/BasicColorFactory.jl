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
# package org.allbinary.graphics.color
# java-import jsinterop.annotations.JsType
# java-import org.allbinary.logic.string.StringUtil
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsProperty

mutable struct BasicColorFactory <: JObject
    NULL_COLOR::Any
    TAN::Any
    SKIN_PINK::Any
    RED::Any
    LIGHT_RED::Any
    DARK_GREEN::Any
    GREEN::Any
    LIGHT_GREEN::Any
    PURPLE::Any
    BLUE::Any
    LIGHT_BLUE::Any
    VERY_LIGHT_BLUE::Any
    PUCE::Any
    AQUA::Any
    YELLOW::Any
    PINK::Any
    BLACK::Any
    GREY::Any
    LIGHT_GREY::Any
    DARK_GREY::Any
    ORANGE::Any
    BROWN::Any
    WHITE::Any
    TRANSPARENT_COLOR::Any
    TRANSPARENT_GREY::Any
    TRANSPARENT_BLACK::Any
    TRANSPARENT_RED::Any
    CLEAR_COLOR::Any
    BORDER_COLOR::Any
    BasicColorFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const BasicColorFactory_instanceValue = Ref{Any}(nothing)
const BasicColorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicColorFactory})
    if !BasicColorFactory_instanceSet[]
        BasicColorFactory_instanceSet[] = true
        BasicColorFactory_instanceValue[] = AllBinary.newBasicColorFactory()
    end
    BasicColorFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicColorFactory}, value)
    BasicColorFactory_instanceSet[] = true
    BasicColorFactory_instanceValue[] = value
end

function initFieldsBasicColorFactory(this::BasicColorFactory)
    this.NULL_COLOR = AllBinary.createInstanceARGB(this, (255 % Int32), (255 % Int32), (255 % Int32), (255 % Int32), "null color")
    this.TAN = AllBinary.createInstance(this, (0xE9D8B5 % Int32))
    this.SKIN_PINK = AllBinary.createInstance(this, (0xFDCECE % Int32))
    this.RED = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0xFF0000 % Int32), "red")
    this.LIGHT_RED = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0xFFA0A0 % Int32), "light red")
    this.DARK_GREEN = AllBinary.createInstance(this, (0x00FF00 % Int32))
    this.GREEN = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0x00DD00 % Int32), "green")
    this.LIGHT_GREEN = AllBinary.createInstance(this, (0x007700 % Int32))
    this.PURPLE = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0x400040 % Int32), "purple")
    this.BLUE = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0x0000FF % Int32), "blue")
    this.LIGHT_BLUE = AllBinary.createInstance(this, (0x00aaff % Int32))
    this.VERY_LIGHT_BLUE = AllBinary.createInstance(this, (0x000033 % Int32))
    this.PUCE = AllBinary.createInstance(this, (0xFF00AA % Int32))
    this.AQUA = AllBinary.createInstance(this, (0x00FFFF % Int32))
    this.YELLOW = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0xFFFF00 % Int32), "yellow")
    this.PINK = AllBinary.createInstance(this, (0xFF00FF % Int32))
    this.BLACK = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0x000000 % Int32), "black")
    this.GREY = AllBinary.createInstanceAN(this, AllBinary.getInstance(BasicColorUtil).ALPHA, (0xAAAAAA % Int32), "grey")
    this.LIGHT_GREY = AllBinary.createInstance(this, (0xC0C0C0 % Int32))
    this.DARK_GREY = AllBinary.createInstance(this, (0x404040 % Int32))
    this.ORANGE = AllBinary.createInstance(this, (0xe07718 % Int32))
    this.BROWN = AllBinary.createInstance(this, (0x956B00 % Int32))
    this.WHITE = AllBinary.createInstance(this, (0xFFFFFF % Int32))
    this.TRANSPARENT_COLOR = AllBinary.createInstanceAN(this, (0x00000000 % Int32), (0x000000 % Int32), AllBinary.getInstance(StringUtil).EMPTY_STRING)
    this.TRANSPARENT_GREY = AllBinary.createInstanceAN(this, (0x52000000 % Int32), (0xECECEC % Int32), AllBinary.getInstance(StringUtil).EMPTY_STRING)
    this.TRANSPARENT_BLACK = AllBinary.createInstanceAN(this, (0x52000000 % Int32), (0x000000 % Int32), AllBinary.getInstance(StringUtil).EMPTY_STRING)
    this.TRANSPARENT_RED = AllBinary.createInstanceAN(this, (0x52000000 % Int32), (0xFF0000 % Int32), AllBinary.getInstance(StringUtil).EMPTY_STRING)
    this.CLEAR_COLOR = this.BLACK
    this.BORDER_COLOR = this.WHITE
    nothing
end

function initBasicColorFactory(this::BasicColorFactory)
    initFieldsBasicColorFactory(this)
end

function newBasicColorFactory()
    this = BasicColorFactory()
    initBasicColorFactory(this)
    this
end


function getInstance(::Type{BasicColorFactory})
        return staticGet_instance(BasicColorFactory)
end


function createInstance(this::BasicColorFactory, value)
        return AllBinary.newBasicColor(AllBinary.getInstance(BasicColorUtil).ALPHA, value, AllBinary.getInstance(StringUtil).EMPTY_STRING)
end


function createInstanceA(this::BasicColorFactory, alphaValue, value)
        return AllBinary.newBasicColor(alphaValue, value, AllBinary.getInstance(StringUtil).EMPTY_STRING)
end


function createInstanceAN(this::BasicColorFactory, alphaValue, value, name)
        return AllBinary.newBasicColor(alphaValue, value, name)
end


function createInstanceARGB(this::BasicColorFactory, alphaValue, r, g, b, name)
        local ALPHA_MASK::Int32 = (0xFF000000 % Int32)
        return AllBinary.newBasicColor(alphaValue, ((alphaValue << (24 % Int32)) & ALPHA_MASK) + ((r << (16 % Int32)) & (0x00FF0000 % Int32)) + ((g << (8 % Int32)) & (0x0000FF00 % Int32)) + (b & (0x000000FF % Int32)), AllBinary.getInstance(StringUtil).EMPTY_STRING)
end

