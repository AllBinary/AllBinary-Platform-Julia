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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonsListBuilder <: JObject
    baseTouchInputList_pTouchButtonsListBuilder::Any
    TouchButtonsListBuilder() = new(nothing)
end


function initFieldsTouchButtonsListBuilder(this::TouchButtonsListBuilder)
    this.baseTouchInputList_pTouchButtonsListBuilder = AllBinary.newBasicArrayListD()
    nothing
end

function initTouchButtonsListBuilder(this::TouchButtonsListBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsTouchButtonsListBuilder(this)
end

function newTouchButtonsListBuilder()
    this = TouchButtonsListBuilder()
    initTouchButtonsListBuilder(this)
    this
end


function addList(this::TouchButtonsListBuilder, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(this.baseTouchInputList_pTouchButtonsListBuilder)
        local baseTouchInput = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            baseTouchInput = (AllBinary.get(this.baseTouchInputList_pTouchButtonsListBuilder, index))
            AllBinary.addAllList(list, AllBinary.getList(baseTouchInput))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function add(this::TouchButtonsListBuilder, baseTouchInput::jOverloadType(:BaseTouchInput))
        AllBinary.add(this.baseTouchInputList_pTouchButtonsListBuilder, baseTouchInput)
        nothing
end

