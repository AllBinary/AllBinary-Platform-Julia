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
# package org.allbinary.game.tick
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerProcessor

# extends LayerProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OptimizedTickableLayerProcessor <: JObject
    OptimizedTickableLayerProcessor() = new()
end


function initFieldsOptimizedTickableLayerProcessor(this::OptimizedTickableLayerProcessor)
    nothing
end


function initOptimizedTickableLayerProcessor(this::OptimizedTickableLayerProcessor)
        jInitBase(:LayerProcessor, this, AllBinary.newOptimizedTickableLayerManager())
        nothing
end

function newOptimizedTickableLayerProcessor()
    initializeJavaClass(OptimizedTickableLayerProcessor)
    this = OptimizedTickableLayerProcessor()
    initOptimizedTickableLayerProcessor(this)
    this
end


function processAt(this::OptimizedTickableLayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:AllBinaryLayer), index)
        local tickableInterface = (layerInterface)
        AllBinary.processTick(tickableInterface, allBinaryLayerManager)
        nothing
end


function isProcessorLayer(this::OptimizedTickableLayerProcessor, layerInterface::jOverloadType(:AllBinaryLayer))
        if AllBinary.implmentsTickableInterface(layerInterface)
            return true
        else
            return false
        end
end

