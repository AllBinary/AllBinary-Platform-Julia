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
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends ScrollMapGameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollMapDownGameInputProcessor <: JObject
    ScrollMapDownGameInputProcessor() = new()
end


function initFieldsScrollMapDownGameInputProcessor(this::ScrollMapDownGameInputProcessor)
    nothing
end


function initScrollMapDownGameInputProcessor(this::ScrollMapDownGameInputProcessor, scrollMapPlayerGameInput::jOverloadType(:ScrollMapPlayerGameInput))
        jInitBase(:ScrollMapGameInputProcessor, this, scrollMapPlayerGameInput)
        nothing
end

function newScrollMapDownGameInputProcessor(scrollMapPlayerGameInput::jOverloadType(:ScrollMapPlayerGameInput))
    initializeJavaClass(ScrollMapDownGameInputProcessor)
    this = ScrollMapDownGameInputProcessor()
    initScrollMapDownGameInputProcessor(this, scrollMapPlayerGameInput)
    this
end


function processEvent(this::ScrollMapDownGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.down(this.scrollMapPlayerGameInput)
        nothing
end

