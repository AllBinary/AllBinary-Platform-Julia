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
# java-import javax.microedition.lcdui.Graphics

mutable struct BasicColorSetUtil <: JObject
    BasicColorSetUtil() = new()
end

const BasicColorSetUtil_instanceValue = Ref{Any}(nothing)
const BasicColorSetUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicColorSetUtil})
    if !BasicColorSetUtil_instanceSet[]
        BasicColorSetUtil_instanceSet[] = true
        BasicColorSetUtil_instanceValue[] = AllBinary.newBasicColorSetUtil()
    end
    BasicColorSetUtil_instanceValue[]
end
function staticSet_instance(::Type{BasicColorSetUtil}, value)
    BasicColorSetUtil_instanceSet[] = true
    BasicColorSetUtil_instanceValue[] = value
end

function initFieldsBasicColorSetUtil(this::BasicColorSetUtil)
    nothing
end


function getInstance(::Type{BasicColorSetUtil})
        return staticGet_instance(BasicColorSetUtil)
end


function initBasicColorSetUtil(this::BasicColorSetUtil)
        initFieldsBasicColorSetUtil(this)
        nothing
        nothing
end

function newBasicColorSetUtil()
    initializeJavaClass(BasicColorSetUtil)
    this = BasicColorSetUtil()
    initBasicColorSetUtil(this)
    this
end


function setBasicColorP(this::BasicColorSetUtil, graphics::jOverloadType(:Graphics), basicColor::jOverloadType(:BasicColor))
        AllBinary.setColor(graphics, AllBinary.intValue(basicColor))
        nothing
end


function setBasicColorP3(this::BasicColorSetUtil, graphics::jOverloadType(:Graphics), basicColor::jOverloadType(:BasicColor), value)
        AllBinary.setColor(graphics, value)
        nothing
end

