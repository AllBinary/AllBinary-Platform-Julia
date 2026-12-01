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

# extends ItemPaintableFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameLockableFormPaintableFactory <: JObject
    lockedIndex::Int32
    PreGameLockableFormPaintableFactory() = new()
end


function initFieldsPreGameLockableFormPaintableFactory(this::PreGameLockableFormPaintableFactory)
    this.lockedIndex = Int32(0)
    
    nothing
end


function initPreGameLockableFormPaintableFactory(this::PreGameLockableFormPaintableFactory, lockedIndex)
        initItemPaintableFactory(this)
        initFieldsPreGameLockableFormPaintableFactory(this)
        this.lockedIndex = lockedIndex
        nothing
end

function newPreGameLockableFormPaintableFactory(lockedIndex)
    this = PreGameLockableFormPaintableFactory()
    initPreGameLockableFormPaintableFactory(this, lockedIndex)
    this
end


function getInstanceItemPaintable(this::PreGameLockableFormPaintableFactory, paintableForm)
        return newPreGameLockablePaintable((paintableForm), this.lockedIndex)
end

