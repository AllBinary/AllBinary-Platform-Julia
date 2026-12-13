#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct RTSLayer2LogHelper <: JObject
    RTSLayer2LogHelper() = new()
end

const RTSLayer2LogHelper_instanceValue = Ref{Any}(nothing)
const RTSLayer2LogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayer2LogHelper})
    if !RTSLayer2LogHelper_instanceSet[]
        RTSLayer2LogHelper_instanceSet[] = true
        RTSLayer2LogHelper_instanceValue[] = AllBinary.newRTSLayer2LogHelper()
    end
    RTSLayer2LogHelper_instanceValue[]
end
function staticSet_instance(::Type{RTSLayer2LogHelper}, value)
    RTSLayer2LogHelper_instanceSet[] = true
    RTSLayer2LogHelper_instanceValue[] = value
end

function initFieldsRTSLayer2LogHelper(this::RTSLayer2LogHelper)
    nothing
end

function initRTSLayer2LogHelper(this::RTSLayer2LogHelper)
    initFieldsRTSLayer2LogHelper(this)
end

function newRTSLayer2LogHelper()
    this = RTSLayer2LogHelper()
    initRTSLayer2LogHelper(this)
    this
end


function getInstance(::Type{RTSLayer2LogHelper})
        return staticGet_instance(RTSLayer2LogHelper)
end


function steeringUp(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function steeringFireOrStop(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function buildingAbove(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function buildingChaseLeft(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface), angle)
        nothing
        nothing
end


function buildingChaseRight(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface), angle)
        nothing
        nothing
end


function buildingDown(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function buildingChaseDown(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface), angle)
        nothing
        nothing
end


function buildingChaseUp(this::RTSLayer2LogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface), angle)
        nothing
        nothing
end


function buildingLeft(this::RTSLayer2LogHelper)
        nothing
        nothing
end


function buildingRight(this::RTSLayer2LogHelper)
        nothing
        nothing
end

