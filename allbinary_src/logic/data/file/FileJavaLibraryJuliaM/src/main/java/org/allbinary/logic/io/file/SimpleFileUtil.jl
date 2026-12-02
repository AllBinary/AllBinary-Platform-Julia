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
# package org.allbinary.logic.io.file
# java-import java.io.ByteArrayOutputStream
# java-import java.io.InputStream
# java-import java.io.OutputStream
# java-import java.io.Reader
# java-import java.io.Writer
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.io.NullOutputStream
# java-import org.allbinary.logic.io.NullReader
# java-import org.allbinary.logic.io.NullWriter
# java-import org.allbinary.logic.io.StreamUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct SimpleFileUtil <: JObject
    logUtil::Any
    NULL_WRITER::Any
    NULL_READER::Any
    commonStrings::Any
    nullUtil::Any
    streamUtil::Any
    SimpleFileUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const SimpleFileUtil_instanceValue = Ref{Any}(nothing)
const SimpleFileUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{SimpleFileUtil})
    if !SimpleFileUtil_instanceSet[]
        SimpleFileUtil_instanceSet[] = true
        SimpleFileUtil_instanceValue[] = AllBinary.newSimpleFileUtil()
    end
    SimpleFileUtil_instanceValue[]
end
function staticSet_instance(::Type{SimpleFileUtil}, value)
    SimpleFileUtil_instanceSet[] = true
    SimpleFileUtil_instanceValue[] = value
end

function initFieldsSimpleFileUtil(this::SimpleFileUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.NULL_WRITER = AllBinary.nullWriter(SimpleFileUtil)
    this.NULL_READER = AllBinary.nullReader(SimpleFileUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.nullUtil = AllBinary.getInstance(NullUtil)
    this.streamUtil = AllBinary.getInstance(StreamUtil)
    nothing
end

function initSimpleFileUtil(this::SimpleFileUtil)
    initFieldsSimpleFileUtil(this)
end

function newSimpleFileUtil()
    this = SimpleFileUtil()
    initSimpleFileUtil(this)
    this
end


function getInstance(::Type{SimpleFileUtil})
        return staticGet_instance(SimpleFileUtil)
end


function nullOutputStream(::Type{SimpleFileUtil})
        return staticGet_NULL_OUTPUT_STREAM(NullOutputStream)
end


function nullWriter(::Type{SimpleFileUtil})
        return staticGet_NULL_WRITER(NullWriter)
end


function nullReader(::Type{SimpleFileUtil})
        return staticGet_NULL_READER(NullReader)
end


function loadFileAsList(this::SimpleFileUtil, inputStream::jOverloadType(:InputStream), max, byteArray1)
        return AllBinary.loadFileAsListReturnLine(this, inputStream, max, byteArray1, (0 % Int32))
end


function loadFileAsListReturnLine(this::SimpleFileUtil, inputStream::jOverloadType(:InputStream), max, byteArray1, includeReturnLine)
        local stringList = AllBinary.newBasicArrayListD()
        if inputStream === nothing
            return stringList
        end
        local byteArray = this.nullUtil.NULL_BYTE_ARRAY
        try
            local outputStream2 = AllBinary.newByteArrayOutputStream(max)
            byteArray = AllBinary.getByteArray(this.streamUtil, inputStream, outputStream2, byteArray1)
            AllBinary.close(this.streamUtil, inputStream)
        catch e
            AllBinary.close(this.streamUtil, inputStream)
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e)
        end
        if byteArray === nothing
            return stringList
        end
        local size::Int32 = jArrayLength(byteArray)
        local index::Int32 = (0 % Int32)
        local startIndex::Int32 = Int32(0)
        local returnLine::Int32 = (0 % Int32)
        while index < size
            startIndex = index
            while index < size - (1 % Int32) && byteArray[index + 1] != jNarrow(Int8, UInt16('\n'))
                index += Int32(1)
            end
            if includeReturnLine == (0 % Int32)
                if index > (0 % Int32) && byteArray[index - (1 % Int32) + 1] == jNarrow(Int8, UInt16('\r'))
                    returnLine = (1 % Int32)
                else
                    returnLine = (0 % Int32)
                end
            end
            local s = jFromChars(byteArray, startIndex, (index + includeReturnLine - returnLine - startIndex))
            AllBinary.add(stringList, s)
            index += Int32(1)
        end
        return stringList
end


function createStringFromArrayOfStrings(this::SimpleFileUtil, stringArray)
        local stringMaker = AllBinary.newStringMaker()
        local size::Int32 = jArrayLength(stringArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.append(stringMaker, stringArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.toString(stringMaker)
end

