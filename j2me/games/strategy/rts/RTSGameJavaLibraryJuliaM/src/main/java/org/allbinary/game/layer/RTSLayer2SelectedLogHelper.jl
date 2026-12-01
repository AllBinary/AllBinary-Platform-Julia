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

# extends RTSLayer2LogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayer2SelectedLogHelper <: JObject
    logUtil::Any
    TRACK_TO_FIRE_OR_MOVE::Any
    BUILDING_CHASE::Any
    RTSLayer2SelectedLogHelper() = new()
end

const RTSLayer2SelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const RTSLayer2SelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{RTSLayer2SelectedLogHelper})
    if !RTSLayer2SelectedLogHelper_instanceCSet[]
        RTSLayer2SelectedLogHelper_instanceCSet[] = true
        RTSLayer2SelectedLogHelper_instanceCValue[] = newRTSLayer2SelectedLogHelper()
    end
    RTSLayer2SelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{RTSLayer2SelectedLogHelper}, value)
    RTSLayer2SelectedLogHelper_instanceCSet[] = true
    RTSLayer2SelectedLogHelper_instanceCValue[] = value
end

function initFieldsRTSLayer2SelectedLogHelper(this::RTSLayer2SelectedLogHelper)
    this.logUtil = nothing
    this.TRACK_TO_FIRE_OR_MOVE = nothing
    this.BUILDING_CHASE = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove"
    this.BUILDING_CHASE = "buildingChase"
    nothing
end

function initRTSLayer2SelectedLogHelper(this::RTSLayer2SelectedLogHelper)
    initRTSLayer2LogHelper(this)
    initFieldsRTSLayer2SelectedLogHelper(this)
end

function newRTSLayer2SelectedLogHelper()
    this = RTSLayer2SelectedLogHelper()
    initRTSLayer2SelectedLogHelper(this)
    this
end


function getInstance(::Type{RTSLayer2SelectedLogHelper})
        return staticGet_instanceC(RTSLayer2SelectedLogHelper)
end


function steeringUp(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Up")), this, this.TRACK_TO_FIRE_OR_MOVE)
        nothing
end


function steeringFireOrStop(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Fire/All Stop")), this, this.TRACK_TO_FIRE_OR_MOVE)
        nothing
end


function buildingAbove(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " Building Above")), this, this.BUILDING_CHASE)
        nothing
end


function buildingChaseLeft(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface, angle)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Going Left: "), angle)), this, this.BUILDING_CHASE)
        nothing
end


function buildingChaseRight(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface, angle)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Going Right: "), angle)), this, this.BUILDING_CHASE)
        nothing
end


function buildingDown(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " Building Below")), this, this.BUILDING_CHASE)
        nothing
end


function buildingChaseDown(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface, angle)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Going Down: "), angle)), this, this.BUILDING_CHASE)
        nothing
end


function buildingChaseUp(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface, angle)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " steering - Going Up: "), angle)), this, this.BUILDING_CHASE)
        nothing
end


function buildingLeft(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " Building Left")), this, this.BUILDING_CHASE)
        nothing
end


function buildingRight(this::RTSLayer2SelectedLogHelper, pathFindingLayerInterface)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(pathFindingLayerInterface)), " Building Right")), this, this.BUILDING_CHASE)
        nothing
end

