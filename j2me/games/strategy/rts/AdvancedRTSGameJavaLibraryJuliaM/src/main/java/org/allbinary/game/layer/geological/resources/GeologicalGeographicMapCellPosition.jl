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

# extends GeographicMapCellPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeologicalGeographicMapCellPosition <: JObject
    geologicalResource::Any
    GeologicalGeographicMapCellPosition() = new()
end


function initFieldsGeologicalGeographicMapCellPosition(this::GeologicalGeographicMapCellPosition)
    this.geologicalResource = nothing
    
    nothing
end


function initGeologicalGeographicMapCellPosition(this::GeologicalGeographicMapCellPosition, column, row, columns, rows, width, height, geologicalResource)
        initGeographicMapCellPosition(this, column, row, columns, rows, width, height)
        initFieldsGeologicalGeographicMapCellPosition(this)
        this.geologicalResource = geologicalResource
        nothing
end

function newGeologicalGeographicMapCellPosition(column, row, columns, rows, width, height, geologicalResource)
    this = GeologicalGeographicMapCellPosition()
    initGeologicalGeographicMapCellPosition(this, column, row, columns, rows, width, height, geologicalResource)
    this
end


function getGeologicalResource(this::GeologicalGeographicMapCellPosition)
        return this.geologicalResource
end

