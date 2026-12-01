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

mutable struct RTSLayerLogHelper <: JObject
    RTSLayerLogHelper() = new()
end

const RTSLayerLogHelper_instanceValue = Ref{Any}(nothing)
const RTSLayerLogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayerLogHelper})
    if !RTSLayerLogHelper_instanceSet[]
        RTSLayerLogHelper_instanceSet[] = true
        RTSLayerLogHelper_instanceValue[] = newRTSLayerLogHelper()
    end
    RTSLayerLogHelper_instanceValue[]
end
function staticSet_instance(::Type{RTSLayerLogHelper}, value)
    RTSLayerLogHelper_instanceSet[] = true
    RTSLayerLogHelper_instanceValue[] = value
end

function initFieldsRTSLayerLogHelper(this::RTSLayerLogHelper)
    nothing
end

function initRTSLayerLogHelper(this::RTSLayerLogHelper)
    initFieldsRTSLayerLogHelper(this)
end

function newRTSLayerLogHelper()
    this = RTSLayerLogHelper()
    initRTSLayerLogHelper(this)
    this
end


function getInstance(::Type{RTSLayerLogHelper})
        return staticGet_instance(RTSLayerLogHelper)
end


function setClosestGeographicMapCellHistory(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer, pathsList)
        nothing
        nothing
end


function trackTo(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        nothing
        nothing
end


function turnTo(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle)
        nothing
        nothing
end


function doneMoving(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function closeEnough(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function movingLeft(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function movingRight(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function movingUp(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function movingDown(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function currentMoveEnded(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function evade(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function rotateLeft(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function rotateRight(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function handle(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer, movementAngle)
        nothing
        nothing
end


function noRotation(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function notOnPath(this::RTSLayerLogHelper, associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList)
        nothing
        nothing
end

