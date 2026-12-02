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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.paint.Paintable

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultipleScrollSelectionFormRectPaintable <: JObject
    multipleScrollSelectionForm::Any
    MultipleScrollSelectionFormRectPaintable() = new(nothing)
end


function initFieldsMultipleScrollSelectionFormRectPaintable(this::MultipleScrollSelectionFormRectPaintable)
    
    nothing
end


function initMultipleScrollSelectionFormRectPaintable(this::MultipleScrollSelectionFormRectPaintable, multipleScrollSelectionForm::jOverloadType(:MultipleScrollSelectionHorizontalForm))
        jInitBase(:Paintable, this)
        initFieldsMultipleScrollSelectionFormRectPaintable(this)
        this.multipleScrollSelectionForm = multipleScrollSelectionForm
        nothing
end

function newMultipleScrollSelectionFormRectPaintable(multipleScrollSelectionForm::jOverloadType(:MultipleScrollSelectionHorizontalForm))
    initializeJavaClass(MultipleScrollSelectionFormRectPaintable)
    this = MultipleScrollSelectionFormRectPaintable()
    initMultipleScrollSelectionFormRectPaintable(this, multipleScrollSelectionForm)
    this
end


function paint(this::MultipleScrollSelectionFormRectPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.fillRect(this.multipleScrollSelectionForm, graphics)
        nothing
end

