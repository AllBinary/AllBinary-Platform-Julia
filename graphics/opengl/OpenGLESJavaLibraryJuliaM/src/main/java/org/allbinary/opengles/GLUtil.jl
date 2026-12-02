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
# package org.allbinary.opengles
# java-import java.nio.Buffer
# java-import java.nio.ByteBuffer
# java-import java.nio.ByteOrder
# java-import java.nio.FloatBuffer

mutable struct GLUtil <: JObject
    BYTES_PER_FLOAT::Int32
    NULL_FLOAT_BUFFER::Any
    GLUtil() = new(Int32(0), nothing)
end

const GLUtil_instanceValue = Ref{Any}(nothing)
const GLUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GLUtil})
    if !GLUtil_instanceSet[]
        GLUtil_instanceSet[] = true
        GLUtil_instanceValue[] = AllBinary.newGLUtil()
    end
    GLUtil_instanceValue[]
end
function staticSet_instance(::Type{GLUtil}, value)
    GLUtil_instanceSet[] = true
    GLUtil_instanceValue[] = value
end

function initFieldsGLUtil(this::GLUtil)
    this.BYTES_PER_FLOAT = (4 % Int32)
    this.NULL_FLOAT_BUFFER = AllBinary.asFloatBuffer(AllBinary.allocateDirect(ByteBuffer, (0 % Int32)))
    nothing
end

function initGLUtil(this::GLUtil)
    initFieldsGLUtil(this)
end

function newGLUtil()
    this = GLUtil()
    initGLUtil(this)
    this
end


function getInstance(::Type{GLUtil})
        return staticGet_instance(GLUtil)
end


function makeFloatBuffer3(this::GLUtil, p_a, p_b, p_c)
        local b = AllBinary.allocateDirect(ByteBuffer, (3 % Int32) * this.BYTES_PER_FLOAT)
        AllBinary.order(b, AllBinary.nativeOrder(ByteOrder))
        local buffer = AllBinary.asFloatBuffer(b)
        AllBinary.put(buffer, p_a)
        AllBinary.put(buffer, p_b)
        AllBinary.put(buffer, p_c)
        AllBinary.position(this, buffer, (0 % Int32))
        return buffer
end


function makeFloatBuffer4(this::GLUtil, p_a, p_b, p_c, p_d)
        local b = AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * this.BYTES_PER_FLOAT)
        AllBinary.order(b, AllBinary.nativeOrder(ByteOrder))
        local buffer = AllBinary.asFloatBuffer(b)
        AllBinary.put(buffer, p_a)
        AllBinary.put(buffer, p_b)
        AllBinary.put(buffer, p_c)
        AllBinary.put(buffer, p_d)
        AllBinary.position(this, buffer, (0 % Int32))
        return buffer
end


function makeFloatBuffer(this::GLUtil, byteBuffer::jOverloadType(:ByteBuffer))
        local b = AllBinary.allocateDirect(ByteBuffer, AllBinary.limit(byteBuffer) * this.BYTES_PER_FLOAT)
        AllBinary.order(b, AllBinary.nativeOrder(ByteOrder))
        local buffer = AllBinary.asFloatBuffer(b)
        local unsigned::Int32 = Int32(0)
        local v::Float32 = 0.0f0
        while AllBinary.hasRemaining(byteBuffer)
            unsigned = (jNarrow(Int32, AllBinary.get(byteBuffer))) & (0xFF % Int32)
            v = jDivide((Float32(unsigned)), 255.0f0)
            AllBinary.put(buffer, v)
        end
        AllBinary.position(this, buffer, (0 % Int32))
        return buffer
end


function position(this::GLUtil, buffer::jOverloadType(:Buffer), newPosition)
        return AllBinary.position(buffer, newPosition)
end


function rotateUVs(this::GLUtil, uvs, angleDegrees, pivotU, pivotV)
        local angleRad::Float64 = Base.toRadians(Float64(angleDegrees))
        local cosA::Float64 = Base.cos(angleRad)
        local sinA::Float64 = Base.sin(angleRad)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(uvs)
            try
            local u::Float32 = uvs[i + 1]
            local v::Float32 = uvs[i + (1 % Int32) + 1]
            local du::Float32 = u - pivotU
            local dv::Float32 = v - pivotV
            local ru::Float32 = jAdd(Float32((Float64(du) * cosA - Float64(dv) * sinA)), pivotU)
            local rv::Float32 = jAdd(Float32((jAdd(Float64(du) * sinA, Float64(dv) * cosA))), pivotV)
            uvs[i + 1] = ru
            uvs[i + (1 % Int32) + 1] = rv
            finally
                i += (2 % Int32)
            end
            end
        end
        nothing
end

