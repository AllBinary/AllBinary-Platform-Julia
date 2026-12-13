#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form
# java-import org.allbinary.game.input.LayerPositionFinderInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
# java-interfaces NullRTSGameLayerPositionFinder LayerPositionFinderInterface

mutable struct NullRTSGameLayerPositionFinder <: JObject
    NullRTSGameLayerPositionFinder() = new()
end

const NullRTSGameLayerPositionFinder_instanceValue = Ref{Any}(nothing)
const NullRTSGameLayerPositionFinder_instanceSet = Ref(false)
function staticGet_instance(::Type{NullRTSGameLayerPositionFinder})
    if !NullRTSGameLayerPositionFinder_instanceSet[]
        NullRTSGameLayerPositionFinder_instanceSet[] = true
        NullRTSGameLayerPositionFinder_instanceValue[] = AllBinary.newNullRTSGameLayerPositionFinder()
    end
    NullRTSGameLayerPositionFinder_instanceValue[]
end
function staticSet_instance(::Type{NullRTSGameLayerPositionFinder}, value)
    NullRTSGameLayerPositionFinder_instanceSet[] = true
    NullRTSGameLayerPositionFinder_instanceValue[] = value
end

function initFieldsNullRTSGameLayerPositionFinder(this::NullRTSGameLayerPositionFinder)
    nothing
end


function getInstance(::Type{NullRTSGameLayerPositionFinder})
        return staticGet_instance(NullRTSGameLayerPositionFinder)
end


function initNullRTSGameLayerPositionFinder(this::NullRTSGameLayerPositionFinder)
        initFieldsNullRTSGameLayerPositionFinder(this)
        nothing
        nothing
end

function newNullRTSGameLayerPositionFinder()
    initializeJavaClass(NullRTSGameLayerPositionFinder)
    this = NullRTSGameLayerPositionFinder()
    initNullRTSGameLayerPositionFinder(this)
    this
end


function getLayerInterface(this::NullRTSGameLayerPositionFinder, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local layerInterface = AllBinary.getLayerInterface(AllBinary.getInstance(DropCellPositionHistory), geographicMapCellPosition)
        return layerInterface
end

