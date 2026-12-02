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
# java-import org.allbinary.graphics.form.item.ABCustomItem

# extends ItemIndexDx: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HorizontalItemIndexDx <: JObject
    scrollCurrentSelectionForm::Any
    HorizontalItemIndexDx() = new(nothing)
end


function initFieldsHorizontalItemIndexDx(this::HorizontalItemIndexDx)
    
    nothing
end


function initHorizontalItemIndexDx(this::HorizontalItemIndexDx, scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
        jInitBase(:ItemIndexDx, this)
        initFieldsHorizontalItemIndexDx(this)
        this.scrollCurrentSelectionForm = scrollCurrentSelectionForm
        nothing
end

function newHorizontalItemIndexDx(scrollCurrentSelectionForm::jOverloadType(:ScrollCurrentSelectionForm))
    initializeJavaClass(HorizontalItemIndexDx)
    this = HorizontalItemIndexDx()
    initHorizontalItemIndexDx(this, scrollCurrentSelectionForm)
    this
end


function getDx(this::HorizontalItemIndexDx, index, item::jOverloadType(:ABCustomItem), dx, dy)
        return AllBinary.getXHorizontalForm(this.scrollCurrentSelectionForm, index, item, dx, dy)
end

