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
# package org.allbinary.game.ag.ai
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct NumberOnOwnGroupSequenceAIFactory <: JObject
    logUtil::Any
    NumberOnOwnGroupSequenceAIFactory() = new(nothing)
end


function initFieldsNumberOnOwnGroupSequenceAIFactory(this::NumberOnOwnGroupSequenceAIFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initNumberOnOwnGroupSequenceAIFactory(this::NumberOnOwnGroupSequenceAIFactory)
    initFieldsNumberOnOwnGroupSequenceAIFactory(this)
end

function newNumberOnOwnGroupSequenceAIFactory()
    this = NumberOnOwnGroupSequenceAIFactory()
    initNumberOnOwnGroupSequenceAIFactory(this)
    this
end


function getInstance(this::NumberOnOwnGroupSequenceAIFactory, hashtable::jOverloadType(:ABHashtable), artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        local integerArray = AllBinary.getInstance(NumberInSameGroupSequence).NUMBER_ON_SAME_TEAM_SEQUENCE
        local list = AllBinary.newBasicArrayListD()
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(integerArray)
            try
            local integerCanBeNull = AllBinary.get(hashtable, (integerArray[index + 1]))
            if integerCanBeNull === nothing
                break
            end
            AllBinary.add(list, integerCanBeNull)
            finally
                index += Int32(1)
            end
            end
        end
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Total AI Properties: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(list))
        AllBinary.append(stringBuffer, " == Total AI: ")
        AllBinary.appendint(stringBuffer, jArrayLength(artificialIntelligenceInterface))
        AllBinary.append(stringBuffer, " + 1")
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, commonStrings.GET_INSTANCE)
        if jArrayLength(artificialIntelligenceInterface) - (1 % Int32) > AllBinary.size(list)
            throw(jNewException("Exception", "Not enough AI properties."))
        end
        if jArrayLength(artificialIntelligenceInterface) - (1 % Int32) < AllBinary.size(list)
            throw(jNewException("Exception", "Too Many AI properties."))
        end
        local numberOnSameTeam = jNewArray(Int32, AllBinary.size(list), nothing)
        let
            index = (0 % Int32)
            while index < jArrayLength(numberOnSameTeam)
            try
            numberOnSameTeam[index + 1] = (list.objectArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.newNumberOnOwnGroupSequenceAI(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
end

