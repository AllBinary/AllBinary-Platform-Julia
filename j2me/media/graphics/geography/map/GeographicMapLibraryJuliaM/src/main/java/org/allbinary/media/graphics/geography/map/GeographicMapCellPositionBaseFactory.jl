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
# package org.allbinary.media.graphics.geography.map

mutable struct GeographicMapCellPositionBaseFactory <: JObject
    GeographicMapCellPositionBaseFactory() = new()
end


function initFieldsGeographicMapCellPositionBaseFactory(this::GeographicMapCellPositionBaseFactory)
    nothing
end

function initGeographicMapCellPositionBaseFactory(this::GeographicMapCellPositionBaseFactory)
    initFieldsGeographicMapCellPositionBaseFactory(this)
end

function newGeographicMapCellPositionBaseFactory()
    this = GeographicMapCellPositionBaseFactory()
    initGeographicMapCellPositionBaseFactory(this)
    this
end


function getInstance(this::GeographicMapCellPositionBaseFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap))
        return AllBinary.newBasicGeographicMapCellPositionFactory(geographicMapInterface)
end

