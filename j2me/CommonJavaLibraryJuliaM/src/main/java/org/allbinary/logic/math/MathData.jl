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
# package org.allbinary.logic.math
# java-import org.allbinary.string.CommonPhoneStrings
# java-import org.allbinary.string.CommonSeps

mutable struct MathData <: JObject
    EQUALS::Any
    PLUS::Any
    GREATER_THAN::Any
    MINUS::Any
    DIVIDE::Any
    MULTIPLY::Any
    MathData() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const MathData_instanceValue = Ref{Any}(nothing)
const MathData_instanceSet = Ref(false)
function staticGet_instance(::Type{MathData})
    if !MathData_instanceSet[]
        MathData_instanceSet[] = true
        MathData_instanceValue[] = AllBinary.newMathData()
    end
    MathData_instanceValue[]
end
function staticSet_instance(::Type{MathData}, value)
    MathData_instanceSet[] = true
    MathData_instanceValue[] = value
end

function initFieldsMathData(this::MathData)
    
    this.PLUS = "+"
    this.GREATER_THAN = ">"
    
    
    
    nothing
end


function getInstance(::Type{MathData})
        return staticGet_instance(MathData)
end


function initMathData(this::MathData)
        initFieldsMathData(this)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        this.EQUALS = commonSeps.EQUALS
        this.MINUS = commonSeps.DASH
        this.DIVIDE = commonSeps.FORWARD_SLASH
        this.MULTIPLY = AllBinary.getInstance(CommonPhoneStrings).STAR
        nothing
end

function newMathData()
    initializeJavaClass(MathData)
    this = MathData()
    initMathData(this)
    this
end

