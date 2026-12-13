#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

mutable struct CustomMapGeneratorBaseFactory <: JObject
    CustomMapGeneratorBaseFactory() = new()
end

const CustomMapGeneratorBaseFactory_instanceValue = Ref{Any}(nothing)
const CustomMapGeneratorBaseFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{CustomMapGeneratorBaseFactory})
    if !CustomMapGeneratorBaseFactory_instanceSet[]
        CustomMapGeneratorBaseFactory_instanceSet[] = true
        CustomMapGeneratorBaseFactory_instanceValue[] = AllBinary.newCustomMapGeneratorBaseFactory()
    end
    CustomMapGeneratorBaseFactory_instanceValue[]
end
function staticSet_instance(::Type{CustomMapGeneratorBaseFactory}, value)
    CustomMapGeneratorBaseFactory_instanceSet[] = true
    CustomMapGeneratorBaseFactory_instanceValue[] = value
end

function initFieldsCustomMapGeneratorBaseFactory(this::CustomMapGeneratorBaseFactory)
    nothing
end


function getInstance(::Type{CustomMapGeneratorBaseFactory})
        return staticGet_instance(CustomMapGeneratorBaseFactory)
end


function initCustomMapGeneratorBaseFactory(this::CustomMapGeneratorBaseFactory)
        initFieldsCustomMapGeneratorBaseFactory(this)
        nothing
        nothing
end

function newCustomMapGeneratorBaseFactory()
    initializeJavaClass(CustomMapGeneratorBaseFactory)
    this = CustomMapGeneratorBaseFactory()
    initCustomMapGeneratorBaseFactory(this)
    this
end


function create(this::CustomMapGeneratorBaseFactory, raceTrackGeographicMap::jOverloadType(:RaceTrackGeographicMap))
        return AllBinary.newCustomMapGeneratorBase()
end

