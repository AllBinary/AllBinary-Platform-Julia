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

mutable struct ShakeEvent <: JObject
    ShakeEvent() = new()
end


function initFieldsShakeEvent(this::ShakeEvent)
    nothing
end


function initShakeEvent(this::ShakeEvent)
        initFieldsShakeEvent(this)
        nothing
        nothing
end

function newShakeEvent()
    initializeJavaClass(ShakeEvent)
    this = ShakeEvent()
    initShakeEvent(this)
    this
end

