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
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyEventSourceInterface
# java-import org.allbinary.game.input.Input
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.GameKeyEventFactory
# java-import org.allbinary.game.input.mapping.InputToGameKeyMapping
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-interfaces TouchButtonInput GameKeyEventSourceInterface

# extends Input: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonInput <: JObject
    logUtil::Any
    gameKeyEventFactory::Any
    TOUCH_BUTTON_SOURCE_ID::Int32
    gameKeyEvent::Any
    TouchButtonInput() = new(nothing, nothing, Int32(0), nothing)
end


function initFieldsTouchButtonInput(this::TouchButtonInput)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
    this.TOUCH_BUTTON_SOURCE_ID = this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID
    this.gameKeyEvent = staticGet_NONE(GameKeyEvent)
    nothing
end


function initTouchButtonInput(this::TouchButtonInput, id, name)
        jInitBase(:Input, this, id, name)
        initFieldsTouchButtonInput(this)
        local inputFactory = AllBinary.getInstance(InputFactory)
        AllBinary.add(inputFactory, AllBinary.getId(this), this)
        nothing
end

function newTouchButtonInput(id, name)
    initializeJavaClass(TouchButtonInput)
    this = TouchButtonInput()
    initTouchButtonInput(this, id, name)
    this
end


function update(this::TouchButtonInput, inputToGameKeyMapping::jOverloadType(:InputToGameKeyMapping))
        try
            local gameKey = AllBinary.getInstance(inputToGameKeyMapping, AllBinary.getId(this))
            this.gameKeyEvent = AllBinary.getInstanceForInput(this.gameKeyEventFactory, this, gameKey)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.UPDATE, e)
        end
        nothing
end


function getSourceId(this::TouchButtonInput)
        return this.TOUCH_BUTTON_SOURCE_ID
end


function getGameKeyEvent(this::TouchButtonInput)
        return this.gameKeyEvent
end

