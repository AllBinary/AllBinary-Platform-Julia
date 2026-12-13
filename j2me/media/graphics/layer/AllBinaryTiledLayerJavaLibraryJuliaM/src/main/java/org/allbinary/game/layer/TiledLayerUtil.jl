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
# package org.allbinary.game.layer

mutable struct TiledLayerUtil <: JObject
    TiledLayerUtil() = new()
end

const TiledLayerUtil_instanceValue = Ref{Any}(nothing)
const TiledLayerUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{TiledLayerUtil})
    if !TiledLayerUtil_instanceSet[]
        TiledLayerUtil_instanceSet[] = true
        TiledLayerUtil_instanceValue[] = AllBinary.newTiledLayerUtil()
    end
    TiledLayerUtil_instanceValue[]
end
function staticSet_instance(::Type{TiledLayerUtil}, value)
    TiledLayerUtil_instanceSet[] = true
    TiledLayerUtil_instanceValue[] = value
end

function initFieldsTiledLayerUtil(this::TiledLayerUtil)
    nothing
end

function initTiledLayerUtil(this::TiledLayerUtil)
    initFieldsTiledLayerUtil(this)
end

function newTiledLayerUtil()
    this = TiledLayerUtil()
    initTiledLayerUtil(this)
    this
end


function getInstance(::Type{TiledLayerUtil})
        return staticGet_instance(TiledLayerUtil)
end


function keepOnBorderdMapX(this::TiledLayerUtil, terrainTiledLayer::jOverloadType(:AllBinaryTiledLayer), x, width, mapBorderBufferWidth)
        local newX::Int32 = x
        local maxRight::Int32 = AllBinary.getWidth(terrainTiledLayer) - width - mapBorderBufferWidth
        if x + width > maxRight
            newX = maxRight
        end
        if x < mapBorderBufferWidth
            newX = mapBorderBufferWidth
        end
        return newX
end


function keepOnBorderdMapY(this::TiledLayerUtil, terrainTiledLayer::jOverloadType(:AllBinaryTiledLayer), y, height, mapBorderBufferHeight)
        local newY::Int32 = y
        local maxBottom::Int32 = AllBinary.getHeight(terrainTiledLayer) - height - mapBorderBufferHeight
        if y + height > maxBottom
            newY = maxBottom
        end
        if y < mapBorderBufferHeight
            newY = mapBorderBufferHeight
        end
        return newY
end


function keepOnMapX(this::TiledLayerUtil, terrainTiledLayer::jOverloadType(:AllBinaryTiledLayer), x, width)
        local newX::Int32 = x
        local maxRight::Int32 = AllBinary.getWidth(terrainTiledLayer) - width
        if x >= maxRight
            newX = maxRight
        end
        if x < (0 % Int32)
            newX = (0 % Int32)
        end
        return newX
end


function keepOnMapY(this::TiledLayerUtil, terrainTiledLayer::jOverloadType(:AllBinaryTiledLayer), y, height)
        local newY::Int32 = y
        local maxBottom::Int32 = AllBinary.getHeight(terrainTiledLayer) - height
        if y >= maxBottom
            newY = maxBottom
        end
        if y < (0 % Int32)
            newY = (0 % Int32)
        end
        return newY
end

