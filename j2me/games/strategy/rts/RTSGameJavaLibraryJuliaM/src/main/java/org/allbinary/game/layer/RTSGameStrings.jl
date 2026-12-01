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

mutable struct RTSGameStrings <: JObject
    DRAG_TO_SPOT::Any
    NOT_YOURS::Any
    NEW_UNIT::Any
    NEW_WAYPOINT::Any
    BUILDING::Any
    UPGRADE::Any
    DOWNGRADE::Any
    NO_MONEY::Any
    SPOT_TAKEN::Any
    BUILDING_COLLISION::Any
    STRUCTURE_TO_CLOSE::Any
    MAP_EDGE::Any
    ROAD_COLLISION::Any
    SELECT_BUILD_SPOT::Any
    BUILD_ON_PATH::Any
    DRAGGABLE::Any
    RTSGameStrings() = new()
end

const RTSGameStrings_instanceValue = Ref{Any}(nothing)
const RTSGameStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSGameStrings})
    if !RTSGameStrings_instanceSet[]
        RTSGameStrings_instanceSet[] = true
        RTSGameStrings_instanceValue[] = newRTSGameStrings()
    end
    RTSGameStrings_instanceValue[]
end
function staticSet_instance(::Type{RTSGameStrings}, value)
    RTSGameStrings_instanceSet[] = true
    RTSGameStrings_instanceValue[] = value
end

function initFieldsRTSGameStrings(this::RTSGameStrings)
    this.DRAG_TO_SPOT = nothing
    this.NOT_YOURS = nothing
    this.NEW_UNIT = nothing
    this.NEW_WAYPOINT = nothing
    this.BUILDING = nothing
    this.UPGRADE = nothing
    this.DOWNGRADE = nothing
    this.NO_MONEY = nothing
    this.SPOT_TAKEN = nothing
    this.BUILDING_COLLISION = nothing
    this.STRUCTURE_TO_CLOSE = nothing
    this.MAP_EDGE = nothing
    this.ROAD_COLLISION = nothing
    this.SELECT_BUILD_SPOT = nothing
    this.BUILD_ON_PATH = nothing
    this.DRAGGABLE = nothing
    this.DRAG_TO_SPOT = "Please Drag"
    this.NOT_YOURS = "Not Yours"
    this.NEW_UNIT = "New Unit"
    this.NEW_WAYPOINT = "New Waypoint"
    this.BUILDING = "Building"
    this.UPGRADE = "Upgrading"
    this.DOWNGRADE = "Downgrading"
    this.NO_MONEY = "Not Enough Money"
    this.SPOT_TAKEN = "Spot Taken"
    this.BUILDING_COLLISION = "Building Collision"
    this.STRUCTURE_TO_CLOSE = "Building To Close"
    this.MAP_EDGE = "Map Edge"
    this.ROAD_COLLISION = "Road Collision"
    this.SELECT_BUILD_SPOT = "Select Build Spot"
    this.BUILD_ON_PATH = "Not On Path"
    this.DRAGGABLE = "Draggable"
    nothing
end

function initRTSGameStrings(this::RTSGameStrings)
    initFieldsRTSGameStrings(this)
end

function newRTSGameStrings()
    this = RTSGameStrings()
    initRTSGameStrings(this)
    this
end


function getInstance(::Type{RTSGameStrings})
        return staticGet_instance(RTSGameStrings)
end

