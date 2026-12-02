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

mutable struct OpenGLFeatureFactory <: JObject
    OPENGL_OPTIONS::Any
    OPENGL::Any
    OPENGL_SURFACE_VIEW::Any
    OPENGL_2D::Any
    OPENGL_3D::Any
    OPENGL_2D_AND_3D::Any
    OPENGL_AUTO_SELECT::Any
    OPENGL_MINIMUM::Any
    OPENGL_AS_GAME_THREAD::Any
    OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS::Any
    IMAGE_COLOR_DEPTH_4444::Any
    IMAGE_COLOR_DEPTH_8888::Any
    IMAGE_COLOR_DEPTH_565::Any
    OPENGL_COLOR_DEPTH_4444::Any
    OPENGL_COLOR_DEPTH_8888::Any
    OPENGL_COLOR_DEPTH_565::Any
    OPENGL_DRAW_TEXTURE::Any
    OPENGL_VERTEX_BUFFER_OBJECT::Any
    OPENGL_SIMPLE_OBJECT3D_PROCESSOR::Any
    OPENGL_COMPLEX_OBJECT3D_PROCESSOR::Any
    OPENGL_SIMPLE_TEXTURE_PROCESSOR::Any
    OPENGL_COMPLEX_TEXTURE_PROCESSOR::Any
    OpenGLFeatureFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const OpenGLFeatureFactory_instanceValue = Ref{Any}(nothing)
const OpenGLFeatureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLFeatureFactory})
    if !OpenGLFeatureFactory_instanceSet[]
        OpenGLFeatureFactory_instanceSet[] = true
        OpenGLFeatureFactory_instanceValue[] = AllBinary.newOpenGLFeatureFactory()
    end
    OpenGLFeatureFactory_instanceValue[]
end
function staticSet_instance(::Type{OpenGLFeatureFactory}, value)
    OpenGLFeatureFactory_instanceSet[] = true
    OpenGLFeatureFactory_instanceValue[] = value
end

function initFieldsOpenGLFeatureFactory(this::OpenGLFeatureFactory)
    this.OPENGL_OPTIONS = AllBinary.newOpenGLFeature("OpenGL Options")
    this.OPENGL = AllBinary.newOpenGLFeature("OpenGL")
    this.OPENGL_SURFACE_VIEW = AllBinary.newOpenGLFeature("GLSurfaceView")
    this.OPENGL_2D = AllBinary.newOpenGLFeature("OpenGL 2D")
    this.OPENGL_3D = AllBinary.newOpenGLFeature("OpenGL 3D")
    this.OPENGL_2D_AND_3D = AllBinary.newOpenGLFeature("OpenGL 2D/3D")
    this.OPENGL_AUTO_SELECT = AllBinary.newOpenGLFeature("Auto Select")
    this.OPENGL_MINIMUM = AllBinary.newOpenGLFeature("Minimum")
    this.OPENGL_AS_GAME_THREAD = AllBinary.newOpenGLFeature("As game thread")
    this.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = AllBinary.newOpenGLFeature("As different threads")
    this.IMAGE_COLOR_DEPTH_4444 = AllBinary.newOpenGLFeature("4444")
    this.IMAGE_COLOR_DEPTH_8888 = AllBinary.newOpenGLFeature("8888")
    this.IMAGE_COLOR_DEPTH_565 = AllBinary.newOpenGLFeature("565")
    this.OPENGL_COLOR_DEPTH_4444 = AllBinary.newOpenGLFeature("4444")
    this.OPENGL_COLOR_DEPTH_8888 = AllBinary.newOpenGLFeature("8888")
    this.OPENGL_COLOR_DEPTH_565 = AllBinary.newOpenGLFeature("565")
    this.OPENGL_DRAW_TEXTURE = AllBinary.newOpenGLFeature("GL_OES_draw_texture")
    this.OPENGL_VERTEX_BUFFER_OBJECT = AllBinary.newOpenGLFeature("vertex_buffer_object")
    this.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = AllBinary.newOpenGLFeature("Simple Object3d Processor")
    this.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = AllBinary.newOpenGLFeature("Complex Object3d Processor")
    this.OPENGL_SIMPLE_TEXTURE_PROCESSOR = AllBinary.newOpenGLFeature("Simple Texture Processor")
    this.OPENGL_COMPLEX_TEXTURE_PROCESSOR = AllBinary.newOpenGLFeature("Complex Texture Processor")
    nothing
end


function getInstance(::Type{OpenGLFeatureFactory})
        return staticGet_instance(OpenGLFeatureFactory)
end


function initOpenGLFeatureFactory(this::OpenGLFeatureFactory)
        initFieldsOpenGLFeatureFactory(this)
        nothing
        nothing
end

function newOpenGLFeatureFactory()
    initializeJavaClass(OpenGLFeatureFactory)
    this = OpenGLFeatureFactory()
    initOpenGLFeatureFactory(this)
    this
end

