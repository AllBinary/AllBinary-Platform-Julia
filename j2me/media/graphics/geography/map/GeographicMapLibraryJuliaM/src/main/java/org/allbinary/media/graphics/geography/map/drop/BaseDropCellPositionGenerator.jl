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
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-interfaces BaseDropCellPositionGenerator DropCellPositionGeneratorInterface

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
        return getName(getClass(this))
end


function update(this::BaseDropCellPositionGenerator, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        nothing
        nothing
end


function isDropAllowedAt(this::BaseDropCellPositionGenerator, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        return true
end


function processTick(this::BaseDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end

