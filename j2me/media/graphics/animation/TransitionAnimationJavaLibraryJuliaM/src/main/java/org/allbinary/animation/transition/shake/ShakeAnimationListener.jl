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
# package org.allbinary.animation.transition.shake

mutable struct ShakeAnimationListener <: JObject
    ShakeAnimationListener() = new()
end


function initFieldsShakeAnimationListener(this::ShakeAnimationListener)
    nothing
end

function initShakeAnimationListener(this::ShakeAnimationListener)
    initFieldsShakeAnimationListener(this)
end

function newShakeAnimationListener()
    this = ShakeAnimationListener()
    initShakeAnimationListener(this)
    this
end


function onSmallShakeEvent(this::ShakeAnimationListener)
        nothing
        nothing
end


function onMediumShakeEvent(this::ShakeAnimationListener)
        nothing
        nothing
end


function onLargeShakeEvent(this::ShakeAnimationListener)
        nothing
        nothing
end


function onShakeEvent(this::ShakeAnimationListener, shakeEvent::jOverloadType(:ShakeEvent))
        nothing
        nothing
end


function getType(this::ShakeAnimationListener)
        return (0 % Int32)
end

