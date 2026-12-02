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
# package org.allbinary.logic.string.tokens
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct Tokenizer <: JObject
    sep::Any
    endSep::Any
    Tokenizer() = new(nothing, nothing)
end


function initFieldsTokenizer(this::Tokenizer)
    
    this.endSep = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initTokenizer(this::Tokenizer, sep)
        initFieldsTokenizer(this)
        if AllBinary.compareTo(AllBinary.getInstance(TsUtil), sep, AllBinary.getInstance(StringUtil).EMPTY_STRING) == (0 % Int32)
            throw(jNewException("Exception", "Sep provided is not valid"))
        end
        this.sep = sep
        nothing
end

function newTokenizer(sep)
    initializeJavaClass(Tokenizer)
    this = Tokenizer()
    initTokenizer(this, sep)
    this
end


function setSep(this::Tokenizer, sep)
        this.sep = sep
        nothing
end


function setEndSep(this::Tokenizer, endSep)
        this.endSep = endSep
        nothing
end


function getInsideSep(this::Tokenizer, string)
        local tokenList = AllBinary.newBasicArrayListD()
        local index::Int32 = (0 % Int32)
        local size::Int32 = jLength(string)
        while index < size
            index = jIndexOf(string, this.sep, index)
            if index != -(1 % Int32)
                local end_::Int32 = jIndexOf(string, this.endSep, index + jLength(this.sep))
                if end_ != -(1 % Int32)
                    AllBinary.add(tokenList, jSubstring(string, index + jLength(this.sep), end_ - (jLength(this.endSep) - (1 % Int32))))
                    index = end_ + jLength(this.endSep)
                else
                    nothing
                end
            else
                break
            end
        end
        return tokenList
end


function getTokensFromString(this::Tokenizer, string, tokenVector::jOverloadType(:BasicArrayList))
        local index::Int32 = (0 % Int32)
        local end_::Int32 = (0 % Int32)
        while index < jLength(string)
            end_ = jIndexOf(string, this.sep, index)
            if end_ != -(1 % Int32)
                AllBinary.add(tokenVector, jSubstring(string, index, end_))
                index = end_ + jLength(this.sep)
            else
                AllBinary.add(tokenVector, jSubstring(string, index, jLength(string)))
                break
            end
        end
        return tokenVector
end


function getTokens(this::Tokenizer, stringVector::jOverloadType(:BasicArrayList))
        local tokenHashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
        local string = AllBinary.getInstance(StringUtil).EMPTY_STRING
        local end_::Int32 = (0 % Int32)
        local size::Int32 = AllBinary.size(stringVector)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            string = (stringVector.objectArray[index + 1])
            end_ = jIndexOf(string, this.sep)
            if end_ >= (0 % Int32)
                AllBinary.put(tokenHashtable, jSubstring(string, (0 % Int32), end_), jSubstring(string, end_ + (1 % Int32), jLength(string)))
            end
            finally
                index += Int32(1)
            end
            end
        end
        return tokenHashtable
end

