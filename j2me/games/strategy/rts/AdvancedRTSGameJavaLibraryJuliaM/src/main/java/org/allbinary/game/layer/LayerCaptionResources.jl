#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct LayerCaptionResources <: JObject
    RESOURCE::Any
    LayerCaptionResources() = new()
end

const LayerCaptionResources_instanceValue = Ref{Any}(nothing)
const LayerCaptionResources_instanceSet = Ref(false)
function staticGet_instance(::Type{LayerCaptionResources})
    if !LayerCaptionResources_instanceSet[]
        LayerCaptionResources_instanceSet[] = true
        LayerCaptionResources_instanceValue[] = newLayerCaptionResources()
    end
    LayerCaptionResources_instanceValue[]
end
function staticSet_instance(::Type{LayerCaptionResources}, value)
    LayerCaptionResources_instanceSet[] = true
    LayerCaptionResources_instanceValue[] = value
end

function initFieldsLayerCaptionResources(this::LayerCaptionResources)
    this.RESOURCE = nothing
    this.RESOURCE = "/unit_message_bubbled_box.png"
    nothing
end


function getInstance(::Type{LayerCaptionResources})
        return staticGet_instance(LayerCaptionResources)
end


function initLayerCaptionResources(this::LayerCaptionResources)
        initFieldsLayerCaptionResources(this)
        nothing
        nothing
end

function newLayerCaptionResources()
    this = LayerCaptionResources()
    initLayerCaptionResources(this)
    this
end

