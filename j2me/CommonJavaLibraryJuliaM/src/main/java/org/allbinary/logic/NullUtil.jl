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
# package org.allbinary.logic
# java-import jsinterop.annotations.JsType

#ActualPlatform
mutable struct NullUtil <: JObject
    NULL_OBJECT::Any
    NULL_CLASS::Any
    NULL_OBJECT_ARRAY::Any
    NULL_CHAR_ARRAY::Any
    NULL_BYTE_ARRAY::Any
    NULL_SHORT_ARRAY_ARRAY::Any
    NULL_INT_ARRAY::Any
    NULL_INT_ARRAY_ARRAY::Any
    NULL_INT_ARRAY_ARRAY_ARRAY::Any
    NULL_FLOAT_ARRAY::Any
    NullUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const NullUtil_instanceValue = Ref{Any}(nothing)
const NullUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{NullUtil})
    if !NullUtil_instanceSet[]
        NullUtil_instanceSet[] = true
        NullUtil_instanceValue[] = AllBinary.newNullUtil()
    end
    NullUtil_instanceValue[]
end
function staticSet_instance(::Type{NullUtil}, value)
    NullUtil_instanceSet[] = true
    NullUtil_instanceValue[] = value
end

function initFieldsNullUtil(this::NullUtil)
    this.NULL_OBJECT = JBaseObject()
    this.NULL_CLASS = getClass(this.NULL_OBJECT)
    this.NULL_OBJECT_ARRAY = jNewArray(Any, (0 % Int32), nothing)
    this.NULL_CHAR_ARRAY = jNewArray(UInt16, (0 % Int32), UInt16(0))
    this.NULL_BYTE_ARRAY = jNewArray(Int8, (0 % Int32), Int8(0))
    this.NULL_SHORT_ARRAY_ARRAY = jNewArrayOf(Vector{Int16}, (0 % Int32), () -> jNewArray(Int16, (0 % Int32), Int16(0)))
    this.NULL_INT_ARRAY = jNewArray(Int32, (0 % Int32), Int32(0))
    this.NULL_INT_ARRAY_ARRAY = jNewArrayOf(Vector{Int32}, (0 % Int32), () -> jNewArray(Int32, (0 % Int32), Int32(0)))
    this.NULL_INT_ARRAY_ARRAY_ARRAY = jNewArrayOf(Vector{Vector{Int32}}, (0 % Int32), () -> jNewArrayOf(Vector{Int32}, (0 % Int32), () -> jNewArray(Int32, (0 % Int32), Int32(0))))
    this.NULL_FLOAT_ARRAY = jNewArray(Float32, (0 % Int32), 0.0f0)
    nothing
end

function initNullUtil(this::NullUtil)
    initFieldsNullUtil(this)
end

function newNullUtil()
    this = NullUtil()
    initNullUtil(this)
    this
end


function getInstance(::Type{NullUtil})
        return staticGet_instance(NullUtil)
end

