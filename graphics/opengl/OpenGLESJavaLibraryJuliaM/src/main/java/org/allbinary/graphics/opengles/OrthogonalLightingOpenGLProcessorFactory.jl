#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

mutable struct OrthogonalLightingOpenGLProcessorFactory <: JObject
    sceneLightingOrthogonalModeOpenGLProcessor::Any
    sceneLightsOrthogonalModeOpenGLProcessor::Any
    OrthogonalLightingOpenGLProcessorFactory() = new()
end

const OrthogonalLightingOpenGLProcessorFactory_instanceValue = Ref{Any}(nothing)
const OrthogonalLightingOpenGLProcessorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OrthogonalLightingOpenGLProcessorFactory})
    if !OrthogonalLightingOpenGLProcessorFactory_instanceSet[]
        OrthogonalLightingOpenGLProcessorFactory_instanceSet[] = true
        OrthogonalLightingOpenGLProcessorFactory_instanceValue[] = newOrthogonalLightingOpenGLProcessorFactory()
    end
    OrthogonalLightingOpenGLProcessorFactory_instanceValue[]
end
function staticSet_instance(::Type{OrthogonalLightingOpenGLProcessorFactory}, value)
    OrthogonalLightingOpenGLProcessorFactory_instanceSet[] = true
    OrthogonalLightingOpenGLProcessorFactory_instanceValue[] = value
end

function initFieldsOrthogonalLightingOpenGLProcessorFactory(this::OrthogonalLightingOpenGLProcessorFactory)
    this.sceneLightingOrthogonalModeOpenGLProcessor = nothing
    this.sceneLightsOrthogonalModeOpenGLProcessor = nothing
    this.sceneLightingOrthogonalModeOpenGLProcessor = AllBinary.getInstance(NullOpenGLProcessorFactory)
    this.sceneLightsOrthogonalModeOpenGLProcessor = AllBinary.getInstance(NullOpenGLProcessorFactory)
    nothing
end

function initOrthogonalLightingOpenGLProcessorFactory(this::OrthogonalLightingOpenGLProcessorFactory)
    initFieldsOrthogonalLightingOpenGLProcessorFactory(this)
end

function newOrthogonalLightingOpenGLProcessorFactory()
    this = OrthogonalLightingOpenGLProcessorFactory()
    initOrthogonalLightingOpenGLProcessorFactory(this)
    this
end


function getInstance(::Type{OrthogonalLightingOpenGLProcessorFactory})
        return staticGet_instance(OrthogonalLightingOpenGLProcessorFactory)
end

