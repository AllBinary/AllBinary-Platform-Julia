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
# package org.allbinary.game.ag.ai.sequence
# java-import org.allbinary.ai.ArtificialIntelligence
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.ai.ArtificialIntelligenceTransitionInterface
# java-import org.allbinary.game.ag.ai.ArrayAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil

# extends ArrayAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SequenceAI <: JObject
    index::Int32
    SequenceAI() = new(Int32(0))
end

const SequenceAI_SEQUENCE_AIValue = Ref{Any}(nothing)
const SequenceAI_SEQUENCE_AISet = Ref(false)
function staticGet_SEQUENCE_AI(::Type{SequenceAI})
    if !SequenceAI_SEQUENCE_AISet[]
        SequenceAI_SEQUENCE_AISet[] = true
        SequenceAI_SEQUENCE_AIValue[] = "Sequence AI"
    end
    SequenceAI_SEQUENCE_AIValue[]
end
function staticSet_SEQUENCE_AI(::Type{SequenceAI}, value)
    SequenceAI_SEQUENCE_AISet[] = true
    SequenceAI_SEQUENCE_AIValue[] = value
end

function initFieldsSequenceAI(this::SequenceAI)
    
    nothing
end


function initSequenceAI(this::SequenceAI, artificialIntelligenceInterfaceArray, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:ArrayAI, this, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput)
        initFieldsSequenceAI(this)
        nothing
end

function newSequenceAI(artificialIntelligenceInterfaceArray, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(SequenceAI)
    this = SequenceAI()
    initSequenceAI(this, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput)
    this
end


function processAI(this::SequenceAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        AllBinary.processAI(AllBinary.getArtificialIntelligenceInterface(this)[this.index + 1], allBinaryLayerManager)
        nothing
end


function next(this::SequenceAI)
        this.index += Int32(1)
        local artificialIntelligenceInterface = AllBinary.getSelectedArtificialIntelligenceInterface(this)
        if AllBinary.getId(artificialIntelligenceInterface) == staticGet_AI_ID(ArtificialIntelligence)
            local artificialIntelligenceTransitionInterface = (artificialIntelligenceInterface)
            AllBinary.transition(artificialIntelligenceTransitionInterface)
        end
        nothing
end


function getIndex(this::SequenceAI)
        return this.index
end


function setIndex(this::SequenceAI, index)
        this.index = index
        nothing
end


function getSelectedArtificialIntelligenceInterface(this::SequenceAI)
        return AllBinary.getArtificialIntelligenceInterface(this)[this.index + 1]
end


function getName(this::SequenceAI)
        return staticGet_SEQUENCE_AI(SequenceAI)
end


function toString(this::SequenceAI)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, jSuperInvoke(AllBinary.toString, ArrayAI, this))
        AllBinary.append(stringBuffer, " Selected AI: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getSelectedArtificialIntelligenceInterface(this)))
        return AllBinary.toString(stringBuffer)
end

