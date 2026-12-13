#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input.resource
# java-import org.allbinary.input.motion.button.TouchButtonBlankResource
# java-import org.allbinary.input.motion.button.TouchButtonResource

# extends TouchButtonResource: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonDowngradeResource <: JObject
    TouchButtonDowngradeResource() = new()
end

const TouchButtonDowngradeResource_instanceValue = Ref{Any}(nothing)
const TouchButtonDowngradeResource_instanceSet = Ref(false)
function staticGet_instance(::Type{TouchButtonDowngradeResource})
    if !TouchButtonDowngradeResource_instanceSet[]
        TouchButtonDowngradeResource_instanceSet[] = true
        TouchButtonDowngradeResource_instanceValue[] = AllBinary.newTouchButtonDowngradeResource()
    end
    TouchButtonDowngradeResource_instanceValue[]
end
function staticSet_instance(::Type{TouchButtonDowngradeResource}, value)
    TouchButtonDowngradeResource_instanceSet[] = true
    TouchButtonDowngradeResource_instanceValue[] = value
end

function initFieldsTouchButtonDowngradeResource(this::TouchButtonDowngradeResource)
    nothing
end


function getInstance(::Type{TouchButtonDowngradeResource})
        return staticGet_instance(TouchButtonDowngradeResource)
end


function initTouchButtonDowngradeResource(this::TouchButtonDowngradeResource)
        jInitBase(:TouchButtonResource, this, "/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
        nothing
end

function newTouchButtonDowngradeResource()
    initializeJavaClass(TouchButtonDowngradeResource)
    this = TouchButtonDowngradeResource()
    initTouchButtonDowngradeResource(this)
    this
end

