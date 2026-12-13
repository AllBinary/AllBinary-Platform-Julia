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
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.form.FormTypeFactory
# java-import org.allbinary.graphics.form.ItemPaintableFactory
# java-import org.allbinary.graphics.form.ScrollCurrentSelectionForm

# extends ScrollCurrentSelectionForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameScrollSelectionForm <: JObject
    PreGameScrollSelectionForm() = new()
end


function initFieldsPreGameScrollSelectionForm(this::PreGameScrollSelectionForm)
    nothing
end


function initPreGameScrollSelectionForm(this::PreGameScrollSelectionForm, title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ScrollCurrentSelectionForm, this, title, items, formPaintableFactory, (0 % Int32), (3 % Int32), false, backgroundBasicColor, foregroundBasicColor)
        nothing
end

function newPreGameScrollSelectionForm(title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(PreGameScrollSelectionForm)
    this = PreGameScrollSelectionForm()
    initPreGameScrollSelectionForm(this, title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor)
    this
end


function init(this::PreGameScrollSelectionForm, rectangle::jOverloadType(:Rectangle))
        jSuperInvoke(AllBinary.init, ScrollCurrentSelectionForm, this, rectangle, AllBinary.getInstance(FormTypeFactory).TEMP_HORIZONTAL_FORM)
        nothing
end

