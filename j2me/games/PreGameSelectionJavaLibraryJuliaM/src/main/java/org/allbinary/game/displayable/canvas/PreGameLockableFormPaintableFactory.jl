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
# java-import org.allbinary.graphics.form.ItemPaintable
# java-import org.allbinary.graphics.form.ItemPaintableFactory
# java-import org.allbinary.graphics.form.PaintableForm
# java-import org.allbinary.graphics.form.ScrollCurrentSelectionForm

# extends ItemPaintableFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameLockableFormPaintableFactory <: JObject
    lockedIndex_pPreGameLockableFormPaintableFactory::Int32
    PreGameLockableFormPaintableFactory() = new(Int32(0))
end


function initFieldsPreGameLockableFormPaintableFactory(this::PreGameLockableFormPaintableFactory)
    
    nothing
end


function initPreGameLockableFormPaintableFactory(this::PreGameLockableFormPaintableFactory, lockedIndex)
        jInitBase(:ItemPaintableFactory, this)
        initFieldsPreGameLockableFormPaintableFactory(this)
        this.lockedIndex_pPreGameLockableFormPaintableFactory = lockedIndex
        nothing
end

function newPreGameLockableFormPaintableFactory(lockedIndex)
    initializeJavaClass(PreGameLockableFormPaintableFactory)
    this = PreGameLockableFormPaintableFactory()
    initPreGameLockableFormPaintableFactory(this, lockedIndex)
    this
end


function getInstanceItemPaintable(this::PreGameLockableFormPaintableFactory, paintableForm::jOverloadType(:PaintableForm))
        return AllBinary.newPreGameLockablePaintable((paintableForm), this.lockedIndex_pPreGameLockableFormPaintableFactory)
end

