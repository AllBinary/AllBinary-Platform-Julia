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
# package org.allbinary.game.collision.layer
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerProcessor

# extends LayerProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableInterfaceLayerProcessor <: JObject
    CollidableInterfaceLayerProcessor() = new()
end


function initFieldsCollidableInterfaceLayerProcessor(this::CollidableInterfaceLayerProcessor)
    nothing
end


function initCollidableInterfaceLayerProcessor(this::CollidableInterfaceLayerProcessor)
        jInitBase(:LayerProcessor, this, AllBinary.newCollidableInterfaceLayerManager())
        nothing
end

function newCollidableInterfaceLayerProcessor()
    initializeJavaClass(CollidableInterfaceLayerProcessor)
    this = CollidableInterfaceLayerProcessor()
    initCollidableInterfaceLayerProcessor(this)
    this
end


function processAt(this::CollidableInterfaceLayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:AllBinaryLayer), index)
        local collidableInterfaceCompositeInterface = (layerInterface)
        if AllBinary.isCollidable(AllBinary.getCollidableInferface(collidableInterfaceCompositeInterface), (collidableInterfaceCompositeInterface))
            AllBinary.process(AllBinary.getInstance(AllBinaryCollisionManager), AllBinary.getLayerManager(this), collidableInterfaceCompositeInterface, index)
        end
        nothing
end


function isProcessorLayer(this::CollidableInterfaceLayerProcessor, layerInterface::jOverloadType(:AllBinaryLayer))
        if AllBinary.implmentsCollidableInterface(layerInterface)
            return true
        else
            return false
        end
end

