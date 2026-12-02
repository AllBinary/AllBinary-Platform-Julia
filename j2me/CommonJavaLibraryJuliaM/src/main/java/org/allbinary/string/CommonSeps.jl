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
# package org.allbinary.string
# java-import jsinterop.annotations.JsType
# java-import org.allbinary.logic.string.StringMaker
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsProperty

mutable struct CommonSeps <: JObject
    NEW_LINE::Any
    SEMICOLON::Any
    EQUALS::Any
    SPACE::Any
    COMMA::Any
    COLON::Any
    PERIOD::Any
    UNDERSCORE::Any
    COLON_SEP::Any
    COMMA_SEP::Any
    PARENTHESIS_OPEN::Any
    PARENTHESIS_CLOSE::Any
    BRACE_OPEN::Any
    BRACE_CLOSE::Any
    BRACKET_OPEN::Any
    BRACKET_CLOSE::Any
    DASH::Any
    PERCENT::Any
    AMPERSAND::Any
    FORWARD_SLASH::Any
    BACK_SLASH::Any
    QUESTION::Any
    QUOTE::Any
    QUOTE_END::Any
    COMMENT::Any
    INDENT::Any
    CommonSeps() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const CommonSeps_instanceValue = Ref{Any}(nothing)
const CommonSeps_instanceSet = Ref(false)
function staticGet_instance(::Type{CommonSeps})
    if !CommonSeps_instanceSet[]
        CommonSeps_instanceSet[] = true
        CommonSeps_instanceValue[] = AllBinary.newCommonSeps()
    end
    CommonSeps_instanceValue[]
end
function staticSet_instance(::Type{CommonSeps}, value)
    CommonSeps_instanceSet[] = true
    CommonSeps_instanceValue[] = value
end

function initFieldsCommonSeps(this::CommonSeps)
    this.NEW_LINE = "\n"
    this.SEMICOLON = ";"
    this.EQUALS = "="
    this.SPACE = " "
    this.COMMA = ","
    this.COLON = ":"
    this.PERIOD = "."
    this.UNDERSCORE = "_"
    this.COLON_SEP = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.COLON), this.SPACE))
    this.COMMA_SEP = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.COMMA), this.SPACE))
    this.PARENTHESIS_OPEN = "("
    this.PARENTHESIS_CLOSE = ")"
    this.BRACE_OPEN = "{"
    this.BRACE_CLOSE = "}"
    this.BRACKET_OPEN = "["
    this.BRACKET_CLOSE = "]"
    this.DASH = "-"
    this.PERCENT = "%"
    this.AMPERSAND = "&"
    this.FORWARD_SLASH = "/"
    this.BACK_SLASH = "\\"
    this.QUESTION = "?"
    this.QUOTE = "\""
    this.QUOTE_END = "\","
    this.COMMENT = "//"
    this.INDENT = "    "
    nothing
end

function initCommonSeps(this::CommonSeps)
    initFieldsCommonSeps(this)
end

function newCommonSeps()
    this = CommonSeps()
    initCommonSeps(this)
    this
end


function getInstance(::Type{CommonSeps})
        return staticGet_instance(CommonSeps)
end

