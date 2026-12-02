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
# java-import org.allbinary.graphics.form.item.ABCustomItem

# extends ItemIndexPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultipleScrollSelectionFormHorizontalPaintable <: JObject
    multipleScrollSelectionForm::Any
    MultipleScrollSelectionFormHorizontalPaintable() = new(nothing)
end


function initFieldsMultipleScrollSelectionFormHorizontalPaintable(this::MultipleScrollSelectionFormHorizontalPaintable)
    
    nothing
end


function initMultipleScrollSelectionFormHorizontalPaintable(this::MultipleScrollSelectionFormHorizontalPaintable, multipleScrollSelectionForm::jOverloadType(:MultipleScrollSelectionHorizontalForm))
        jInitBase(:ItemIndexPaintable, this)
        initFieldsMultipleScrollSelectionFormHorizontalPaintable(this)
        this.multipleScrollSelectionForm = multipleScrollSelectionForm
        nothing
end

function newMultipleScrollSelectionFormHorizontalPaintable(multipleScrollSelectionForm::jOverloadType(:MultipleScrollSelectionHorizontalForm))
    initializeJavaClass(MultipleScrollSelectionFormHorizontalPaintable)
    this = MultipleScrollSelectionFormHorizontalPaintable()
    initMultipleScrollSelectionFormHorizontalPaintable(this, multipleScrollSelectionForm)
    this
end


function paint(this::MultipleScrollSelectionFormHorizontalPaintable, graphics::jOverloadType(:Graphics), index, item::jOverloadType(:ABCustomItem), dx, dy)
        return AllBinary.paintHorizontal(this.multipleScrollSelectionForm, graphics, index, item, dx, dy)
end

