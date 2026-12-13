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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.math.NamedAngle
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList

# extends RTSLayerLogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerSelectedLogHelper <: JObject
    logUtil::Any
    commonSeps_pRTSLayerSelectedLogHelper::Any
    positionStrings_pRTSLayerSelectedLogHelper::Any
    TRACKTO_TURNTO_pRTSLayerSelectedLogHelper::Any
    RTSLayerSelectedLogHelper() = new(nothing, nothing, nothing, nothing)
end

const RTSLayerSelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const RTSLayerSelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{RTSLayerSelectedLogHelper})
    if !RTSLayerSelectedLogHelper_instanceCSet[]
        RTSLayerSelectedLogHelper_instanceCSet[] = true
        RTSLayerSelectedLogHelper_instanceCValue[] = AllBinary.newRTSLayerSelectedLogHelper()
    end
    RTSLayerSelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{RTSLayerSelectedLogHelper}, value)
    RTSLayerSelectedLogHelper_instanceCSet[] = true
    RTSLayerSelectedLogHelper_instanceCValue[] = value
end

function initFieldsRTSLayerSelectedLogHelper(this::RTSLayerSelectedLogHelper)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps_pRTSLayerSelectedLogHelper = AllBinary.getInstance(CommonSeps)
    this.positionStrings_pRTSLayerSelectedLogHelper = AllBinary.getInstance(PositionStrings)
    this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper = "trackTo:turnTo"
    nothing
end

function initRTSLayerSelectedLogHelper(this::RTSLayerSelectedLogHelper)
    jInitBase(:RTSLayerLogHelper, this)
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


function setClosestGeographicMapCellHistory(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), pathsList::jOverloadType(:BasicArrayList))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).START)
        AllBinary.appendint(stringBuffer, AllBinary.size(pathsList))
        AllBinary.append(stringBuffer, " -> ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), pathsList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setClosestGeographicMapCellHistory")
        nothing
end


function trackTo(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), nextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), dx, dy, reason)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), nextUnvisitedPathGeographicMapCellPosition))
        AllBinary.append(stringBuffer, this.positionStrings_pRTSLayerSelectedLogHelper.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings_pRTSLayerSelectedLogHelper.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: trackTo")
        nothing
end


function turnTo(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), dx, dy, angleInfo::jOverloadType(:AngleInfo), angle, movementAngle::jOverloadType(:NamedAngle), evading, targetAngle)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " steering - ")
        AllBinary.append(stringBuffer, this.positionStrings_pRTSLayerSelectedLogHelper.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings_pRTSLayerSelectedLogHelper.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.append(stringBuffer, " angle: ")
        AllBinary.appendint(stringBuffer, angle)
        AllBinary.append(stringBuffer, " movementAngle: ")
        AllBinary.append(stringBuffer, movementAngle.name)
        AllBinary.append(stringBuffer, this.commonSeps_pRTSLayerSelectedLogHelper.FORWARD_SLASH)
        AllBinary.appendshort(stringBuffer, jNarrow(Int16, AllBinary.getValue(movementAngle)))
        if angleInfo !== nothing
            local angleIncrement::Int16 = AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo))
            AllBinary.append(stringBuffer, " angleIncrement: ")
            AllBinary.appendshort(stringBuffer, angleIncrement)
        end
        AllBinary.append(stringBuffer, " Evading: ")
        AllBinary.appendboolean(stringBuffer, evading)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function doneMoving(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - done moving 0,0")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function closeEnough(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - close enough")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function movingLeft(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingLeft")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function movingRight(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingRight")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function movingUp(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingUp")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function movingDown(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - allow movingDown")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function currentMoveEnded(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function evade(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - evade")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function rotateLeft(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - rotating left")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function rotateRight(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - rotating right")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function handle(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), movementAngle::jOverloadType(:NamedAngle))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendshort(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - movementAngle: "), movementAngle.name), this.commonSeps_pRTSLayerSelectedLogHelper.FORWARD_SLASH), jNarrow(Int16, AllBinary.getValue(movementAngle)))), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function noRotation(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " steering - Do not rotate")), this, this.TRACKTO_TURNTO_pRTSLayerSelectedLogHelper)
        nothing
end


function notOnPath(this::RTSLayerSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), currentGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), pathList::jOverloadType(:BasicArrayList))
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), AllBinary.getInstance(CommonSeps).SPACE), jNarrow(Int32, AllBinary.getTotalVisited(geographicMapCellHistory))), AllBinary.getInstance(CommonSeps).SPACE), AllBinary.toString(stringUtil, currentGeographicMapCellPosition)), " - trying to move but not on path: "), AllBinary.toString(stringUtil, pathList))), this, "turnTo")
        nothing
end

