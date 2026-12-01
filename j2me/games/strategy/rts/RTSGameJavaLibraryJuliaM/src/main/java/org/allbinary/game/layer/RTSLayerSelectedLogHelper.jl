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

# extends RTSLayerLogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerSelectedLogHelper <: JObject
    logUtil::Any
    commonSeps::Any
    positionStrings::Any
    TRACKTO_TURNTO::Any
    RTSLayerSelectedLogHelper() = new()
end

const RTSLayerSelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const RTSLayerSelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{RTSLayerSelectedLogHelper})
    if !RTSLayerSelectedLogHelper_instanceCSet[]
        RTSLayerSelectedLogHelper_instanceCSet[] = true
        RTSLayerSelectedLogHelper_instanceCValue[] = newRTSLayerSelectedLogHelper()
    end
    RTSLayerSelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{RTSLayerSelectedLogHelper}, value)
    RTSLayerSelectedLogHelper_instanceCSet[] = true
    RTSLayerSelectedLogHelper_instanceCValue[] = value
end

function initFieldsRTSLayerSelectedLogHelper(this::RTSLayerSelectedLogHelper)
    this.logUtil = nothing
    this.commonSeps = nothing
    this.positionStrings = nothing
    this.TRACKTO_TURNTO = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.positionStrings = AllBinary.getInstance(PositionStrings)
    this.TRACKTO_TURNTO = "trackTo:turnTo"
    nothing
end

function initRTSLayerSelectedLogHelper(this::RTSLayerSelectedLogHelper)
    initRTSLayerLogHelper(this)
    initFieldsRTSLayerSelectedLogHelper(this)
end

function newRTSLayerSelectedLogHelper()
    this = RTSLayerSelectedLogHelper()
    initRTSLayerSelectedLogHelper(this)
    this
end


function getInstance(::Type{RTSLayerSelectedLogHelper})
        return staticGet_instanceC(RTSLayerSelectedLogHelper)
end


function setClosestGeographicMapCellHistory(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer, pathsList)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).START)
        AllBinary.appendint(stringBuffer, AllBinary.size(pathsList))
        AllBinary.append(stringBuffer, " -> ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), pathsList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setClosestGeographicMapCellHistory")
        nothing
end


function trackTo(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), nextUnvisitedPathGeographicMapCellPosition))
        AllBinary.append(stringBuffer, this.positionStrings.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: trackTo")
        nothing
end


function turnTo(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " steering - ")
        AllBinary.append(stringBuffer, this.positionStrings.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.append(stringBuffer, " angle: ")
        AllBinary.appendint(stringBuffer, angle)
        AllBinary.append(stringBuffer, " movementAngle: ")
        AllBinary.append(stringBuffer, movementAngle.name)
        AllBinary.append(stringBuffer, this.commonSeps.FORWARD_SLASH)
        AllBinary.appendshort(stringBuffer, ((AllBinary.getValue(movementAngle)) % Int16))
        if angleInfo !== nothing
            local angleIncrement::Int16 = AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo))
            AllBinary.append(stringBuffer, " angleIncrement: ")
            AllBinary.appendshort(stringBuffer, angleIncrement)
        end
        AllBinary.append(stringBuffer, " Evading: ")
        AllBinary.appendboolean(stringBuffer, evading)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.TRACKTO_TURNTO)
        nothing
end


function doneMoving(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - done moving 0,0")), this, this.TRACKTO_TURNTO)
        nothing
end


function closeEnough(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - close enough")), this, this.TRACKTO_TURNTO)
        nothing
end


function movingLeft(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingLeft")), this, this.TRACKTO_TURNTO)
        nothing
end


function movingRight(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingRight")), this, this.TRACKTO_TURNTO)
        nothing
end


function movingUp(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingUp")), this, this.TRACKTO_TURNTO)
        nothing
end


function movingDown(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingDown")), this, this.TRACKTO_TURNTO)
        nothing
end


function currentMoveEnded(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this.TRACKTO_TURNTO)
        nothing
end


function evade(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - evade")), this, this.TRACKTO_TURNTO)
        nothing
end


function rotateLeft(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - rotating left")), this, this.TRACKTO_TURNTO)
        nothing
end


function rotateRight(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - rotating right")), this, this.TRACKTO_TURNTO)
        nothing
end


function handle(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer, movementAngle)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendshort(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - movementAngle: "), movementAngle.name), this.commonSeps.FORWARD_SLASH), ((AllBinary.getValue(movementAngle)) % Int16))), this, this.TRACKTO_TURNTO)
        nothing
end


function noRotation(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - Do not rotate")), this, this.TRACKTO_TURNTO)
        nothing
end


function notOnPath(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList)
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), AllBinary.getInstance(CommonSeps).SPACE), ((AllBinary.getTotalVisited(geographicMapCellHistory)) % Int32)), AllBinary.getInstance(CommonSeps).SPACE), AllBinary.toString(stringUtil, currentGeographicMapCellPosition)), " - trying to move but not on path: "), AllBinary.toString(stringUtil, pathList))), this, "turnTo")
        nothing
end

