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
mutable struct ScrollMapRightGameInputProcessor <: JObject
    ScrollMapRightGameInputProcessor() = new()
end


function initFieldsScrollMapRightGameInputProcessor(this::ScrollMapRightGameInputProcessor)
    nothing
end


function initScrollMapRightGameInputProcessor(this::ScrollMapRightGameInputProcessor, scrollMapPlayerGameInput)
        initScrollMapGameInputProcessor(this, scrollMapPlayerGameInput)
        nothing
end

function newScrollMapRightGameInputProcessor(scrollMapPlayerGameInput)
    this = ScrollMapRightGameInputProcessor()
    initScrollMapRightGameInputProcessor(this, scrollMapPlayerGameInput)
    this
end


function processEvent(this::ScrollMapRightGameInputProcessor, allbinaryLayerManager, gameKeyEvent)
        AllBinary.right(this.scrollMapPlayerGameInput)
        nothing
end

