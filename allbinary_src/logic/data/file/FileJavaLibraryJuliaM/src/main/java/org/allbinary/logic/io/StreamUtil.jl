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
# package org.allbinary.logic.io
# java-import java.io.ByteArrayOutputStream
# java-import java.io.Closeable
# java-import java.io.InputStream
# java-import java.io.OutputStream
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct StreamUtil <: JObject
    logUtil::Any
    StreamUtil() = new(nothing)
end

const StreamUtil_instanceValue = Ref{Any}(nothing)
const StreamUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{StreamUtil})
    if !StreamUtil_instanceSet[]
        StreamUtil_instanceSet[] = true
        StreamUtil_instanceValue[] = AllBinary.newStreamUtil()
    end
    StreamUtil_instanceValue[]
end
function staticSet_instance(::Type{StreamUtil}, value)
    StreamUtil_instanceSet[] = true
    StreamUtil_instanceValue[] = value
end

function initFieldsStreamUtil(this::StreamUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function getInstance(::Type{StreamUtil})
        return staticGet_instance(StreamUtil)
end


function initStreamUtil(this::StreamUtil)
        initFieldsStreamUtil(this)
        nothing
        nothing
end

function newStreamUtil()
    initializeJavaClass(StreamUtil)
    this = StreamUtil()
    initStreamUtil(this)
    this
end


function get(this::StreamUtil, inputStream::jOverloadType(:InputStream), outputStream::jOverloadType(:OutputStream), buffer)
        local len::Int32 = (0 % Int32)
        while true
            len = AllBinary.read(inputStream, buffer, (0 % Int32), jArrayLength(buffer))
            if len != -(1 % Int32)
                nothing
            else
                break
            end
            AllBinary.write(outputStream, buffer, (0 % Int32), len)
        end
        return outputStream
end


function getByteArray(this::StreamUtil, inputStream::jOverloadType(:InputStream), outputStream2::jOverloadType(:ByteArrayOutputStream), byteArray)
        local outputStream = outputStream2
        try
            AllBinary.get(this, inputStream, outputStream, byteArray)
            return AllBinary.toByteArray(outputStream)
        catch e
            throw(e)
        finally
            AllBinary.close(this, outputStream)
        end
end


function close(this::StreamUtil, closeable::jOverloadType(:Closeable))
        try
            if closeable !== nothing
                AllBinary.close(closeable)
            end
            return true
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CLOSE, e)
            return false
        end
end

