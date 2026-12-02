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
# package org.allbinary.game.midlet
# java-import org.allbinary.logic.util.event.AllBinaryEventObject

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DemoGameMidletEvent <: JObject
    demoGameMidletState::Any
    DemoGameMidletEvent() = new(nothing)
end


function initFieldsDemoGameMidletEvent(this::DemoGameMidletEvent)
    
    nothing
end


function initDemoGameMidletEvent(this::DemoGameMidletEvent, anyType, demoGameMidletState::jOverloadType(:DemoGameMidletState))
        jInitBase(:AllBinaryEventObject, this, anyType)
        initFieldsDemoGameMidletEvent(this)
        this.demoGameMidletState = demoGameMidletState
        nothing
end

function newDemoGameMidletEvent(anyType, demoGameMidletState::jOverloadType(:DemoGameMidletState))
    initializeJavaClass(DemoGameMidletEvent)
    this = DemoGameMidletEvent()
    initDemoGameMidletEvent(this, anyType, demoGameMidletState)
    this
end


function init(this::DemoGameMidletEvent, anyType)
        AllBinary.setSource(this, anyType)
        nothing
end


function setDemoGameMidletState(this::DemoGameMidletEvent, demoGameMidletState::jOverloadType(:DemoGameMidletState))
        this.demoGameMidletState = demoGameMidletState
        nothing
end


function getDemoGameMidletState(this::DemoGameMidletEvent)
        return this.demoGameMidletState
end

