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
# package org.allbinary.ai
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerProcessor

# extends LayerProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ArtificialIntelligenceLayerProcessor <: JObject
    ArtificialIntelligenceLayerProcessor() = new()
end


function initFieldsArtificialIntelligenceLayerProcessor(this::ArtificialIntelligenceLayerProcessor)
    nothing
end


function initArtificialIntelligenceLayerProcessor(this::ArtificialIntelligenceLayerProcessor)
        jInitBase(:LayerProcessor, this, AllBinary.newArtificialIntelligenceLayerManager())
        nothing
end

function newArtificialIntelligenceLayerProcessor()
    initializeJavaClass(ArtificialIntelligenceLayerProcessor)
    this = ArtificialIntelligenceLayerProcessor()
    initArtificialIntelligenceLayerProcessor(this)
    this
end


function processAt(this::ArtificialIntelligenceLayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:AllBinaryLayer), index)
        local artificialIntelligenceCompositeInterface = (layerInterface)
        AllBinary.processAI(AllBinary.getArtificialIntelligenceInterface(artificialIntelligenceCompositeInterface), allBinaryLayerManager)
        nothing
end


function isProcessorLayer(this::ArtificialIntelligenceLayerProcessor, layerInterface::jOverloadType(:AllBinaryLayer))
        if AllBinary.implmentsArtificialIntelligenceCompositeInterface(layerInterface)
            return true
        else
            return false
        end
end

