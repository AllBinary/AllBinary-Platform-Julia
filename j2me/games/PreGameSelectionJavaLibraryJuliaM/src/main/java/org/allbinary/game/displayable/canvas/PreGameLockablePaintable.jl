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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.image.GameFeatureImageCacheFactory
# java-import org.allbinary.logic.system.security.licensing.LockedResources
# java-import org.allbinary.logic.system.security.licensing.LockedUtil
# java-import org.allbinary.graphics.form.LockablePaintable
# java-import org.allbinary.graphics.form.ScrollCurrentSelectionForm

# extends LockablePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameLockablePaintable <: JObject
    halfWidth_pPreGameLockablePaintable::Int32
    paintableForm_pPreGameLockablePaintable::Any
    PreGameLockablePaintable() = new(Int32(0), nothing)
end


function initFieldsPreGameLockablePaintable(this::PreGameLockablePaintable)
    
    
    nothing
end


function initPreGameLockablePaintable(this::PreGameLockablePaintable, paintableForm::jOverloadType(:ScrollCurrentSelectionForm), lockedIndex)
        jInitBase(:LockablePaintable, this, lockedIndex)
        initFieldsPreGameLockablePaintable(this)
        this.paintableForm_pPreGameLockablePaintable = paintableForm
        this.halfWidth_pPreGameLockablePaintable = jDivide(AllBinary.getWidth(AllBinary.getWithKey(AllBinary.getInstance(GameFeatureImageCacheFactory), AllBinary.getInstance(LockedResources).LOCKED_DEMO_GAME_FEATURE_RESOURCE)), (2 % Int32))
        nothing
end

function newPreGameLockablePaintable(paintableForm::jOverloadType(:ScrollCurrentSelectionForm), lockedIndex)
    initializeJavaClass(PreGameLockablePaintable)
    this = PreGameLockablePaintable()
    initPreGameLockablePaintable(this, paintableForm, lockedIndex)
    this
end


function paint(this::PreGameLockablePaintable, graphics::jOverloadType(:Graphics), currentIndex, x, y)
        if AllBinary.isLocked(AllBinary.getInstance(LockedUtil)) && AllBinary.getSelectedIndex(AllBinary.getPaintableForm(this)) >= AllBinary.getLockedIndex(this)
            AllBinary.paintXY(AllBinary.getAnimation(this), graphics, AllBinary.getDx(AllBinary.getPaintableForm(this)) - this.halfWidth_pPreGameLockablePaintable, jAdd(AllBinary.getDy(AllBinary.getPaintableForm(this)), (34 % Int32)))
        end
        nothing
end


function getPaintableForm(this::PreGameLockablePaintable)
        return this.paintableForm_pPreGameLockablePaintable
end

