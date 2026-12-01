#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.animation

mutable struct ShapeTypeFactory <: JObject
    KEY_LINE::Any
    KEY_CIRCLE::Any
    KEY_RECTANGLE::Any
    KEY_RECT::Any
    LINE::Any
    CIRCLE::Any
    RECTANGLE::Any
    ShapeTypeFactory() = new()
end

const ShapeTypeFactory_instanceValue = Ref{Any}(nothing)
const ShapeTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{ShapeTypeFactory})
    if !ShapeTypeFactory_instanceSet[]
        ShapeTypeFactory_instanceSet[] = true
        ShapeTypeFactory_instanceValue[] = newShapeTypeFactory()
    end
    ShapeTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{ShapeTypeFactory}, value)
    ShapeTypeFactory_instanceSet[] = true
    ShapeTypeFactory_instanceValue[] = value
end

function initFieldsShapeTypeFactory(this::ShapeTypeFactory)
    this.KEY_LINE = nothing
    this.KEY_CIRCLE = nothing
    this.KEY_RECTANGLE = nothing
    this.KEY_RECT = nothing
    this.LINE = nothing
    this.CIRCLE = nothing
    this.RECTANGLE = nothing
    this.KEY_LINE = "line"
    this.KEY_CIRCLE = "circle"
    this.KEY_RECTANGLE = "rectangle"
    this.KEY_RECT = "rect"
    
    
    
    nothing
end


function getInstance(::Type{ShapeTypeFactory})
        return staticGet_instance(ShapeTypeFactory)
end


function initShapeTypeFactory(this::ShapeTypeFactory)
        initFieldsShapeTypeFactory(this)
        this.LINE = newShapeType(this.KEY_LINE)
        this.CIRCLE = newShapeType(this.KEY_CIRCLE)
        this.RECTANGLE = newShapeType(this.KEY_RECTANGLE)
        nothing
end

function newShapeTypeFactory()
    this = ShapeTypeFactory()
    initShapeTypeFactory(this)
    this
end

