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

# extends ViewPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct StaticTileLayerIntoPositionViewPosition <: JObject
    StaticTileLayerIntoPositionViewPosition() = new()
end

const StaticTileLayerIntoPositionViewPosition_tiledLayerValue = Ref{Any}(nothing)
const StaticTileLayerIntoPositionViewPosition_tiledLayerSet = Ref(false)
function staticGet_tiledLayer(::Type{StaticTileLayerIntoPositionViewPosition})
    if !StaticTileLayerIntoPositionViewPosition_tiledLayerSet[]
        StaticTileLayerIntoPositionViewPosition_tiledLayerSet[] = true
        StaticTileLayerIntoPositionViewPosition_tiledLayerValue[] = AllBinary.getInstance(NullLayer)
    end
    StaticTileLayerIntoPositionViewPosition_tiledLayerValue[]
end
function staticSet_tiledLayer(::Type{StaticTileLayerIntoPositionViewPosition}, value)
    StaticTileLayerIntoPositionViewPosition_tiledLayerSet[] = true
    StaticTileLayerIntoPositionViewPosition_tiledLayerValue[] = value
end
const StaticTileLayerIntoPositionViewPosition_layerValue = Ref{Any}(nothing)
const StaticTileLayerIntoPositionViewPosition_layerSet = Ref(false)
function staticGet_layer(::Type{StaticTileLayerIntoPositionViewPosition})
    if !StaticTileLayerIntoPositionViewPosition_layerSet[]
        StaticTileLayerIntoPositionViewPosition_layerSet[] = true
        StaticTileLayerIntoPositionViewPosition_layerValue[] = staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
    end
    StaticTileLayerIntoPositionViewPosition_layerValue[]
end
function staticSet_layer(::Type{StaticTileLayerIntoPositionViewPosition}, value)
    StaticTileLayerIntoPositionViewPosition_layerSet[] = true
    StaticTileLayerIntoPositionViewPosition_layerValue[] = value
end

function initFieldsStaticTileLayerIntoPositionViewPosition(this::StaticTileLayerIntoPositionViewPosition)
    nothing
end


function initStaticTileLayerIntoPositionViewPosition(this::StaticTileLayerIntoPositionViewPosition)
        initViewPosition(this, Int32(0), Int32(0), Int32(0))
        nothing
end

function newStaticTileLayerIntoPositionViewPosition()
    this = StaticTileLayerIntoPositionViewPosition()
    initStaticTileLayerIntoPositionViewPosition(this)
    this
end


function getX(this::StaticTileLayerIntoPositionViewPosition)
        return AllBinary.getX(this) - AllBinary.getXP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function getY(this::StaticTileLayerIntoPositionViewPosition)
        return AllBinary.getY(this) - AllBinary.getYP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function getZ(this::StaticTileLayerIntoPositionViewPosition)
        return AllBinary.getZ(this) - AllBinary.getZP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function setTiledLayer(::Type{StaticTileLayerIntoPositionViewPosition}, tiledLayer)
        staticSet_tiledLayer(StaticTileLayerIntoPositionViewPosition, tiledLayer)
        nothing
end

