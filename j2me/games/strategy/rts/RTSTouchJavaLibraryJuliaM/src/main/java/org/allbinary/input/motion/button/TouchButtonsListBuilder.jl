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
# package org.allbinary.input.motion.button

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonsListBuilder <: JObject
    baseTouchInputList::Any
    TouchButtonsListBuilder() = new()
end


function initFieldsTouchButtonsListBuilder(this::TouchButtonsListBuilder)
    this.baseTouchInputList = nothing
    this.baseTouchInputList = newBasicArrayListD()
    nothing
end

function initTouchButtonsListBuilder(this::TouchButtonsListBuilder)
    initBaseTouchInput(this)
    initFieldsTouchButtonsListBuilder(this)
end

function newTouchButtonsListBuilder()
    this = TouchButtonsListBuilder()
    initTouchButtonsListBuilder(this)
    this
end


function addList(this::TouchButtonsListBuilder, list)
        local size::Int32 = AllBinary.size(this.baseTouchInputList)
        local baseTouchInput = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            baseTouchInput = (AllBinary.get(this.baseTouchInputList, index))
            AllBinary.addAllList(list, AllBinary.getList(baseTouchInput))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function add(this::TouchButtonsListBuilder, baseTouchInput)
        AllBinary.add(this.baseTouchInputList, baseTouchInput)
        nothing
end

