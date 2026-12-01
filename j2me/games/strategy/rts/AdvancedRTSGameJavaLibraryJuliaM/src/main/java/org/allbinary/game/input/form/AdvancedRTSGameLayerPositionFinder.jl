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
# package org.allbinary.game.input.form

mutable struct AdvancedRTSGameLayerPositionFinder <: JObject
    AdvancedRTSGameLayerPositionFinder() = new()
end

const AdvancedRTSGameLayerPositionFinder_instanceValue = Ref{Any}(nothing)
const AdvancedRTSGameLayerPositionFinder_instanceSet = Ref(false)
function staticGet_instance(::Type{AdvancedRTSGameLayerPositionFinder})
    if !AdvancedRTSGameLayerPositionFinder_instanceSet[]
        AdvancedRTSGameLayerPositionFinder_instanceSet[] = true
        AdvancedRTSGameLayerPositionFinder_instanceValue[] = newAdvancedRTSGameLayerPositionFinder()
    end
    AdvancedRTSGameLayerPositionFinder_instanceValue[]
end
function staticSet_instance(::Type{AdvancedRTSGameLayerPositionFinder}, value)
    AdvancedRTSGameLayerPositionFinder_instanceSet[] = true
    AdvancedRTSGameLayerPositionFinder_instanceValue[] = value
end

function initFieldsAdvancedRTSGameLayerPositionFinder(this::AdvancedRTSGameLayerPositionFinder)
    nothing
end


function getInstance(::Type{AdvancedRTSGameLayerPositionFinder})
        return staticGet_instance(AdvancedRTSGameLayerPositionFinder)
end


function initAdvancedRTSGameLayerPositionFinder(this::AdvancedRTSGameLayerPositionFinder)
        initFieldsAdvancedRTSGameLayerPositionFinder(this)
        nothing
        nothing
end

function newAdvancedRTSGameLayerPositionFinder()
    this = AdvancedRTSGameLayerPositionFinder()
    initAdvancedRTSGameLayerPositionFinder(this)
    this
end


function getLayerInterface(this::AdvancedRTSGameLayerPositionFinder, geographicMapCellPosition)
        local layerInterface = AllBinary.getLayerInterface(AllBinary.getInstance(DropCellPositionHistory), geographicMapCellPosition)
        if layerInterface === staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
            layerInterface = AllBinary.getLayerInterface(AllBinary.getInstance(WaypointCellPositionHistory), geographicMapCellPosition)
        end
        return layerInterface
end

