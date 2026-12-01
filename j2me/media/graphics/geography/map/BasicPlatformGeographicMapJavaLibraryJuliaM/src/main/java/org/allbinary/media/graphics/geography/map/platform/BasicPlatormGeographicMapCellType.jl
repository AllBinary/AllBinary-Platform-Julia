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
# package org.allbinary.media.graphics.geography.map.platform

mutable struct BasicPlatormGeographicMapCellType <: JObject
    types::Any
    BasicPlatormGeographicMapCellType() = new()
end


function initFieldsBasicPlatormGeographicMapCellType(this::BasicPlatormGeographicMapCellType)
    this.types = nothing
    
    nothing
end


function createType(::Type{BasicPlatormGeographicMapCellType}, type_)
        local types = newBasicArrayListS(Int32(1))
        AllBinary.add(types, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), type_))
        local basicPlatormGeographicMapCellType = newBasicPlatormGeographicMapCellType(types)
        return basicPlatormGeographicMapCellType
end


function initBasicPlatormGeographicMapCellType(this::BasicPlatormGeographicMapCellType, types)
        initFieldsBasicPlatormGeographicMapCellType(this)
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
            newGeographicMapCellType(type_, Int32(0))
            typeArray[index + 1] = type_
            finally
                index += Int32(1)
            end
            end
        end
        this.types = typeArray
        nothing
end

function newBasicPlatormGeographicMapCellType(types)
    this = BasicPlatormGeographicMapCellType()
    initBasicPlatormGeographicMapCellType(this, types)
    this
end


function isType(this::BasicPlatormGeographicMapCellType, type_)
        return AllBinary.hasType(this, AllBinary.getType(type_))
end


function hasType(this::BasicPlatormGeographicMapCellType, type_)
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

