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
mutable struct ScrollMapUpGameInputProcessor <: JObject
    ScrollMapUpGameInputProcessor() = new()
end


function initFieldsScrollMapUpGameInputProcessor(this::ScrollMapUpGameInputProcessor)
    nothing
end


function initScrollMapUpGameInputProcessor(this::ScrollMapUpGameInputProcessor, scrollMapPlayerGameInput)
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)
        nothing
end

function newScrollMapUpGameInputProcessor(scrollMapPlayerGameInput)
    this = ScrollMapUpGameInputProcessor()
    initScrollMapUpGameInputProcessor(this, scrollMapPlayerGameInput)
    this
end


function processEvent(this::ScrollMapUpGameInputProcessor, allbinaryLayerManager, gameKeyEvent)
        AllBinary.up(this.scrollMapPlayerGameInput)
        nothing
end

