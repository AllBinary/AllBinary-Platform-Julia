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
# java-import org.allbinary.game.ag.ai.sequence.SequenceAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends SequenceAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NumberOnOwnGroupSequenceAI <: JObject
    numberOnSameTeam::Any
    NumberOnOwnGroupSequenceAI() = new(nothing)
end


function initFieldsNumberOnOwnGroupSequenceAI(this::NumberOnOwnGroupSequenceAI)
    
    nothing
end


function initNumberOnOwnGroupSequenceAI(this::NumberOnOwnGroupSequenceAI, numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:SequenceAI, this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        initFieldsNumberOnOwnGroupSequenceAI(this)
        this.numberOnSameTeam = numberOnSameTeam
        nothing
end

function newNumberOnOwnGroupSequenceAI(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(NumberOnOwnGroupSequenceAI)
    this = NumberOnOwnGroupSequenceAI()
    initNumberOnOwnGroupSequenceAI(this, numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
    this
end


function processAI(this::NumberOnOwnGroupSequenceAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local layerInterface = AllBinary.getOwnerLayerInterface(this)
        local index::Int32 = AllBinary.getIndex(this)
        if jArrayLength(this.numberOnSameTeam) > index
            local size::Int32 = AllBinary.getGroupSizeFromInterface(AllBinary.getInstance(GroupLayerManagerListener), layerInterface)
            if AllBinary.intValue(this.numberOnSameTeam[index + 1]) > size
                AllBinary.next(this)
            end
        end
        jSuperInvoke(AllBinary.processAI, SequenceAI, this, allBinaryLayerManager)
        nothing
end

