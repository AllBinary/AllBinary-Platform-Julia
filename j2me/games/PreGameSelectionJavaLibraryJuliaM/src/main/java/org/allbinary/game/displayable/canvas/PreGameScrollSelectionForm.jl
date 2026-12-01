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
# package org.allbinary.game.displayable.canvas

# extends ScrollCurrentSelectionForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameScrollSelectionForm <: JObject
    PreGameScrollSelectionForm() = new()
end


function initFieldsPreGameScrollSelectionForm(this::PreGameScrollSelectionForm)
    nothing
end


function initPreGameScrollSelectionForm(this::PreGameScrollSelectionForm, title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)
        initScrollCurrentSelectionForm(this, title, items, formPaintableFactory, Int32(0), Int32(3), false, backgroundBasicColor, foregroundBasicColor)
        nothing
end

function newPreGameScrollSelectionForm(title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)
    this = PreGameScrollSelectionForm()
    initPreGameScrollSelectionForm(this, title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)
    this
end


function init(this::PreGameScrollSelectionForm, rectangle)
        AllBinary.init(this, rectangle, AllBinary.getInstance(FormTypeFactory).TEMP_HORIZONTAL_FORM)
        nothing
end

