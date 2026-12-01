#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

mutable struct GeologicalGeographicMapCellPositionFactoryInitVisitor <: JObject
    GeologicalGeographicMapCellPositionFactoryInitVisitor() = new()
end


function initFieldsGeologicalGeographicMapCellPositionFactoryInitVisitor(this::GeologicalGeographicMapCellPositionFactoryInitVisitor)
    nothing
end

function initGeologicalGeographicMapCellPositionFactoryInitVisitor(this::GeologicalGeographicMapCellPositionFactoryInitVisitor)
    initFieldsGeologicalGeographicMapCellPositionFactoryInitVisitor(this)
end

function newGeologicalGeographicMapCellPositionFactoryInitVisitor()
    this = GeologicalGeographicMapCellPositionFactoryInitVisitor()
    initGeologicalGeographicMapCellPositionFactoryInitVisitor(this)
    this
end


function visit(this::GeologicalGeographicMapCellPositionFactoryInitVisitor, tiledLayer, cellPosition)
        local geologicalGeographicMapCellPosition = ((cellPosition))
        AllBinary.init(AllBinary.getGeologicalResource(geologicalGeographicMapCellPosition))
        nothing
end

