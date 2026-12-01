#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CapitalEvent <: JObject
    value::Int32
    CapitalEvent() = new()
end


function initFieldsCapitalEvent(this::CapitalEvent)
    this.value = Int32(0)
    this.value = Int32(0)
    nothing
end


function initCapitalEvent(this::CapitalEvent, anyType)
        initAllBinaryEventObject(this, anyType)
        initFieldsCapitalEvent(this)
        nothing
end

function newCapitalEvent(anyType)
    this = CapitalEvent()
    initCapitalEvent(this, anyType)
    this
end


function toString(this::CapitalEvent)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "CapitalEvent: Value: \n")
        AllBinary.appendint(stringBuffer, AllBinary.getValue(this))
        return AllBinary.toString(stringBuffer)
end


function getValue(this::CapitalEvent)
        return this.value
end


function setValue(this::CapitalEvent, value)
        this.value = value
        nothing
end

