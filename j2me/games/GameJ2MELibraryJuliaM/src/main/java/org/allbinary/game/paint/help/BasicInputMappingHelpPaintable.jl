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
# package org.allbinary.game.paint.help
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.input.Input
# java-import org.allbinary.game.input.PlatformInputMappingFactory
# java-import org.allbinary.game.input.mapping.GameInputMapping
# java-import org.allbinary.game.input.mapping.PersistentInputMapping
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayList

# extends HelpPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicInputMappingHelpPaintable <: JObject
    gameInputMappingArray::Any
    NONE::Any
    BasicInputMappingHelpPaintable() = new(nothing, nothing)
end


function initFieldsBasicInputMappingHelpPaintable(this::BasicInputMappingHelpPaintable)
    
    this.NONE = AllBinary.getInstance(GameKeyFactory).NONE
    nothing
end


function initBasicInputMappingHelpPaintable(this::BasicInputMappingHelpPaintable, gameInputMappingArray, basicColor::jOverloadType(:BasicColor))
        jInitBase(:HelpPaintable, this, "Help Screen", AllBinary.getInstance(BasicColorFactory).BLACK, basicColor)
        initFieldsBasicInputMappingHelpPaintable(this)
        this.gameInputMappingArray = gameInputMappingArray
        AllBinary.update(this, this.NONE, this.NONE)
        nothing
end

function newBasicInputMappingHelpPaintable(gameInputMappingArray, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(BasicInputMappingHelpPaintable)
    this = BasicInputMappingHelpPaintable()
    initBasicInputMappingHelpPaintable(this, gameInputMappingArray, basicColor)
    this
end


function update(this::BasicInputMappingHelpPaintable, selectedGameKey::jOverloadType(:GameKey), selectedInput::jOverloadType(:Input))
        local gameKeyMapping = AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory))
        local EQUAL = " = "
        local stringMaker = AllBinary.newStringMaker()
        local size::Int32 = jArrayLength(this.gameInputMappingArray)
        local keyInfo = jNewArray(Any, size, nothing)
        local gameInputMapping = nothing
        local gameKey = nothing
        local list = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            gameInputMapping = this.gameInputMappingArray[index + 1]
            gameKey = AllBinary.getGameKey(gameInputMapping)
            list = AllBinary.getMappedInput(AllBinary.getInputMapping(gameKeyMapping), gameKey)
            AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
            keyInfo[index + 1] = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringMaker, AllBinary.getName(gameInputMapping)), EQUAL), AllBinary.get(this, list)))
            finally
                index += Int32(1)
            end
            end
        end
        jSuperInvoke(AllBinary.setInputInfoP, HelpPaintable, this, keyInfo)
        nothing
end


function get(this::BasicInputMappingHelpPaintable, keyList::jOverloadType(:BasicArrayList))
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local stringBuffer = AllBinary.newStringMaker()
        local AND = "and "
        local key = nothing
        local size::Int32 = AllBinary.size(keyList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            key = (keyList.objectArray[index + 1])
            AllBinary.append(stringBuffer, AllBinary.getName(key))
            if index + (1 % Int32) < AllBinary.size(keyList)
                if AllBinary.size(keyList) == (2 % Int32)
                    AllBinary.append(AllBinary.append(stringBuffer, commonSeps.SPACE), AND)
                else
                    if index + (2 % Int32) == AllBinary.size(keyList)
                        AllBinary.append(stringBuffer, commonSeps.COMMA_SEP)
                        AllBinary.append(stringBuffer, AND)
                    else
                        AllBinary.append(stringBuffer, commonSeps.COMMA_SEP)
                    end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.toString(stringBuffer)
end

