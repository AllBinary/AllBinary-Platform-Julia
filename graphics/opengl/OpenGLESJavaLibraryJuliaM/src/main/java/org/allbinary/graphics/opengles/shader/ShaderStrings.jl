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
# package org.allbinary.graphics.opengles.shader

mutable struct ShaderStrings <: JObject
    NO_PROGRAM_HANDLE::Any
    UNIFORM_BLOCK_HANDLE::Any
    UNIFORM_HANDLE::Any
    UNIFORM_ATTRIBUTE_HANDLE::Any
    ShaderStrings() = new()
end

const ShaderStrings_instanceValue = Ref{Any}(nothing)
const ShaderStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{ShaderStrings})
    if !ShaderStrings_instanceSet[]
        ShaderStrings_instanceSet[] = true
        ShaderStrings_instanceValue[] = newShaderStrings()
    end
    ShaderStrings_instanceValue[]
end
function staticSet_instance(::Type{ShaderStrings}, value)
    ShaderStrings_instanceSet[] = true
    ShaderStrings_instanceValue[] = value
end

function initFieldsShaderStrings(this::ShaderStrings)
    this.NO_PROGRAM_HANDLE = nothing
    this.UNIFORM_BLOCK_HANDLE = nothing
    this.UNIFORM_HANDLE = nothing
    this.UNIFORM_ATTRIBUTE_HANDLE = nothing
    this.NO_PROGRAM_HANDLE = "No program handle"
    this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: "
    this.UNIFORM_HANDLE = "Uniform Handle: "
    this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: "
    nothing
end

function initShaderStrings(this::ShaderStrings)
    initFieldsShaderStrings(this)
end

function newShaderStrings()
    this = ShaderStrings()
    initShaderStrings(this)
    this
end


function getInstance(::Type{ShaderStrings})
        return staticGet_instance(ShaderStrings)
end

