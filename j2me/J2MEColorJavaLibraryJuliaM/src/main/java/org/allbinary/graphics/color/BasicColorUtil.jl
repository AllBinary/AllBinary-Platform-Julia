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

mutable struct BasicColorUtil <: JObject
    ZERO_ARRAY::Any
    ALPHA::Int32
    isAlpha::Bool
    ffOpaque::Bool
    BasicColorUtil() = new(nothing, Int32(0), false, false)
end

const BasicColorUtil_instanceValue = Ref{Any}(nothing)
const BasicColorUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicColorUtil})
    if !BasicColorUtil_instanceSet[]
        BasicColorUtil_instanceSet[] = true
        BasicColorUtil_instanceValue[] = AllBinary.newBasicColorUtil()
    end
    BasicColorUtil_instanceValue[]
end
function staticSet_instance(::Type{BasicColorUtil}, value)
    BasicColorUtil_instanceSet[] = true
    BasicColorUtil_instanceValue[] = value
end

function initFieldsBasicColorUtil(this::BasicColorUtil)
    this.ZERO_ARRAY = jNewArray(Any, (0 % Int32), nothing)
    this.ALPHA = (0xFF000000 % Int32)
    this.isAlpha = true
    this.ffOpaque = true
    nothing
end

function initBasicColorUtil(this::BasicColorUtil)
    initFieldsBasicColorUtil(this)
end

function newBasicColorUtil()
    this = BasicColorUtil()
    initBasicColorUtil(this)
    this
end


function getInstance(::Type{BasicColorUtil})
        return staticGet_instance(BasicColorUtil)
end


function getRGB(this::BasicColorUtil, red, green, blue)
        local value::Int32 = (0 % Int32)
        if this.isAlpha
            if this.ffOpaque
                value = this.ALPHA
            end
        end
        value = (red << (16 % Int32)) | value
        value = (green << (8 % Int32)) | value
        value = blue | value
        return value
end


function getARGB(this::BasicColorUtil, alphaValue, r, g, b)
        return ((alphaValue << (24 % Int32)) & this.ALPHA) + ((r << (16 % Int32)) & (0x00FF0000 % Int32)) + ((g << (8 % Int32)) & (0x0000FF00 % Int32)) + (b & (0x000000FF % Int32))
end


function get(this::BasicColorUtil, alphaValue, color)
        return ((alphaValue << (24 % Int32)) & this.ALPHA) + color
end


function invert(this::BasicColorUtil, color)
        return ((0xFFFFFF % Int32) - color) | this.ALPHA
end

