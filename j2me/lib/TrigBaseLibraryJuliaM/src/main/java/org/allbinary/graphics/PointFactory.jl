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
# package org.allbinary.graphics
# java-import jsinterop.annotations.JsType
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsConstructor
# java-import jsinterop.annotations.JsProperty

mutable struct PointFactory <: JObject
    ZERO_ZERO::Any
    PointFactory() = new(nothing)
end

const PointFactory_instanceValue = Ref{Any}(nothing)
const PointFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{PointFactory})
    if !PointFactory_instanceSet[]
        PointFactory_instanceSet[] = true
        PointFactory_instanceValue[] = AllBinary.newPointFactory()
    end
    PointFactory_instanceValue[]
end
function staticSet_instance(::Type{PointFactory}, value)
    PointFactory_instanceSet[] = true
    PointFactory_instanceValue[] = value
end

function initFieldsPointFactory(this::PointFactory)
    this.ZERO_ZERO = AllBinary.createXYZ(this, (0 % Int32), (0 % Int32), (0 % Int32))
    nothing
end


function getInstance(::Type{PointFactory})
        return staticGet_instance(PointFactory)
end


function init(this::PointFactory)
        nothing
        nothing
end


function initPointFactory(this::PointFactory)
        initFieldsPointFactory(this)
        nothing
        nothing
end

function newPointFactory()
    initializeJavaClass(PointFactory)
    this = PointFactory()
    initPointFactory(this)
    this
end


function createXY(this::PointFactory, x, y)
        return AllBinary.newGPoint(x, y, (0 % Int32))
end


function createXYZ(this::PointFactory, x, y, z)
        return AllBinary.newGPoint(x, y, z)
end

