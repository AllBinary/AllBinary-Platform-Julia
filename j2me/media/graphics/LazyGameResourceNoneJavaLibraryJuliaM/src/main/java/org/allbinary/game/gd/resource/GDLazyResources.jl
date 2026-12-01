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
# package org.allbinary.game.gd.resource

mutable struct GDLazyResources <: JObject
    imageResourceWidthArray::Any
    imageResourceHeightArray::Any
    requiredResourcesBeforeLoadingArray::Any
    GDLazyResources() = new()
end

const GDLazyResources_instanceValue = Ref{Any}(nothing)
const GDLazyResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GDLazyResources})
    if !GDLazyResources_instanceSet[]
        GDLazyResources_instanceSet[] = true
        GDLazyResources_instanceValue[] = newGDLazyResources()
    end
    GDLazyResources_instanceValue[]
end
function staticSet_instance(::Type{GDLazyResources}, value)
    GDLazyResources_instanceSet[] = true
    GDLazyResources_instanceValue[] = value
end

function initFieldsGDLazyResources(this::GDLazyResources)
    this.imageResourceWidthArray = nothing
    this.imageResourceHeightArray = nothing
    this.requiredResourcesBeforeLoadingArray = nothing
    this.imageResourceWidthArray = Int32[]
    this.imageResourceHeightArray = Int32[]
    this.requiredResourcesBeforeLoadingArray = Any[]
    nothing
end

function initGDLazyResources(this::GDLazyResources)
    initFieldsGDLazyResources(this)
end

function newGDLazyResources()
    this = GDLazyResources()
    initGDLazyResources(this)
    this
end


function getInstance(::Type{GDLazyResources})
        return staticGet_instance(GDLazyResources)
end

