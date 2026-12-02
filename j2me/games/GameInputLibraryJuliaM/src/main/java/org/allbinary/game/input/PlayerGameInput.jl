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
# package org.allbinary.game.input
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.GameKeyEventListenerInterface
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.util.BasicArrayList
# java-interfaces PlayerGameInput GameKeyEventListenerInterface

# extends GameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlayerGameInput <: JObject
    gameInputStrings::Any
    playerInputId::Int32
    PlayerGameInput() = new(nothing, Int32(0))
end


function initFieldsPlayerGameInput(this::PlayerGameInput)
    this.gameInputStrings = AllBinary.getInstance(GameInputStrings)
    
    nothing
end


function initPlayerGameInput(this::PlayerGameInput, gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList), playerInputId)
        jInitBase(:GameInput, this, gameKeyEventList, removalGameKeyEventList)
        initFieldsPlayerGameInput(this)
        this.playerInputId = playerInputId
        nothing
end

function newPlayerGameInput(gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList), playerInputId)
    initializeJavaClass(PlayerGameInput)
    this = PlayerGameInput()
    initPlayerGameInput(this, gameKeyEventList, removalGameKeyEventList, playerInputId)
    this
end


function onPressGameKeyEvent(this::PlayerGameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.add(this, gameKeyEvent)
        AllBinary.addForRemoval(this, gameKeyEvent)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onDownGameKeyEvent(this::PlayerGameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.add(this, gameKeyEvent)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onDownKeyEvent(this::PlayerGameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.add(this, gameKeyEvent)
        AllBinary.addForRemoval(this, gameKeyEvent)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onDownKey(this::PlayerGameInput, gameKeyEvent::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).START_LABEL), AllBinary.toString(gameKeyEvent))), this, this.gameInputStrings.ON_DOWN_GAME_KEY)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onUpGameKeyEvent(this::PlayerGameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.addForRemoval(this, gameKeyEvent)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onUpKeyEvent(this::PlayerGameInput, gameKeyEvent::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        nothing
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onEvent(this::PlayerGameInput, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function getPlayerInputId(this::PlayerGameInput)
        return this.playerInputId
end

