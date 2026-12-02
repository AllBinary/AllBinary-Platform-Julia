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
# package org.allbinary.input.motion.gesture.configuration
# java-import org.allbinary.game.input.CompleteMotionGestureInputEvent
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct MotionGestureConfiguration <: JObject
    diagonalMotionGestureAllowed::Bool
    diagonalTolerance::Int32
    minimumMotionGesture::Int32
    button::Any
    color::Any
    executingActions::Bool
    mouseButtonMask::Int32
    activeCommands::Any
    MotionGestureConfiguration() = new(false, Int32(0), Int32(0), nothing, nothing, false, Int32(0), nothing)
end


function initFieldsMotionGestureConfiguration(this::MotionGestureConfiguration)
    this.diagonalMotionGestureAllowed = true
    this.diagonalTolerance = (7 % Int32)
    this.minimumMotionGesture = (9 % Int32)
    this.button = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.color = AllBinary.getInstance(BasicColorFactory).BLUE
    this.executingActions = true
    this.mouseButtonMask = (0 % Int32)
    this.activeCommands = AllBinary.newBasicArrayListD()
    nothing
end


function initMotionGestureConfiguration(this::MotionGestureConfiguration)
        initFieldsMotionGestureConfiguration(this)
        nothing
        nothing
end

function newMotionGestureConfiguration()
    initializeJavaClass(MotionGestureConfiguration)
    this = MotionGestureConfiguration()
    initMotionGestureConfiguration(this)
    this
end


function addMotionGestureAction(this::MotionGestureConfiguration, list::jOverloadType(:BasicArrayList), commandAction::jOverloadType(:CompleteMotionGestureInputEvent))
        AllBinary.add(this.activeCommands, AllBinary.newMotionGestureToMotionGestureActionAssociation(list, commandAction))
        nothing
end


function clearMotionGestureAction(this::MotionGestureConfiguration)
        AllBinary.clear(this.activeCommands)
        nothing
end


function getAssociateCommandActionsList(this::MotionGestureConfiguration)
        return this.activeCommands
end


function isDiagonalMotionGestureAllowed(this::MotionGestureConfiguration)
        return this.diagonalMotionGestureAllowed
end


function isExecutingActionsAllowed(this::MotionGestureConfiguration)
        return this.executingActions
end


function setExecutingActionsAllowed(this::MotionGestureConfiguration, executingActionAllowed)
        this.executingActions = executingActionAllowed
        nothing
end


function setDiagonalMotionGestureAllowed(this::MotionGestureConfiguration, diagonalMotionGestureAllowed)
        this.diagonalMotionGestureAllowed = diagonalMotionGestureAllowed
        nothing
end


function getDiagonalTolerance(this::MotionGestureConfiguration)
        return this.diagonalTolerance
end


function setDiagonalTolerance(this::MotionGestureConfiguration, diagonalTolerance)
        this.diagonalTolerance = diagonalTolerance
        nothing
end


function getMinimumMotionGesture(this::MotionGestureConfiguration)
        return this.minimumMotionGesture
end


function setMinimumMotionGesture(this::MotionGestureConfiguration, minimumMotionGesture)
        this.minimumMotionGesture = minimumMotionGesture
        nothing
end


function getButton(this::MotionGestureConfiguration)
        return this.button
end


function setButton(this::MotionGestureConfiguration, button)
        this.button = button
        nothing
end


function getColor(this::MotionGestureConfiguration)
        return this.color
end


function setColor(this::MotionGestureConfiguration, color::jOverloadType(:BasicColor))
        this.color = color
        nothing
end


function getMouseButtonMask(this::MotionGestureConfiguration)
        return this.mouseButtonMask
end


function setMouseButtonMask(this::MotionGestureConfiguration, mouseButtonMask)
        this.mouseButtonMask = mouseButtonMask
        nothing
end

