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
# package org.allbinary.game.input

# extends GameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollMapGameInputProcessor <: JObject
    scrollMapPlayerGameInput::Any
    ScrollMapGameInputProcessor() = new(nothing)
end


function initFieldsScrollMapGameInputProcessor(this::ScrollMapGameInputProcessor)
    
    nothing
end


function initScrollMapGameInputProcessor(this::ScrollMapGameInputProcessor, scrollMapPlayerGameInput::jOverloadType(:ScrollMapPlayerGameInput))
        jInitBase(:GameInputProcessor, this)
        initFieldsScrollMapGameInputProcessor(this)
        this.scrollMapPlayerGameInput = scrollMapPlayerGameInput
        nothing
end

function newScrollMapGameInputProcessor(scrollMapPlayerGameInput::jOverloadType(:ScrollMapPlayerGameInput))
    initializeJavaClass(ScrollMapGameInputProcessor)
    this = ScrollMapGameInputProcessor()
    initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)
    this
end

