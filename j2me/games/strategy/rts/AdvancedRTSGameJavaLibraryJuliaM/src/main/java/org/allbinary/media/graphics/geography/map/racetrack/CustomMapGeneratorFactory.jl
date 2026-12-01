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

# extends CustomMapGeneratorBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CustomMapGeneratorFactory <: JObject
    CustomMapGeneratorFactory() = new()
end


function initFieldsCustomMapGeneratorFactory(this::CustomMapGeneratorFactory)
    nothing
end

function initCustomMapGeneratorFactory(this::CustomMapGeneratorFactory)
    initCustomMapGeneratorBaseFactory(this)
    initFieldsCustomMapGeneratorFactory(this)
end

function newCustomMapGeneratorFactory()
    this = CustomMapGeneratorFactory()
    initCustomMapGeneratorFactory(this)
    this
end


function create(this::CustomMapGeneratorFactory, raceTrackGeographicMap)
        return newCustomMapGenerator(raceTrackGeographicMap)
end

