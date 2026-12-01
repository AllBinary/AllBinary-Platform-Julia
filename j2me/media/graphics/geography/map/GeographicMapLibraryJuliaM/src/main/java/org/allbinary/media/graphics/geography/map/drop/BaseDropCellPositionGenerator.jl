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
# package org.allbinary.media.graphics.geography.map.drop

mutable struct BaseDropCellPositionGenerator <: JObject
    BaseDropCellPositionGenerator() = new()
end


function initFieldsBaseDropCellPositionGenerator(this::BaseDropCellPositionGenerator)
    nothing
end

function initBaseDropCellPositionGenerator(this::BaseDropCellPositionGenerator)
    initFieldsBaseDropCellPositionGenerator(this)
end

function newBaseDropCellPositionGenerator()
    this = BaseDropCellPositionGenerator()
    initBaseDropCellPositionGenerator(this)
    this
end


function getName(this::BaseDropCellPositionGenerator)
        return jClassName(this)
end


function update(this::BaseDropCellPositionGenerator, allBinaryGameLayerManager, geographicMapInterface)
        nothing
        nothing
end


function isDropAllowedAt(this::BaseDropCellPositionGenerator, geographicMapCellPosition)
        return true
end


function processTick(this::BaseDropCellPositionGenerator, allBinaryLayerManager)
        nothing
        nothing
end

