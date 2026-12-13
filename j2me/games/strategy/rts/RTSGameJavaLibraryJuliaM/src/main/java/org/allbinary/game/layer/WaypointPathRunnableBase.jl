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
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.math.LayerDistanceUtil
# java-import org.allbinary.thread.PriorityRunnable
# java-import org.allbinary.thread.RunnableInterface
# java-interfaces WaypointPathRunnableBase RunnableInterface PriorityRunnable

mutable struct WaypointPathRunnableBase <: JObject
    layerDistanceUtil_pWaypointPathRunnableBase::Any
    pathFindingLayer::Any
    targetPathFindingLayer::Any
    priorityP::Int32
    runningP::Bool
    WaypointPathRunnableBase() = new(nothing, nothing, nothing, Int32(0), false)
end


function initFieldsWaypointPathRunnableBase(this::WaypointPathRunnableBase)
    this.layerDistanceUtil_pWaypointPathRunnableBase = AllBinary.getInstance(LayerDistanceUtil)
    this.pathFindingLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    this.targetPathFindingLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    this.priorityP = staticGet_MAX_VALUE(Integer)
    
    nothing
end

function initWaypointPathRunnableBase(this::WaypointPathRunnableBase)
    initFieldsWaypointPathRunnableBase(this)
end

function newWaypointPathRunnableBase()
    this = WaypointPathRunnableBase()
    initWaypointPathRunnableBase(this)
    this
end


function isRunning(this::WaypointPathRunnableBase)
        return this.runningP
end


function setRunning(this::WaypointPathRunnableBase, isRunning)
        this.runningP = isRunning
        nothing
end


function setThread(this::WaypointPathRunnableBase, thread::jOverloadType(:Thread))
        nothing
        nothing
end


function setTargetLayer(this::WaypointPathRunnableBase, waypointLayer::jOverloadType(:PathFindingLayerInterface))
        this.targetPathFindingLayer = waypointLayer
        AllBinary.setPriority(this)
        nothing
end


function setPriority(this::WaypointPathRunnableBase)
        local pathFindingLayer = (this.pathFindingLayer)
        local targetLayer = (this.targetPathFindingLayer)
        if targetLayer !== nothing
            local distance::Int32 = AllBinary.getDistance(this.layerDistanceUtil_pWaypointPathRunnableBase, targetLayer, pathFindingLayer)
            local distanceCategory::Int32 = jDivide(distance, (70 % Int32))
            this.priorityP = distanceCategory
        end
        nothing
end


function getTargetLayer(this::WaypointPathRunnableBase)
        return this.targetPathFindingLayer
end


function setUnitLayer(this::WaypointPathRunnableBase, unitLayer::jOverloadType(:PathFindingLayerInterface))
        this.pathFindingLayer = unitLayer
        nothing
end


function getPriority(this::WaypointPathRunnableBase)
        return this.priorityP
end


function isDone(this::WaypointPathRunnableBase)
        return true
end


function run(this::WaypointPathRunnableBase)
        nothing
        nothing
end


function reset(this::WaypointPathRunnableBase)
        nothing
        nothing
end

