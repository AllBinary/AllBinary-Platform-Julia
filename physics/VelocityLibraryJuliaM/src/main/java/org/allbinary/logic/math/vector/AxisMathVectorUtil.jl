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
# package org.allbinary.logic.math.vector
# java-import org.allbinary.math.NoDecimalTrigTable

mutable struct AxisMathVectorUtil <: JObject
    noDecimalTrigTable::Any
    AxisMathVectorUtil() = new(nothing)
end

const AxisMathVectorUtil_instanceValue = Ref{Any}(nothing)
const AxisMathVectorUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{AxisMathVectorUtil})
    if !AxisMathVectorUtil_instanceSet[]
        AxisMathVectorUtil_instanceSet[] = true
        AxisMathVectorUtil_instanceValue[] = AllBinary.newAxisMathVectorUtil()
    end
    AxisMathVectorUtil_instanceValue[]
end
function staticSet_instance(::Type{AxisMathVectorUtil}, value)
    AxisMathVectorUtil_instanceSet[] = true
    AxisMathVectorUtil_instanceValue[] = value
end

function initFieldsAxisMathVectorUtil(this::AxisMathVectorUtil)
    this.noDecimalTrigTable = AllBinary.getInstance(NoDecimalTrigTable)
    nothing
end

function initAxisMathVectorUtil(this::AxisMathVectorUtil)
    initFieldsAxisMathVectorUtil(this)
end

function newAxisMathVectorUtil()
    this = AxisMathVectorUtil()
    initAxisMathVectorUtil(this)
    this
end


function getInstance(::Type{AxisMathVectorUtil})
        return staticGet_instance(AxisMathVectorUtil)
end


function calculateX(this::AxisMathVectorUtil, magnitude, angle)
        return jDivide(magnitude * AllBinary.cos(this.noDecimalTrigTable, angle), (10 % Int32))
end


function calculateY(this::AxisMathVectorUtil, magnitude, angle)
        return jDivide(magnitude * AllBinary.sin(this.noDecimalTrigTable, angle), (10 % Int32))
end


function calculateZ(this::AxisMathVectorUtil, magnitude, otherAngle)
        return jDivide(magnitude * AllBinary.sin(this.noDecimalTrigTable, otherAngle), (10 % Int32))
end

