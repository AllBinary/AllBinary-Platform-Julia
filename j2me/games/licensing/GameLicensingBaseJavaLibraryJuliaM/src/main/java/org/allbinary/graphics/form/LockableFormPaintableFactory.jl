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

# extends ItemPaintableFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LockableFormPaintableFactory <: JObject
    lockedIndex::Int32
    LockableFormPaintableFactory() = new(Int32(0))
end


function initFieldsLockableFormPaintableFactory(this::LockableFormPaintableFactory)
    
    nothing
end


function initLockableFormPaintableFactory(this::LockableFormPaintableFactory, lockedIndex)
        jInitBase(:ItemPaintableFactory, this)
        initFieldsLockableFormPaintableFactory(this)
        this.lockedIndex = lockedIndex
        nothing
end

function newLockableFormPaintableFactory(lockedIndex)
    initializeJavaClass(LockableFormPaintableFactory)
    this = LockableFormPaintableFactory()
    initLockableFormPaintableFactory(this, lockedIndex)
    this
end


function getInstanceItemPaintable(this::LockableFormPaintableFactory, paintableForm::jOverloadType(:PaintableForm))
        return AllBinary.newLockablePaintable(this.lockedIndex)
end

