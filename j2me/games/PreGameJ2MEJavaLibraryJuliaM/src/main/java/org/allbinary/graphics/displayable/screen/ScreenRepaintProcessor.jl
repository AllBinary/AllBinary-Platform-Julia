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
# package org.allbinary.graphics.displayable.screen
# java-import javax.microedition.lcdui.Displayable
# java-import org.allbinary.canvas.Processor

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScreenRepaintProcessor <: JObject
    displayable::Any
    ScreenRepaintProcessor() = new(nothing)
end


function initFieldsScreenRepaintProcessor(this::ScreenRepaintProcessor)
    
    nothing
end


function initScreenRepaintProcessor(this::ScreenRepaintProcessor, displayable::jOverloadType(:Displayable))
        jInitBase(:Processor, this)
        initFieldsScreenRepaintProcessor(this)
        this.displayable = displayable
        nothing
end

function newScreenRepaintProcessor(displayable::jOverloadType(:Displayable))
    initializeJavaClass(ScreenRepaintProcessor)
    this = ScreenRepaintProcessor()
    initScreenRepaintProcessor(this, displayable)
    this
end


function process(this::ScreenRepaintProcessor)
        AllBinary.repaint(ScreenRepaintUtil, this.displayable)
        nothing
end

