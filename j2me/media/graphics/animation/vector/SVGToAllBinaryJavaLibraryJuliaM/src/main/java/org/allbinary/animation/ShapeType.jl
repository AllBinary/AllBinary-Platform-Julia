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

mutable struct ShapeType <: JObject
    name::Any
    ShapeType() = new()
end


function initFieldsShapeType(this::ShapeType)
    this.name = nothing
    
    nothing
end


function initShapeType(this::ShapeType, name)
        initFieldsShapeType(this)
        this.name = name
        nothing
end

function newShapeType(name)
    this = ShapeType()
    initShapeType(this, name)
    this
end


function getName(this::ShapeType)
        return this.name
end

