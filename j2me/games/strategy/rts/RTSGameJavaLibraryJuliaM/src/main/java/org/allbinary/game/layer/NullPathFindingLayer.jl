#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.animation.caption.CaptionAnimationHelperBase
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.waypoint.Waypoint2LogHelper
# java-import org.allbinary.game.layer.waypoint.WaypointLogHelper
# java-import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper
# java-import org.allbinary.game.tracking.TrackingEvent
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList
# java-interfaces NullPathFindingLayer PathFindingLayerInterface

mutable struct NullPathFindingLayer <: JObject
    NullPathFindingLayer() = new()
end

const NullPathFindingLayer_NULL_PATH_FINDING_LAYERValue = Ref{Any}(nothing)
const NullPathFindingLayer_NULL_PATH_FINDING_LAYERSet = Ref(false)
function staticGet_NULL_PATH_FINDING_LAYER(::Type{NullPathFindingLayer})
    if !NullPathFindingLayer_NULL_PATH_FINDING_LAYERSet[]
        NullPathFindingLayer_NULL_PATH_FINDING_LAYERSet[] = true
        NullPathFindingLayer_NULL_PATH_FINDING_LAYERValue[] = AllBinary.newNullPathFindingLayer()
    end
    NullPathFindingLayer_NULL_PATH_FINDING_LAYERValue[]
end
function staticSet_NULL_PATH_FINDING_LAYER(::Type{NullPathFindingLayer}, value)
    NullPathFindingLayer_NULL_PATH_FINDING_LAYERSet[] = true
    NullPathFindingLayer_NULL_PATH_FINDING_LAYERValue[] = value
end

function initFieldsNullPathFindingLayer(this::NullPathFindingLayer)
    nothing
end

function initNullPathFindingLayer(this::NullPathFindingLayer)
    initFieldsNullPathFindingLayer(this)
end

function newNullPathFindingLayer()
    this = NullPathFindingLayer()
    initNullPathFindingLayer(this)
    this
end


function getName(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getEndGeographicMapCellPositionList(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function shouldHandleStartSameAsEnd(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getGeographicMapCellPositionArea(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getHudPaintable(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function handleCost(this::NullPathFindingLayer, ownerLayer::jOverloadType(:PathFindingLayerInterface))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getParentLayer(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getRTSLayer2LogHelper(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function setTarget(this::NullPathFindingLayer, targetGameLayer::jOverloadType(:PathFindingLayerInterface))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function init(this::NullPathFindingLayer, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), geographicMapCellPositionBasicArrayList::jOverloadType(:BasicArrayList))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getMoveOutOfBuildAreaPath(this::NullPathFindingLayer, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function setClosestGeographicMapCellHistory(this::NullPathFindingLayer, pathsList::jOverloadType(:BasicArrayList))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function teleportTo(this::NullPathFindingLayer, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function setLoad(this::NullPathFindingLayer, resource)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getSurroundingGeographicMapCellPositionList(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function isSelected(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function shouldAddWaypointFromBuilding(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function isShowMoreCaptionStates(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function trackTo(this::NullPathFindingLayer, reason)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function trackToDXY(this::NullPathFindingLayer, dx, dy)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function buildingChase(this::NullPathFindingLayer, allbinaryLayer::jOverloadType(:AllBinaryLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function getTrackingEvent(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function allStop(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentGeographicMapCellPosition(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getTopLeftGeographicMapCellPosition(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getCaptionAnimationHelper(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getWaypointBehavior(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getWaypointLogHelper(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getWaypoint2LogHelper(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getWaypointRunnableLogHelper(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getGroupInterface(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function isDestroyed(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end


function getSourceId(this::NullPathFindingLayer)
        throw(jNewException("RuntimeException", ""))
end

