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
# java-import org.allbinary.input.motion.button.TouchButtonResource

# extends TouchButtonResource: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonUpgradeResource <: JObject
    TouchButtonUpgradeResource() = new()
end

const TouchButtonUpgradeResource_instanceValue = Ref{Any}(nothing)
const TouchButtonUpgradeResource_instanceSet = Ref(false)
function staticGet_instance(::Type{TouchButtonUpgradeResource})
    if !TouchButtonUpgradeResource_instanceSet[]
        TouchButtonUpgradeResource_instanceSet[] = true
        TouchButtonUpgradeResource_instanceValue[] = AllBinary.newTouchButtonUpgradeResource()
    end
    TouchButtonUpgradeResource_instanceValue[]
end
function staticSet_instance(::Type{TouchButtonUpgradeResource}, value)
    TouchButtonUpgradeResource_instanceSet[] = true
    TouchButtonUpgradeResource_instanceValue[] = value
end

function initFieldsTouchButtonUpgradeResource(this::TouchButtonUpgradeResource)
    nothing
end


function getInstance(::Type{TouchButtonUpgradeResource})
        return staticGet_instance(TouchButtonUpgradeResource)
end


function initTouchButtonUpgradeResource(this::TouchButtonUpgradeResource)
        jInitBase(:TouchButtonResource, this, "/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
        nothing
end

function newTouchButtonUpgradeResource()
    initializeJavaClass(TouchButtonUpgradeResource)
    this = TouchButtonUpgradeResource()
    initTouchButtonUpgradeResource(this)
    this
end

