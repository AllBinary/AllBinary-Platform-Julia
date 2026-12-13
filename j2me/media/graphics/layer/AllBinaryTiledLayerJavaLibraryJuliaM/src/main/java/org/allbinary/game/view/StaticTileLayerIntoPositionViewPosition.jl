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
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.Layer
# java-import org.allbinary.layer.NullLayer
# java-import org.allbinary.view.ViewPosition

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
        jInitBase(:ViewPosition, this, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end

function newStaticTileLayerIntoPositionViewPosition()
    initializeJavaClass(StaticTileLayerIntoPositionViewPosition)
    this = StaticTileLayerIntoPositionViewPosition()
    initStaticTileLayerIntoPositionViewPosition(this)
    this
end


function getX(this::StaticTileLayerIntoPositionViewPosition)
        return jSuperInvoke(AllBinary.getX, ViewPosition, this) - AllBinary.getXP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function getY(this::StaticTileLayerIntoPositionViewPosition)
        return jSuperInvoke(AllBinary.getY, ViewPosition, this) - AllBinary.getYP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function getZ(this::StaticTileLayerIntoPositionViewPosition)
        return jSuperInvoke(AllBinary.getZ, ViewPosition, this) - AllBinary.getZP(staticGet_tiledLayer(StaticTileLayerIntoPositionViewPosition))
end


function setTiledLayer(::Type{StaticTileLayerIntoPositionViewPosition}, tiledLayer::jOverloadType(:AllBinaryTiledLayer))
        staticSet_tiledLayer(StaticTileLayerIntoPositionViewPosition, tiledLayer)
        nothing
end

