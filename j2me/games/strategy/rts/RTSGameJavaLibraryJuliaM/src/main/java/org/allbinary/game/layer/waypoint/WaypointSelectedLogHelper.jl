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
# java-import org.allbinary.game.layer.WaypointBehaviorBase
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList

# extends WaypointLogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointSelectedLogHelper <: JObject
    logUtil::Any
    commonSeps_pWaypointSelectedLogHelper::Any
    stringUtil_pWaypointSelectedLogHelper::Any
    WaypointSelectedLogHelper() = new(nothing, nothing, nothing)
end

const WaypointSelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const WaypointSelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{WaypointSelectedLogHelper})
    if !WaypointSelectedLogHelper_instanceCSet[]
        WaypointSelectedLogHelper_instanceCSet[] = true
        WaypointSelectedLogHelper_instanceCValue[] = AllBinary.newWaypointSelectedLogHelper()
    end
    WaypointSelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{WaypointSelectedLogHelper}, value)
    WaypointSelectedLogHelper_instanceCSet[] = true
    WaypointSelectedLogHelper_instanceCValue[] = value
end

function initFieldsWaypointSelectedLogHelper(this::WaypointSelectedLogHelper)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps_pWaypointSelectedLogHelper = AllBinary.getInstance(CommonSeps)
    this.stringUtil_pWaypointSelectedLogHelper = AllBinary.getInstance(StringUtil)
    nothing
end

function initWaypointSelectedLogHelper(this::WaypointSelectedLogHelper)
    jInitBase(:WaypointLogHelper, this)
    initFieldsWaypointSelectedLogHelper(this)
end

function newWaypointSelectedLogHelper()
    this = WaypointSelectedLogHelper()
    initWaypointSelectedLogHelper(this)
    this
end


function getInstance(::Type{WaypointSelectedLogHelper})
        return staticGet_instanceC(WaypointSelectedLogHelper)
end


function onWaypointEvent(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " onWaypointEvent: ")
        AllBinary.append(stringBuffer, AllBinary.getName(advancedRTSGameLayer))
        if AllBinary.getParentLayer(advancedRTSGameLayer) !== nothing
            AllBinary.append(stringBuffer, " With Parent: ")
            AllBinary.append(stringBuffer, AllBinary.getName(AllBinary.getParentLayer(advancedRTSGameLayer)))
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "onWaypointEvent")
        nothing
end


function addWaypointFromBuilding(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Adding Waypoint: ")
        AllBinary.append(stringBuffer, AllBinary.getName(advancedRTSGameLayer))
        if AllBinary.getParentLayer(advancedRTSGameLayer) !== nothing
            AllBinary.append(stringBuffer, " With Parent: ")
            AllBinary.append(stringBuffer, AllBinary.getName(AllBinary.getParentLayer(advancedRTSGameLayer)))
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: onWaypointEvent")
        nothing
end


function addWaypointFromBuildingList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), list::jOverloadType(:BasicArrayList))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypointSelectedLogHelper, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: onWaypointEvent")
        nothing
end


function insertWaypoint(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), waypointName)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypointSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, waypointName)
        AllBinary.append(stringBuffer, " Insert: ")
        AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
        AllBinary.append(stringBuffer, " for Waypoint: ")
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: insertWaypoint")
        nothing
end


function insertWaypointList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), waypointName, list::jOverloadType(:BasicArrayList))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypointSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, waypointName)
        AllBinary.append(stringBuffer, " Insert: ")
        AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypointSelectedLogHelper, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: insertWaypoint")
        nothing
end


function setRandomGeographicMapCellHistoryList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), pathsList::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(pathsList)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypointSelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).START)
        AllBinary.appendint(stringBuffer, size)
        AllBinary.append(stringBuffer, " -> ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypointSelectedLogHelper, pathsList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setRandomGeographicMapCellHistory")
        nothing
end


function moveAwayFromBuilding(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Trying to move away from building")), this, "selected: moveAwayFromBuilding")
        nothing
end


function needToMove(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), unitWaypointBehavior::jOverloadType(:WaypointBehaviorBase))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), AllBinary.getMovementLogicAsString(unitWaypointBehavior))), this, "needToMove")
        nothing
end


function setRandomGeographicMapCellHistory(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " pathsList is null")), this, "setRandomGeographicMapCellHistory")
        nothing
end


function setCurrentPathGeographicMapCellPosition(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), existingCurrentPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), currentPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        if existingCurrentPathGeographicMapCellPosition === nothing
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " currentPathGeographicMapCellPosition: "), AllBinary.toString(this.stringUtil_pWaypointSelectedLogHelper, currentPathGeographicMapCellPosition))), this, "setCurrentPathGeographicMapCellPosition")
        end
        nothing
end


function setNextUnvisitedPathGeographicMapCellPosition(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), existingNextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), nextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        if existingNextUnvisitedPathGeographicMapCellPosition !== nextUnvisitedPathGeographicMapCellPosition
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " nextUnvisitedPathGeographicMapCellPosition: "), AllBinary.toString(this.stringUtil_pWaypointSelectedLogHelper, nextUnvisitedPathGeographicMapCellPosition))), this, "setNextUnvisitedPathGeographicMapCellPosition")
        end
        nothing
end

