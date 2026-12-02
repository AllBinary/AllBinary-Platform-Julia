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

# extends LayerManager: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SingleLayerLayerManager <: JObject
    SingleLayerLayerManager() = new()
end


function initFieldsSingleLayerLayerManager(this::SingleLayerLayerManager)
    nothing
end


function initSingleLayerLayerManager(this::SingleLayerLayerManager)
        jInitBase(:LayerManager, this, AllBinary.getInstance(LayerManagerNoDebug))
        nothing
end

function newSingleLayerLayerManager()
    initializeJavaClass(SingleLayerLayerManager)
    this = SingleLayerLayerManager()
    initSingleLayerLayerManager(this)
    this
end

