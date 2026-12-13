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
# package org.allbinary.game.layer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

# extends WaypointPathRunnableBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointPathRunnable <: JObject
    logUtil::Any
    WaypointPathRunnable() = new(nothing)
end


function initFieldsWaypointPathRunnable(this::WaypointPathRunnable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initWaypointPathRunnable(this::WaypointPathRunnable)
        jInitBase(:WaypointPathRunnableBase, this)
        initFieldsWaypointPathRunnable(this)
        nothing
        nothing
end

function newWaypointPathRunnable()
    initializeJavaClass(WaypointPathRunnable)
    this = WaypointPathRunnable()
    initWaypointPathRunnable(this)
    this
end


function run(this::WaypointPathRunnable)
        try
            AllBinary.start(AllBinary.getWaypointRunnableLogHelper(this.pathFindingLayer), this.pathFindingLayer)
            local waypointBehavior = AllBinary.getWaypointBehavior(this.pathFindingLayer)
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.pathFindingLayer)
            if geographicMapCellPosition === nothing
                throw(jNewException("Exception", "Should never be running here"))
            end
            AllBinary.setWaypointPathsList(waypointBehavior, AllBinary.getPathsListRunnable(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition))
            AllBinary.end_(AllBinary.getWaypointRunnableLogHelper(this.pathFindingLayer), this.pathFindingLayer)
            AllBinary.sleep(Thread, jAdd(Int64(15), (this.priorityP * (2 % Int32))))
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
        end
        nothing
end


function isDone(this::WaypointPathRunnable)
        return true
end

