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
# package org.allbinary.graphics.opengles

mutable struct OpenGLFeatureUtil <: JObject
    anyThreed::Bool
    OpenGLFeatureUtil() = new()
end

const OpenGLFeatureUtil_instanceValue = Ref{Any}(nothing)
const OpenGLFeatureUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLFeatureUtil})
    if !OpenGLFeatureUtil_instanceSet[]
        OpenGLFeatureUtil_instanceSet[] = true
        OpenGLFeatureUtil_instanceValue[] = newOpenGLFeatureUtil()
    end
    OpenGLFeatureUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLFeatureUtil}, value)
    OpenGLFeatureUtil_instanceSet[] = true
    OpenGLFeatureUtil_instanceValue[] = value
end

function initFieldsOpenGLFeatureUtil(this::OpenGLFeatureUtil)
    this.anyThreed = false
    
    nothing
end


function getInstance(::Type{OpenGLFeatureUtil})
        return staticGet_instance(OpenGLFeatureUtil)
end


function initOpenGLFeatureUtil(this::OpenGLFeatureUtil)
        initFieldsOpenGLFeatureUtil(this)
        local openGLConfiguration = AllBinary.getInstance(OpenGLConfiguration)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        this.anyThreed = AllBinary.isOpenGL(openGLConfiguration) && (AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D))
        nothing
end

function newOpenGLFeatureUtil()
    this = OpenGLFeatureUtil()
    initOpenGLFeatureUtil(this)
    this
end


function isAnyThreed(this::OpenGLFeatureUtil)
        return this.anyThreed
end

