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

# extends LockablePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameLockablePaintable <: JObject
    halfWidth::Int32
    paintableForm::Any
    PreGameLockablePaintable() = new()
end


function initFieldsPreGameLockablePaintable(this::PreGameLockablePaintable)
    this.halfWidth = Int32(0)
    this.paintableForm = nothing
    
    
    nothing
end


function initPreGameLockablePaintable(this::PreGameLockablePaintable, paintableForm, lockedIndex)
        initLockablePaintable(this, lockedIndex)
        initFieldsPreGameLockablePaintable(this)
        this.paintableForm = paintableForm
        this.halfWidth = AllBinary.getWidth(AllBinary.getWithKey(AllBinary.getInstance(GameFeatureImageCacheFactory), AllBinary.getInstance(LockedResources).LOCKED_DEMO_GAME_FEATURE_RESOURCE)) ÷ Int32(2)
        nothing
end

function newPreGameLockablePaintable(paintableForm, lockedIndex)
    this = PreGameLockablePaintable()
    initPreGameLockablePaintable(this, paintableForm, lockedIndex)
    this
end


function paint(this::PreGameLockablePaintable, graphics, currentIndex, x, y)
        if AllBinary.isLocked(AllBinary.getInstance(LockedUtil)) && AllBinary.getSelectedIndex(AllBinary.getPaintableForm(this)) >= AllBinary.getLockedIndex(this)
            AllBinary.paintXY(AllBinary.getAnimation(this), graphics, AllBinary.getDx(AllBinary.getPaintableForm(this)) - this.halfWidth, AllBinary.getDy(AllBinary.getPaintableForm(this)) + Int32(34))
        end
        nothing
end


function getPaintableForm(this::PreGameLockablePaintable)
        return this.paintableForm
end

