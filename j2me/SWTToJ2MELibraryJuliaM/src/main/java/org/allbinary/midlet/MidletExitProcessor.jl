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
# package org.allbinary.midlet
# java-import javax.microedition.midlet.MIDlet
# java-import org.allbinary.canvas.Processor

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MidletExitProcessor <: JObject
    midlet_pMidletExitProcessor::Any
    MidletExitProcessor() = new(nothing)
end


function initFieldsMidletExitProcessor(this::MidletExitProcessor)
    
    nothing
end


function initMidletExitProcessor(this::MidletExitProcessor, midlet::jOverloadType(:MIDlet))
        jInitBase(:Processor, this)
        initFieldsMidletExitProcessor(this)
        this.midlet_pMidletExitProcessor = midlet
        nothing
end

function newMidletExitProcessor(midlet::jOverloadType(:MIDlet))
    initializeJavaClass(MidletExitProcessor)
    this = MidletExitProcessor()
    initMidletExitProcessor(this, midlet)
    this
end


function process(this::MidletExitProcessor)
        AllBinary.exit(System, (0 % Int32))
        nothing
end

