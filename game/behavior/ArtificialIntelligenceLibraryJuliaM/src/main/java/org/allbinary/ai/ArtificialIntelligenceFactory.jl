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
# package org.allbinary.ai
# java-interfaces ArtificialIntelligenceFactory ArtificialIntelligenceFactoryInterface

mutable struct ArtificialIntelligenceFactory <: JObject
    ArtificialIntelligenceFactory() = new()
end


function initFieldsArtificialIntelligenceFactory(this::ArtificialIntelligenceFactory)
    nothing
end

function initArtificialIntelligenceFactory(this::ArtificialIntelligenceFactory)
    initFieldsArtificialIntelligenceFactory(this)
end

function newArtificialIntelligenceFactory()
    this = ArtificialIntelligenceFactory()
    initArtificialIntelligenceFactory(this)
    this
end


function getInstance(this::ArtificialIntelligenceFactory, anyType)
        throw(jNewException("RuntimeException", ""))
end

