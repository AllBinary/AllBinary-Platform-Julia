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
# package org.allbinary.logic.util.cache
# java-import jsinterop.annotations.JsType
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsProperty

mutable struct BaseBasicArrayListCache <: JObject
    list::Any
    BaseBasicArrayListCache() = new(nothing)
end


function initFieldsBaseBasicArrayListCache(this::BaseBasicArrayListCache)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end

function initBaseBasicArrayListCache(this::BaseBasicArrayListCache)
    initFieldsBaseBasicArrayListCache(this)
end

function newBaseBasicArrayListCache()
    this = BaseBasicArrayListCache()
    initBaseBasicArrayListCache(this)
    this
end


function log(this::BaseBasicArrayListCache)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "S: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(this.list))
        return AllBinary.toString(stringBuffer)
end

