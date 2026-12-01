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

# extends ScrollMapGameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollMapLeftGameInputProcessor <: JObject
    ScrollMapLeftGameInputProcessor() = new()
end


function initFieldsScrollMapLeftGameInputProcessor(this::ScrollMapLeftGameInputProcessor)
    nothing
end


function initScrollMapLeftGameInputProcessor(this::ScrollMapLeftGameInputProcessor, scrollMapPlayerGameInput)
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)
        nothing
end

function newScrollMapLeftGameInputProcessor(scrollMapPlayerGameInput)
    this = ScrollMapLeftGameInputProcessor()
    initScrollMapLeftGameInputProcessor(this, scrollMapPlayerGameInput)
    this
end


function processEvent(this::ScrollMapLeftGameInputProcessor, allbinaryLayerManager, gameKeyEvent)
        AllBinary.left(this.scrollMapPlayerGameInput)
        nothing
end

