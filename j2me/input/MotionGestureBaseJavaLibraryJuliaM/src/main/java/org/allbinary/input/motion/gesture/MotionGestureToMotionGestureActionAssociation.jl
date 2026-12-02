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
# package org.allbinary.input.motion.gesture
# java-import org.allbinary.game.input.CompleteMotionGestureInputEvent
# java-import org.allbinary.util.BasicArrayList

mutable struct MotionGestureToMotionGestureActionAssociation <: JObject
    list::Any
    motionGestureAction::Any
    MotionGestureToMotionGestureActionAssociation() = new(nothing, nothing)
end


function initFieldsMotionGestureToMotionGestureActionAssociation(this::MotionGestureToMotionGestureActionAssociation)
    
    
    nothing
end


function initMotionGestureToMotionGestureActionAssociation(this::MotionGestureToMotionGestureActionAssociation, list::jOverloadType(:BasicArrayList), commandAction::jOverloadType(:CompleteMotionGestureInputEvent))
        initFieldsMotionGestureToMotionGestureActionAssociation(this)
        this.list = list
        this.motionGestureAction = commandAction
        nothing
end

function newMotionGestureToMotionGestureActionAssociation(list::jOverloadType(:BasicArrayList), commandAction::jOverloadType(:CompleteMotionGestureInputEvent))
    initializeJavaClass(MotionGestureToMotionGestureActionAssociation)
    this = MotionGestureToMotionGestureActionAssociation()
    initMotionGestureToMotionGestureActionAssociation(this, list, commandAction)
    this
end


function getMotionGesture(this::MotionGestureToMotionGestureActionAssociation)
        return this.list
end


function setMotionGestures(this::MotionGestureToMotionGestureActionAssociation, list::jOverloadType(:BasicArrayList))
        this.list = list
        nothing
end


function getCommandAction(this::MotionGestureToMotionGestureActionAssociation)
        return this.motionGestureAction
end


function setMotionGestureAction(this::MotionGestureToMotionGestureActionAssociation, commandAction::jOverloadType(:CompleteMotionGestureInputEvent))
        this.motionGestureAction = commandAction
        nothing
end


function isMotionGestureArrayEquals(this::MotionGestureToMotionGestureActionAssociation, aList::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(aList)
        if AllBinary.size(this.list) != size
            return false
        end
        let
            local i::Int32 = size - (1 % Int32)
            while i >= (0 % Int32)
            try
            if aList.objectArray[i + 1] != this.list.objectArray[i + 1]
                return false
            end
            finally
                i -= Int32(1)
            end
            end
        end
        return true
end

