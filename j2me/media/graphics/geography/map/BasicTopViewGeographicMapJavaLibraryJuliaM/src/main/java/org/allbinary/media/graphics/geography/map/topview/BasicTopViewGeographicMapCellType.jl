#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

mutable struct BasicTopViewGeographicMapCellType <: JObject
    logUtil::Any
    name::Any
    cost::Int32
    types::Any
    BasicTopViewGeographicMapCellType() = new()
end


function initFieldsBasicTopViewGeographicMapCellType(this::BasicTopViewGeographicMapCellType)
    this.logUtil = nothing
    this.name = nothing
    this.cost = Int32(0)
    this.types = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    nothing
end


function createType(::Type{BasicTopViewGeographicMapCellType}, name, type_, cost)
        local types = newBasicArrayListS(Int32(1))
        AllBinary.add(types, type_)
        return newBasicTopViewGeographicMapCellType(name, types, cost)
end


function initBasicTopViewGeographicMapCellType(this::BasicTopViewGeographicMapCellType, name, types, cost)
        initFieldsBasicTopViewGeographicMapCellType(this)
        local size::Int32 = AllBinary.size(types)
        local typeArray = jNewArray(Int32, size, Int32(0))
        local typeAsInteger = nothing
        local type_::Int32 = Int32(0)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            typeAsInteger = ((AllBinary.get(types, index)))
            type_ = AllBinary.intValue(typeAsInteger)
            if AllBinary.getGeographicMapCellTypeArray(AllBinary.getInstance(GeographicMapCellTypeFactory))[type_ + 1] === nothing
                newRaceTrackGeographicMapCellType(name, type_, cost, Int32(0))
            else
                nothing
            end
            typeArray[index + 1] = type_
            finally
                index += Int32(1)
            end
            end
        end
        this.name = name
        this.cost = cost
        this.types = typeArray
        nothing
end

function newBasicTopViewGeographicMapCellType(name, types, cost)
    this = BasicTopViewGeographicMapCellType()
    initBasicTopViewGeographicMapCellType(this, name, types, cost)
    this
end


function isType(this::BasicTopViewGeographicMapCellType, type_)
        return AllBinary.hasType(this, AllBinary.getType(type_))
end


function hasType(this::BasicTopViewGeographicMapCellType, type_)
        local size::Int32 = jArrayLength(this.types)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            if this.types[index + 1] == type_
                return true
            end
            finally
                index += Int32(1)
            end
            end
        end
        return false
end


function getTypes(this::BasicTopViewGeographicMapCellType)
        return this.types
end


function toString(this::BasicTopViewGeographicMapCellType)
        local stringMaker = newStringMaker()
        local size::Int32 = jArrayLength(this.types)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            AllBinary.append(AllBinary.appendint(stringMaker, this.types[index + 1]), AllBinary.getInstance(CommonSeps).COMMA)
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.toString(stringMaker)
end

