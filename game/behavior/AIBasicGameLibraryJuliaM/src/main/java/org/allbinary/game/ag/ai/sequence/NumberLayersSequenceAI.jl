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
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends SequenceAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NumberLayersSequenceAI <: JObject
    numberOfLayersLeft::Int32
    NumberLayersSequenceAI() = new(Int32(0))
end


function initFieldsNumberLayersSequenceAI(this::NumberLayersSequenceAI)
    
    nothing
end


function initNumberLayersSequenceAI(this::NumberLayersSequenceAI, numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:SequenceAI, this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        initFieldsNumberLayersSequenceAI(this)
        this.numberOfLayersLeft = numberOfEnemiesLeft
        nothing
end

function newNumberLayersSequenceAI(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(NumberLayersSequenceAI)
    this = NumberLayersSequenceAI()
    initNumberLayersSequenceAI(this, numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
    this
end


function processAI(this::NumberLayersSequenceAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if AllBinary.getIndex(this) == (0 % Int32)
            if AllBinary.getSize(allBinaryLayerManager) < this.numberOfLayersLeft
                AllBinary.setIndex(this, (1 % Int32))
            end
        end
        jSuperInvoke(AllBinary.processAI, SequenceAI, this, allBinaryLayerManager)
        nothing
end

