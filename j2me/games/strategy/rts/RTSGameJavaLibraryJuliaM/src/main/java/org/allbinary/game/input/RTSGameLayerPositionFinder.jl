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
# package org.allbinary.game.input
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
# java-interfaces RTSGameLayerPositionFinder LayerPositionFinderInterface

mutable struct RTSGameLayerPositionFinder <: JObject
    RTSGameLayerPositionFinder() = new()
end

const RTSGameLayerPositionFinder_instanceValue = Ref{Any}(nothing)
const RTSGameLayerPositionFinder_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSGameLayerPositionFinder})
    if !RTSGameLayerPositionFinder_instanceSet[]
        RTSGameLayerPositionFinder_instanceSet[] = true
        RTSGameLayerPositionFinder_instanceValue[] = AllBinary.newRTSGameLayerPositionFinder()
    end
    RTSGameLayerPositionFinder_instanceValue[]
end
function staticSet_instance(::Type{RTSGameLayerPositionFinder}, value)
    RTSGameLayerPositionFinder_instanceSet[] = true
    RTSGameLayerPositionFinder_instanceValue[] = value
end

function initFieldsRTSGameLayerPositionFinder(this::RTSGameLayerPositionFinder)
    nothing
end


function getInstance(::Type{RTSGameLayerPositionFinder})
        return staticGet_instance(RTSGameLayerPositionFinder)
end


function initRTSGameLayerPositionFinder(this::RTSGameLayerPositionFinder)
        initFieldsRTSGameLayerPositionFinder(this)
        nothing
        nothing
end

function newRTSGameLayerPositionFinder()
    initializeJavaClass(RTSGameLayerPositionFinder)
    this = RTSGameLayerPositionFinder()
    initRTSGameLayerPositionFinder(this)
    this
end


function getLayerInterface(this::RTSGameLayerPositionFinder, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        return AllBinary.getLayerInterface(AllBinary.getInstance(DropCellPositionHistory), geographicMapCellPosition)
end

