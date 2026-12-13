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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.util.event.AllBinaryEventObject

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CapitalEvent <: JObject
    value_pCapitalEvent::Int32
    CapitalEvent() = new(Int32(0))
end


function initFieldsCapitalEvent(this::CapitalEvent)
    
    nothing
end


function initCapitalEvent(this::CapitalEvent, anyType)
        jInitBase(:AllBinaryEventObject, this, anyType)
        initFieldsCapitalEvent(this)
        nothing
end

function newCapitalEvent(anyType)
    initializeJavaClass(CapitalEvent)
    this = CapitalEvent()
    initCapitalEvent(this, anyType)
    this
end


function toString(this::CapitalEvent)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "CapitalEvent: Value: \n")
        AllBinary.appendint(stringBuffer, AllBinary.getValue(this))
        return AllBinary.toString(stringBuffer)
end


function getValue(this::CapitalEvent)
        return this.value_pCapitalEvent
end


function setValue(this::CapitalEvent, value)
        this.value_pCapitalEvent = value
        nothing
end

