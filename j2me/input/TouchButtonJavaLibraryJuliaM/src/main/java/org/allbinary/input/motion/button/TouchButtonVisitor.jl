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
# package org.allbinary.input.motion.button

mutable struct TouchButtonVisitor <: JObject
    TouchButtonVisitor() = new()
end


function initFieldsTouchButtonVisitor(this::TouchButtonVisitor)
    nothing
end

function initTouchButtonVisitor(this::TouchButtonVisitor)
    initFieldsTouchButtonVisitor(this)
end

function newTouchButtonVisitor()
    this = TouchButtonVisitor()
    initTouchButtonVisitor(this)
    this
end


function process(this::TouchButtonVisitor, touchButtonInput::jOverloadType(:TouchButtonInput), string)
        nothing
        nothing
end

