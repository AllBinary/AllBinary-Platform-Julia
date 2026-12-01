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

# extends WaypointLogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointSelectedLogHelper <: JObject
    logUtil::Any
    commonSeps::Any
    stringUtil::Any
    WaypointSelectedLogHelper() = new()
end

const WaypointSelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const WaypointSelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{WaypointSelectedLogHelper})
    if !WaypointSelectedLogHelper_instanceCSet[]
        WaypointSelectedLogHelper_instanceCSet[] = true
        WaypointSelectedLogHelper_instanceCValue[] = newWaypointSelectedLogHelper()
    end
    WaypointSelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{WaypointSelectedLogHelper}, value)
    WaypointSelectedLogHelper_instanceCSet[] = true
    WaypointSelectedLogHelper_instanceCValue[] = value
end

function initFieldsWaypointSelectedLogHelper(this::WaypointSelectedLogHelper)
    this.logUtil = nothing
    this.commonSeps = nothing
    this.stringUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    nothing
end

function initWaypointSelectedLogHelper(this::WaypointSelectedLogHelper)
    initWaypointLogHelper(this)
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


function onWaypointEvent(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        local stringBuffer = newStringMaker()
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


function addWaypointFromBuilding(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        local stringBuffer = newStringMaker()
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


function addWaypointFromBuildingList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: onWaypointEvent")
        nothing
end


function insertWaypoint(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, waypointName)
        AllBinary.append(stringBuffer, " Insert: ")
        AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
        AllBinary.append(stringBuffer, " for Waypoint: ")
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: insertWaypoint")
        nothing
end


function insertWaypointList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, waypointName)
        AllBinary.append(stringBuffer, " Insert: ")
        AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: insertWaypoint")
        nothing
end


function setRandomGeographicMapCellHistoryList(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, pathsList)
        local size::Int32 = AllBinary.size(pathsList)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).START)
        AllBinary.appendint(stringBuffer, size)
        AllBinary.append(stringBuffer, " -> ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, pathsList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setRandomGeographicMapCellHistory")
        nothing
end


function moveAwayFromBuilding(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Trying to move away from building")), this, "selected: moveAwayFromBuilding")
        nothing
end


function needToMove(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), AllBinary.getMovementLogicAsString(unitWaypointBehavior))), this, "needToMove")
        nothing
end


function setRandomGeographicMapCellHistory(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " pathsList is null")), this, "setRandomGeographicMapCellHistory")
        nothing
end


function setCurrentPathGeographicMapCellPosition(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        if existingCurrentPathGeographicMapCellPosition === nothing
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " currentPathGeographicMapCellPosition: "), AllBinary.toString(this.stringUtil, currentPathGeographicMapCellPosition))), this, "setCurrentPathGeographicMapCellPosition")
        end
        nothing
end


function setNextUnvisitedPathGeographicMapCellPosition(this::WaypointSelectedLogHelper, associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)
        if existingNextUnvisitedPathGeographicMapCellPosition !== nextUnvisitedPathGeographicMapCellPosition
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " nextUnvisitedPathGeographicMapCellPosition: "), AllBinary.toString(this.stringUtil, nextUnvisitedPathGeographicMapCellPosition))), this, "setNextUnvisitedPathGeographicMapCellPosition")
        end
        nothing
end

