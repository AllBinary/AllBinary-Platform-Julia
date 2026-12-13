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
# package org.allbinary.game.input.form
# java-import org.allbinary.game.identification.BasicGroupFactory

mutable struct NullRTSFormInputFactory <: JObject
    NullRTSFormInputFactory() = new()
end

const NullRTSFormInputFactory_SINGLETONValue = Ref{Any}(nothing)
const NullRTSFormInputFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{NullRTSFormInputFactory})
    if !NullRTSFormInputFactory_SINGLETONSet[]
        NullRTSFormInputFactory_SINGLETONSet[] = true
        NullRTSFormInputFactory_SINGLETONValue[] = AllBinary.newRTSFormInput(AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY)
    end
    NullRTSFormInputFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{NullRTSFormInputFactory}, value)
    NullRTSFormInputFactory_SINGLETONSet[] = true
    NullRTSFormInputFactory_SINGLETONValue[] = value
end

function initFieldsNullRTSFormInputFactory(this::NullRTSFormInputFactory)
    nothing
end

function initNullRTSFormInputFactory(this::NullRTSFormInputFactory)
    initFieldsNullRTSFormInputFactory(this)
end

function newNullRTSFormInputFactory()
    this = NullRTSFormInputFactory()
    initNullRTSFormInputFactory(this)
    this
end


function getInstance(::Type{NullRTSFormInputFactory})
        return staticGet_SINGLETON(NullRTSFormInputFactory)
end

