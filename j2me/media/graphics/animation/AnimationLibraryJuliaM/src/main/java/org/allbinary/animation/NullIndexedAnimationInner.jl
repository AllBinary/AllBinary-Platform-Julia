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
# package org.allbinary.animation
# java-import javax.microedition.lcdui.Graphics

# extends NullIndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullIndexedAnimationInner <: JObject
    NullIndexedAnimationInner() = new()
end


function initFieldsNullIndexedAnimationInner(this::NullIndexedAnimationInner)
    nothing
end


function initNullIndexedAnimationInner(this::NullIndexedAnimationInner)
        jInitBase(:NullIndexedAnimation, this, AllBinary.newIndexedAnimationBehavior((1 % Int32), (250 % Int32)))
        nothing
end

function newNullIndexedAnimationInner()
    initializeJavaClass(NullIndexedAnimationInner)
    this = NullIndexedAnimationInner()
    initNullIndexedAnimationInner(this)
    this
end


function paintXY(this::NullIndexedAnimationInner, graphics::jOverloadType(:Graphics), x, y)
        nothing
        nothing
end

