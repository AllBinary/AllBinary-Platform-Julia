#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

# extends OpenGLVUtilBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLVUtil <: JObject
    OpenGLVUtil() = new()
end

const OpenGLVUtil_instanceValue = Ref{Any}(nothing)
const OpenGLVUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLVUtil})
    if !OpenGLVUtil_instanceSet[]
        OpenGLVUtil_instanceSet[] = true
        OpenGLVUtil_instanceValue[] = AllBinary.newOpenGLVUtil()
    end
    OpenGLVUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLVUtil}, value)
    OpenGLVUtil_instanceSet[] = true
    OpenGLVUtil_instanceValue[] = value
end

function initFieldsOpenGLVUtil(this::OpenGLVUtil)
    nothing
end

function initOpenGLVUtil(this::OpenGLVUtil)
    jInitBase(:OpenGLVUtilBase, this)
    initFieldsOpenGLVUtil(this)
end

function newOpenGLVUtil()
    this = OpenGLVUtil()
    initOpenGLVUtil(this)
    this
end


function getInstance(::Type{OpenGLVUtil})
        return staticGet_instance(OpenGLVUtil)
end

