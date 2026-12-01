#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

mutable struct GeologicalGeographicMapCellPositionFactory <: JObject
    resourcePerMapCellType::Any
    GeologicalGeographicMapCellPositionFactory() = new()
end


function initFieldsGeologicalGeographicMapCellPositionFactory(this::GeologicalGeographicMapCellPositionFactory)
    this.resourcePerMapCellType = nothing
    
    nothing
end


function initGeologicalGeographicMapCellPositionFactory(this::GeologicalGeographicMapCellPositionFactory, resourcePerMapCellType)
        initFieldsGeologicalGeographicMapCellPositionFactory(this)
        this.resourcePerMapCellType = resourcePerMapCellType
        nothing
end

function newGeologicalGeographicMapCellPositionFactory(resourcePerMapCellType)
    this = GeologicalGeographicMapCellPositionFactory()
    initGeologicalGeographicMapCellPositionFactory(this, resourcePerMapCellType)
    this
end


function getInstance(this::GeologicalGeographicMapCellPositionFactory, geographicMapInterface, i_column, i_row, columns, rows, width, height)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local resources::Int32 = this.resourcePerMapCellType[AllBinary.getCell(tiledLayer, i_column, i_row) + 1] + AllBinary.getAbsoluteNextInt(AllBinary.getInstance(MyRandomFactory), Int32(1000))
        return newGeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, newGeologicalResource(resources))
end

