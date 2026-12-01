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
# package org.allbinary.media.graphics.geography.map.topview

mutable struct BasicTopViewGeographicMapStrings <: JObject
    DEFAULT::Any
    OTHER::Any
    WALL::Any
    OFF_MAP::Any
    FLOOR::Any
    DOOR::Any
    STAIRS_UP::Any
    STAIRS_DOWN::Any
    BasicTopViewGeographicMapStrings() = new()
end

const BasicTopViewGeographicMapStrings_instanceValue = Ref{Any}(nothing)
const BasicTopViewGeographicMapStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicTopViewGeographicMapStrings})
    if !BasicTopViewGeographicMapStrings_instanceSet[]
        BasicTopViewGeographicMapStrings_instanceSet[] = true
        BasicTopViewGeographicMapStrings_instanceValue[] = newBasicTopViewGeographicMapStrings()
    end
    BasicTopViewGeographicMapStrings_instanceValue[]
end
function staticSet_instance(::Type{BasicTopViewGeographicMapStrings}, value)
    BasicTopViewGeographicMapStrings_instanceSet[] = true
    BasicTopViewGeographicMapStrings_instanceValue[] = value
end

function initFieldsBasicTopViewGeographicMapStrings(this::BasicTopViewGeographicMapStrings)
    this.DEFAULT = nothing
    this.OTHER = nothing
    this.WALL = nothing
    this.OFF_MAP = nothing
    this.FLOOR = nothing
    this.DOOR = nothing
    this.STAIRS_UP = nothing
    this.STAIRS_DOWN = nothing
    this.DEFAULT = "Default"
    this.OTHER = "Other"
    this.WALL = "Wall"
    this.OFF_MAP = "OffMap"
    this.FLOOR = "Floor"
    this.DOOR = "Door"
    this.STAIRS_UP = "StairsUp"
    this.STAIRS_DOWN = "StairsDown"
    nothing
end

function initBasicTopViewGeographicMapStrings(this::BasicTopViewGeographicMapStrings)
    initFieldsBasicTopViewGeographicMapStrings(this)
end

function newBasicTopViewGeographicMapStrings()
    this = BasicTopViewGeographicMapStrings()
    initBasicTopViewGeographicMapStrings(this)
    this
end


function getInstance(::Type{BasicTopViewGeographicMapStrings})
        return staticGet_instance(BasicTopViewGeographicMapStrings)
end

