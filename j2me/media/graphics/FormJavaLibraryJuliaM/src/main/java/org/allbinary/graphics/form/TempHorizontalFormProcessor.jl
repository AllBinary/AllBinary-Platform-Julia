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
mutable struct TempHorizontalFormProcessor <: JObject
    scrollCurrentSelectionForm::Any
    TempHorizontalFormProcessor() = new(nothing)
end


function initFieldsTempHorizontalFormProcessor(this::TempHorizontalFormProcessor)
    
    nothing
end


function initTempHorizontalFormProcessor(this::TempHorizontalFormProcessor, scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
        jInitBase(:Processor, this)
        initFieldsTempHorizontalFormProcessor(this)
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm
        nothing
end

function newTempHorizontalFormProcessor(scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
    initializeJavaClass(TempHorizontalFormProcessor)
    this = TempHorizontalFormProcessor()
    initTempHorizontalFormProcessor(this, scrollCurrentSelectionForm)
    this
end


function process(this::TempHorizontalFormProcessor)
        AllBinary.processTempHorizontalForm(this.scrollCurrentSelectionForm)
        this.scrollCurrentSelectionForm.processor = AllBinary.getInstance(Processor)
        nothing
end

