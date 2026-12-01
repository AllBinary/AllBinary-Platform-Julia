#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

mutable struct GeologicalResourceInfoHudPaintableSingleton <: JObject
    GeologicalResourceInfoHudPaintableSingleton() = new()
end

const GeologicalResourceInfoHudPaintableSingleton_instanceValue = Ref{Any}(nothing)
const GeologicalResourceInfoHudPaintableSingleton_instanceSet = Ref(false)
function staticGet_instance(::Type{GeologicalResourceInfoHudPaintableSingleton})
    if !GeologicalResourceInfoHudPaintableSingleton_instanceSet[]
        GeologicalResourceInfoHudPaintableSingleton_instanceSet[] = true
        GeologicalResourceInfoHudPaintableSingleton_instanceValue[] = newGeologicalResourceInfoHudPaintable()
    end
    GeologicalResourceInfoHudPaintableSingleton_instanceValue[]
end
function staticSet_instance(::Type{GeologicalResourceInfoHudPaintableSingleton}, value)
    GeologicalResourceInfoHudPaintableSingleton_instanceSet[] = true
    GeologicalResourceInfoHudPaintableSingleton_instanceValue[] = value
end

function initFieldsGeologicalResourceInfoHudPaintableSingleton(this::GeologicalResourceInfoHudPaintableSingleton)
    nothing
end

function initGeologicalResourceInfoHudPaintableSingleton(this::GeologicalResourceInfoHudPaintableSingleton)
    initFieldsGeologicalResourceInfoHudPaintableSingleton(this)
end

function newGeologicalResourceInfoHudPaintableSingleton()
    this = GeologicalResourceInfoHudPaintableSingleton()
    initGeologicalResourceInfoHudPaintableSingleton(this)
    this
end


function getInstance(::Type{GeologicalResourceInfoHudPaintableSingleton})
        return staticGet_instance(GeologicalResourceInfoHudPaintableSingleton)
end

