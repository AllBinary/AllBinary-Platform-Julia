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
# package org.allbinary.game.view
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.view.ViewPositionFactoryInterface
# java-interfaces StaticTileLayerViewPositionFactory ViewPositionFactoryInterface

mutable struct StaticTileLayerViewPositionFactory <: JObject
    StaticTileLayerViewPositionFactory() = new()
end


function initFieldsStaticTileLayerViewPositionFactory(this::StaticTileLayerViewPositionFactory)
    nothing
end

function initStaticTileLayerViewPositionFactory(this::StaticTileLayerViewPositionFactory)
    initFieldsStaticTileLayerViewPositionFactory(this)
end

function newStaticTileLayerViewPositionFactory()
    this = StaticTileLayerViewPositionFactory()
    initStaticTileLayerViewPositionFactory(this)
    this
end


function getInstance(this::StaticTileLayerViewPositionFactory)
        return AllBinary.newStaticTileLayerIntoPositionViewPosition()
end

