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
# package org.allbinary.game.configuration.feature
# java-import org.allbinary.logic.string.StringUtil

mutable struct GraphicsFeatureFactory <: JObject
    NONE::Any
    TRANSPARENT_IMAGE_CREATION::Any
    IMAGE_GRAPHICS::Any
    IMAGE_ROTATION_ON_THE_FLY::Any
    IMAGE_TO_ARRAY_GRAPHICS::Any
    SPRITE_QUARTER_ROTATION_GRAPHICS::Any
    SPRITE_FULL_GRAPHICS::Any
    VECTOR_GRAPHICS::Any
    VECTOR_TO_IMAGE_GRAPHICS::Any
    GraphicsFeatureFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GraphicsFeatureFactory_instanceValue = Ref{Any}(nothing)
const GraphicsFeatureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GraphicsFeatureFactory})
    if !GraphicsFeatureFactory_instanceSet[]
        GraphicsFeatureFactory_instanceSet[] = true
        GraphicsFeatureFactory_instanceValue[] = AllBinary.newGraphicsFeatureFactory()
    end
    GraphicsFeatureFactory_instanceValue[]
end
function staticSet_instance(::Type{GraphicsFeatureFactory}, value)
    GraphicsFeatureFactory_instanceSet[] = true
    GraphicsFeatureFactory_instanceValue[] = value
end

function initFieldsGraphicsFeatureFactory(this::GraphicsFeatureFactory)
    this.NONE = AllBinary.newGraphicsFeature(AllBinary.getInstance(StringUtil).NULL_STRING)
    this.TRANSPARENT_IMAGE_CREATION = AllBinary.newGraphicsFeature("Transparent Image Creation")
    this.IMAGE_GRAPHICS = AllBinary.newGraphicsFeature("Image Graphics")
    this.IMAGE_ROTATION_ON_THE_FLY = AllBinary.newGraphicsFeature("Image Rotated On The Fly")
    this.IMAGE_TO_ARRAY_GRAPHICS = AllBinary.newGraphicsFeature("Image To Array Graphics")
    this.SPRITE_QUARTER_ROTATION_GRAPHICS = AllBinary.newGraphicsFeature("Sprite Quarter Rotation Graphics")
    this.SPRITE_FULL_GRAPHICS = AllBinary.newGraphicsFeature("Sprite Full Rotation Graphics")
    this.VECTOR_GRAPHICS = AllBinary.newGraphicsFeature("BasicArrayList Graphics")
    this.VECTOR_TO_IMAGE_GRAPHICS = AllBinary.newGraphicsFeature("BasicArrayList To Image Graphics")
    nothing
end


function getInstance(::Type{GraphicsFeatureFactory})
        return staticGet_instance(GraphicsFeatureFactory)
end


function initGraphicsFeatureFactory(this::GraphicsFeatureFactory)
        initFieldsGraphicsFeatureFactory(this)
        nothing
        nothing
end

function newGraphicsFeatureFactory()
    initializeJavaClass(GraphicsFeatureFactory)
    this = GraphicsFeatureFactory()
    initGraphicsFeatureFactory(this)
    this
end

