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
# package org.allbinary.game.layer.waypoint
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker

# extends WaypointRunnableLogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointRunnableSelectedLogHelper <: JObject
    logUtil::Any
    commonStrings_pWaypointRunnableSelectedLogHelper::Any
    WaypointRunnableSelectedLogHelper() = new(nothing, nothing)
end

const WaypointRunnableSelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const WaypointRunnableSelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{WaypointRunnableSelectedLogHelper})
    if !WaypointRunnableSelectedLogHelper_instanceCSet[]
        WaypointRunnableSelectedLogHelper_instanceCSet[] = true
        WaypointRunnableSelectedLogHelper_instanceCValue[] = AllBinary.newWaypointRunnableSelectedLogHelper()
    end
    WaypointRunnableSelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{WaypointRunnableSelectedLogHelper}, value)
    WaypointRunnableSelectedLogHelper_instanceCSet[] = true
    WaypointRunnableSelectedLogHelper_instanceCValue[] = value
end

function initFieldsWaypointRunnableSelectedLogHelper(this::WaypointRunnableSelectedLogHelper)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings_pWaypointRunnableSelectedLogHelper = AllBinary.getInstance(CommonStrings)
    nothing
end

function initWaypointRunnableSelectedLogHelper(this::WaypointRunnableSelectedLogHelper)
    jInitBase(:WaypointRunnableLogHelper, this)
    initFieldsWaypointRunnableSelectedLogHelper(this)
end

function newWaypointRunnableSelectedLogHelper()
    this = WaypointRunnableSelectedLogHelper()
    initWaypointRunnableSelectedLogHelper(this)
    this
end


function getInstance(::Type{WaypointRunnableSelectedLogHelper})
        return staticGet_instanceC(WaypointRunnableSelectedLogHelper)
end


function start(this::WaypointRunnableSelectedLogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), this.commonStrings_pWaypointRunnableSelectedLogHelper.START_RUNNABLE)), this, this.commonStrings_pWaypointRunnableSelectedLogHelper.RUN)
        nothing
end


function end_(this::WaypointRunnableSelectedLogHelper, pathFindingLayerInterface::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), this.commonStrings_pWaypointRunnableSelectedLogHelper.END_RUNNABLE)), this, this.commonStrings_pWaypointRunnableSelectedLogHelper.RUN)
        nothing
end

