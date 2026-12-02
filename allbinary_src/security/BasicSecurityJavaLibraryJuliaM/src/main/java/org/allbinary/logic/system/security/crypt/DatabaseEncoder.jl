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
# package org.allbinary.logic.system.security.crypt
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.string.tokens.Tokenizer
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct DatabaseEncoder <: JObject
    DatabaseEncoder() = new()
end


function initFieldsDatabaseEncoder(this::DatabaseEncoder)
    nothing
end


function initDatabaseEncoder(this::DatabaseEncoder)
        initFieldsDatabaseEncoder(this)
        nothing
        nothing
end

function newDatabaseEncoder()
    initializeJavaClass(DatabaseEncoder)
    this = DatabaseEncoder()
    initDatabaseEncoder(this)
    this
end


function encode(::Type{DatabaseEncoder}, value)
        try
            local array = value
            local stringBuffer = AllBinary.newStringMaker()
            let
                local index::Int32 = (0 % Int32)
                while index < jArrayLength(array)
                try
                AllBinary.append(stringBuffer, AllBinary.toString(array[index + 1]))
                if index < jArrayLength(array) - (1 % Int32)
                    AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
                end
                finally
                    index += Int32(1)
                end
                end
            end
            return AllBinary.toString(stringBuffer)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putOE(PreLogUtil, commonStrings.EXCEPTION, "DatabaseEncoder", "decode", e)
            return AllBinary.getInstance(StringUtil).EMPTY_STRING
        end
end


function decode(::Type{DatabaseEncoder}, value)
        try
            local tokenizer = AllBinary.newTokenizer(AllBinary.getInstance(CommonSeps).SPACE)
            local vector = AllBinary.getTokensFromString(tokenizer, value, AllBinary.newBasicArrayListD())
            local size::Int32 = AllBinary.size(vector)
            local decode = jNewArray(Int8, size, Int8(0))
            local byteOfData = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                byteOfData = (vector.objectArray[index + 1])
                decode[index + 1] = AllBinary.parseByte(Byte, byteOfData)
                finally
                    index += Int32(1)
                end
                end
            end
            return decode
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putSE(PreLogUtil, commonStrings.EXCEPTION, "DatabaseEncoder", "decode", e)
            return AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY
        end
end

