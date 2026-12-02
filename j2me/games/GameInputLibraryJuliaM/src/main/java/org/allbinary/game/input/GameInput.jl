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
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList

mutable struct GameInput <: JObject
    logUtil::Any
    commonStrings::Any
    gameKeyEventList::Any
    removalGameKeyEventList::Any
    isRemoveDuplicateKeyPresses::Bool
    GameInput() = new(nothing, nothing, nothing, nothing, false)
end


function initFieldsGameInput(this::GameInput)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    nothing
end


function initGameInput(this::GameInput, gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList))
        initFieldsGameInput(this)
        this.gameKeyEventList = gameKeyEventList
        this.removalGameKeyEventList = removalGameKeyEventList
        this.isRemoveDuplicateKeyPresses = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).REMOVE_DUPLICATE_KEY_PRESSES)
        nothing
end

function newGameInput(gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList))
    initializeJavaClass(GameInput)
    this = GameInput()
    initGameInput(this, gameKeyEventList, removalGameKeyEventList)
    this
end


function add(this::GameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if this.isRemoveDuplicateKeyPresses && AllBinary.contains(this.gameKeyEventList, gameKeyEvent)
            return
        end
        if gameKeyEvent !== nothing
            AllBinary.add(this.gameKeyEventList, gameKeyEvent)
        else
            AllBinary.putF(this.logUtil, "Danger Passed Null GameKeyEvent", this, this.commonStrings.ADD)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function addForRemoval(this::GameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.add(this.removalGameKeyEventList, gameKeyEvent)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function isForRemoval(this::GameInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return AllBinary.contains(this.removalGameKeyEventList, gameKeyEvent)
        finally
            Base.unlock(jLock)
        end
    end
end


function clear(this::GameInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.clear(this.gameKeyEventList)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removeNonAIInputGameKeyEvents(this::GameInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local list = this.gameKeyEventList
        local gameKeyEvent = nothing
        let
            local index::Int32 = AllBinary.size(list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            gameKeyEvent = (list.objectArray[index + 1])
            if AllBinary.getSourceId(gameKeyEvent) != (1 % Int32)
                AllBinary.removeAt(list, index)
            end
            finally
            end
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function update(this::GameInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local removeList = this.removalGameKeyEventList
        local list = this.gameKeyEventList
        local size::Int32 = AllBinary.size(removeList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = removeList.objectArray[index + 1]
            let
                local index2::Int32 = AllBinary.size(list)
                while (index2 -= Int32(1)) >= (0 % Int32)
                try
                if list.objectArray[index2 + 1] == anyType
                    AllBinary.removeAt(list, index2)
                end
                finally
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(removeList)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function getRemovalGameKeyEventList(this::GameInput)
        return this.removalGameKeyEventList
end


function getGameKeyEventList(this::GameInput)
        return this.gameKeyEventList
end

