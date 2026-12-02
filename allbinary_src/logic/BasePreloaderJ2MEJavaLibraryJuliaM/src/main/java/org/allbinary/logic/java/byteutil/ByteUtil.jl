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
# package org.allbinary.logic.java.byteutil

mutable struct ByteUtil <: JObject
    ByteUtil() = new()
end

const ByteUtil_instanceValue = Ref{Any}(nothing)
const ByteUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ByteUtil})
    if !ByteUtil_instanceSet[]
        ByteUtil_instanceSet[] = true
        ByteUtil_instanceValue[] = AllBinary.newByteUtil()
    end
    ByteUtil_instanceValue[]
end
function staticSet_instance(::Type{ByteUtil}, value)
    ByteUtil_instanceSet[] = true
    ByteUtil_instanceValue[] = value
end

function initFieldsByteUtil(this::ByteUtil)
    nothing
end


function getInstance(::Type{ByteUtil})
        return staticGet_instance(ByteUtil)
end


function initByteUtil(this::ByteUtil)
        initFieldsByteUtil(this)
        nothing
        nothing
end

function newByteUtil()
    initializeJavaClass(ByteUtil)
    this = ByteUtil()
    initByteUtil(this)
    this
end


function xor(this::ByteUtil, array, mask)
        local bytes = jNewArray(Int8, jArrayLength(array), Int8(0))
        local size::Int32 = jArrayLength(array)
        local index::Int32 = (0 % Int32)
        local currentByte::Int8 = Int8(0)
        while index < size
            currentByte = array[index + 1]
            bytes[index + 1] = jNarrow(Int8, (currentByte ⊻ mask))
            index += Int32(1)
        end
        return bytes
end


function not(this::ByteUtil, array)
        local bytes = jNewArray(Int8, jArrayLength(array), Int8(0))
        local size::Int32 = jArrayLength(array)
        local index::Int32 = (0 % Int32)
        while index < size
            bytes[index + 1] = jNarrow(Int8, ~array[index + 1])
            index += Int32(1)
        end
        return bytes
end


function xorByte(this::ByteUtil, array, index)
        local mask::Int8 = (0 % Int32)
        if index == (0 % Int32)
            mask = (1 % Int32)
        end
        if index == (1 % Int32)
            mask = (2 % Int32)
        end
        if index == (2 % Int32)
            mask = (4 % Int32)
        end
        if index == (3 % Int32)
            mask = (8 % Int32)
        end
        if index == (4 % Int32)
            mask = (16 % Int32)
        end
        if index == (5 % Int32)
            mask = (32 % Int32)
        end
        if index == (6 % Int32)
            mask = (64 % Int32)
        end
        if index == (7 % Int32)
            mask = jNarrow(Int8, -(127 % Int32))
        end
        return AllBinary.xor(this, array, mask)
end


function compare(this::ByteUtil, newByteArray, oldByteArray)
        if jArrayLength(newByteArray) != jArrayLength(oldByteArray)
            return false
        else
            nothing
        end
        local size::Int32 = jArrayLength(newByteArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            if newByteArray[index + 1] != oldByteArray[index + 1]
                return false
            end
            finally
                index += Int32(1)
            end
            end
        end
        return true
end


function compareWithStats(this::ByteUtil, newByteArray, newSize, oldByteArray, stats)
        if newSize != jArrayLength(oldByteArray)
            stats[(0 % Int32) + 1] = -(1 % Int32)
            stats[(2 % Int32) + 1] = newSize
            stats[(3 % Int32) + 1] = jArrayLength(oldByteArray)
            return false
        else
            stats[(0 % Int32) + 1] = newSize
        end
        stats[(1 % Int32) + 1] = (0 % Int32)
        local size::Int32 = newSize
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            if newByteArray[index + 1] != oldByteArray[index + 1]
                return false
            end
            stats[(1 % Int32) + 1] += Int32(1)
            finally
                index += Int32(1)
            end
            end
        end
        return true
end

