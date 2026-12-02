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
# package org.allbinary.graphics.form
# java-import org.allbinary.canvas.Processor

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HorizontalFormProcessor <: JObject
    scrollCurrentSelectionForm::Any
    HorizontalFormProcessor() = new(nothing)
end


function initFieldsHorizontalFormProcessor(this::HorizontalFormProcessor)
    
    nothing
end


function initHorizontalFormProcessor(this::HorizontalFormProcessor, scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
        jInitBase(:Processor, this)
        initFieldsHorizontalFormProcessor(this)
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm
        nothing
end

function newHorizontalFormProcessor(scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
    initializeJavaClass(HorizontalFormProcessor)
    this = HorizontalFormProcessor()
    initHorizontalFormProcessor(this, scrollCurrentSelectionForm)
    this
end


function process(this::HorizontalFormProcessor)
        AllBinary.processHorizontalForm(this.scrollCurrentSelectionForm)
        this.scrollCurrentSelectionForm.processor = AllBinary.getInstance(Processor)
        nothing
end

