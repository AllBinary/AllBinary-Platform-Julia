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
# package org.allbinary.game.layer.unit

mutable struct UnitWaypointStrings <: JObject
    PATHING::Any
    WANDERING::Any
    THINKING::Any
    THINKING_ABOUT_TARGET::Any
    TARGET::Any
    KILL::Any
    STOP::Any
    WAYPOINT_DESTROYED_SHORT::Any
    WAYPOINT_DESTROYED::Any
    ALL_VISITED_SHORT::Any
    ALL_VISITED::Any
    ALREADY_THERE_SHORT::Any
    ALREADY_THERE::Any
    NEXT_PATH_NODE::Any
    _ALL_VISITED_SHORT::Any
    _ALREADY_THERE_SHORT::Any
    VISITED_MOST_OF_THE_PATH::Any
    RETURNING_AS_WAYPOINT_PATH_LIST::Any
    UnitWaypointStrings() = new()
end

const UnitWaypointStrings_instanceValue = Ref{Any}(nothing)
const UnitWaypointStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{UnitWaypointStrings})
    if !UnitWaypointStrings_instanceSet[]
        UnitWaypointStrings_instanceSet[] = true
        UnitWaypointStrings_instanceValue[] = newUnitWaypointStrings()
    end
    UnitWaypointStrings_instanceValue[]
end
function staticSet_instance(::Type{UnitWaypointStrings}, value)
    UnitWaypointStrings_instanceSet[] = true
    UnitWaypointStrings_instanceValue[] = value
end

function initFieldsUnitWaypointStrings(this::UnitWaypointStrings)
    this.PATHING = nothing
    this.WANDERING = nothing
    this.THINKING = nothing
    this.THINKING_ABOUT_TARGET = nothing
    this.TARGET = nothing
    this.KILL = nothing
    this.STOP = nothing
    this.WAYPOINT_DESTROYED_SHORT = nothing
    this.WAYPOINT_DESTROYED = nothing
    this.ALL_VISITED_SHORT = nothing
    this.ALL_VISITED = nothing
    this.ALREADY_THERE_SHORT = nothing
    this.ALREADY_THERE = nothing
    this.NEXT_PATH_NODE = nothing
    this._ALL_VISITED_SHORT = nothing
    this._ALREADY_THERE_SHORT = nothing
    this.VISITED_MOST_OF_THE_PATH = nothing
    this.RETURNING_AS_WAYPOINT_PATH_LIST = nothing
    this.PATHING = "Pathing"
    this.WANDERING = "Order?"
    this.THINKING = "Thinking"
    this.THINKING_ABOUT_TARGET = "Hmmm"
    this.TARGET = "Target"
    this.KILL = "Kill!"
    this.STOP = "Stop"
    this.WAYPOINT_DESTROYED_SHORT = "Uh Oh"
    this.WAYPOINT_DESTROYED = "Waypoint Destroyed"
    this.ALL_VISITED_SHORT = "Arrived"
    this.ALL_VISITED = "All Visited"
    this.ALREADY_THERE_SHORT = "Again?"
    this.ALREADY_THERE = "Already There"
    this.NEXT_PATH_NODE = jstr(AllBinary.getInstance(CommonLabels).NEXT) * jstr(" Path Node")
    this._ALL_VISITED_SHORT = " Arrived"
    this._ALREADY_THERE_SHORT = " Again?"
    this.VISITED_MOST_OF_THE_PATH = " visited most of the path"
    this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList"
    nothing
end

function initUnitWaypointStrings(this::UnitWaypointStrings)
    initFieldsUnitWaypointStrings(this)
end

function newUnitWaypointStrings()
    this = UnitWaypointStrings()
    initUnitWaypointStrings(this)
    this
end


function getInstance(::Type{UnitWaypointStrings})
        return staticGet_instance(UnitWaypointStrings)
end

