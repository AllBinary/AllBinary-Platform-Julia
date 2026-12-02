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
# package org.allbinary.layer
# java-import org.allbinary.string.CommonStrings
# java-interfaces LayerProcessor LayerProcessorInterface

mutable struct LayerProcessor <: JObject
    commonStrings::Any
    layerManager::Any
    LayerProcessor() = new(nothing, nothing)
end


function initFieldsLayerProcessor(this::LayerProcessor)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    nothing
end


function initLayerProcessor(this::LayerProcessor, layerManager::jOverloadType(:LayerManager))
        initFieldsLayerProcessor(this)
        this.layerManager = layerManager
        nothing
end

function newLayerProcessor(layerManager::jOverloadType(:LayerManager))
    initializeJavaClass(LayerProcessor)
    this = LayerProcessor()
    initLayerProcessor(this, layerManager)
    this
end


function processAt(this::LayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:AllBinaryLayer), index)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function isProcessorLayer(this::LayerProcessor, layerInterface::jOverloadType(:AllBinaryLayer))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function getLayerManager(this::LayerProcessor)
        return this.layerManager
end


function process(this::LayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local layerManager = AllBinary.getLayerManager(this)
        local size::Int32 = AllBinary.getSize(layerManager)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.processAt(this, allBinaryLayerManager, (AllBinary.getLayerAt(layerManager, index)), index)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

