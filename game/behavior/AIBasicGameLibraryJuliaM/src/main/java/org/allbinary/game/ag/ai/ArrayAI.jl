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
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.game.ai.BasicAI

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ArrayAI <: JObject
    artificialIntelligenceInterfaceArray::Any
    ArrayAI() = new(nothing)
end


function initFieldsArrayAI(this::ArrayAI)
    
    nothing
end


function initArrayAI(this::ArrayAI, artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsArrayAI(this)
        this.artificialIntelligenceInterfaceArray = artificialIntelligenceInterface
        nothing
end

function newArrayAI(artificialIntelligenceInterface, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(ArrayAI)
    this = ArrayAI()
    initArrayAI(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
    this
end


function processAI(this::ArrayAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local size::Int32 = jArrayLength(this.artificialIntelligenceInterfaceArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.processAI(this.artificialIntelligenceInterfaceArray[index + 1], allBinaryLayerManager)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getArtificialIntelligenceInterface(this::ArrayAI)
        return this.artificialIntelligenceInterfaceArray
end

