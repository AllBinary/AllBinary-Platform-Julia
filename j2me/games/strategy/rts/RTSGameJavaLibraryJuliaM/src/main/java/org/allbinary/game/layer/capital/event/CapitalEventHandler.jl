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

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CapitalEventHandler <: JObject
    CapitalEventHandler() = new()
end


function initFieldsCapitalEventHandler(this::CapitalEventHandler)
    nothing
end


function initCapitalEventHandler(this::CapitalEventHandler)
        initBasicEventHandler(this)
        initFieldsCapitalEventHandler(this)
        nothing
        nothing
end

function newCapitalEventHandler()
    this = CapitalEventHandler()
    initCapitalEventHandler(this)
    this
end


function process(this::CapitalEventHandler, eventObject, eventListenerInterface)
        local capitalEventListenerInterface = ((eventListenerInterface))
        AllBinary.onCapitalChangeEvent(capitalEventListenerInterface, (eventObject))
        nothing
end

