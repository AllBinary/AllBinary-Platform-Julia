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
# package org.allbinary.game.resource

mutable struct ResourceLoadingLevelFactory <: JObject
    LOAD_EARLY::Any
    LOAD_TOUCH::Any
    LOAD_GAME::Any
    LEVEL::Any
    MAX_LEVEL::Any
    LOAD_ALL::Any
    RESOURCE_LOADING_LEVEL_ARRAY::Any
    ResourceLoadingLevelFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const ResourceLoadingLevelFactory_instanceValue = Ref{Any}(nothing)
const ResourceLoadingLevelFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{ResourceLoadingLevelFactory})
    if !ResourceLoadingLevelFactory_instanceSet[]
        ResourceLoadingLevelFactory_instanceSet[] = true
        ResourceLoadingLevelFactory_instanceValue[] = AllBinary.newResourceLoadingLevelFactory()
    end
    ResourceLoadingLevelFactory_instanceValue[]
end
function staticSet_instance(::Type{ResourceLoadingLevelFactory}, value)
    ResourceLoadingLevelFactory_instanceSet[] = true
    ResourceLoadingLevelFactory_instanceValue[] = value
end

function initFieldsResourceLoadingLevelFactory(this::ResourceLoadingLevelFactory)
    this.LOAD_EARLY = AllBinary.newResourceLoadingLevel("Load Early", staticGet_MAX_VALUE(Integer))
    this.LOAD_TOUCH = AllBinary.newResourceLoadingLevel("Load Touch", staticGet_MAX_VALUE(Integer) - (1 % Int32))
    this.LOAD_GAME = AllBinary.newResourceLoadingLevel("Load Game", staticGet_MAX_VALUE(Integer) - (2 % Int32))
    this.LEVEL = AllBinary.newResourceLoadingLevel("Level", staticGet_MAX_VALUE(Integer) - (99 % Int32))
    this.MAX_LEVEL = AllBinary.newResourceLoadingLevel("Max Level", staticGet_MAX_VALUE(Integer) - (100 % Int32))
    this.LOAD_ALL = AllBinary.newResourceLoadingLevel("Load All", -(1 % Int32))
    this.RESOURCE_LOADING_LEVEL_ARRAY = Any[this.LOAD_ALL, this.MAX_LEVEL, this.LEVEL, this.LOAD_GAME, this.LOAD_TOUCH, this.LOAD_EARLY]
    nothing
end

function initResourceLoadingLevelFactory(this::ResourceLoadingLevelFactory)
    initFieldsResourceLoadingLevelFactory(this)
end

function newResourceLoadingLevelFactory()
    this = ResourceLoadingLevelFactory()
    initResourceLoadingLevelFactory(this)
    this
end


function getInstance(::Type{ResourceLoadingLevelFactory})
        return staticGet_instance(ResourceLoadingLevelFactory)
end


function getLevelString(this::ResourceLoadingLevelFactory, level)
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(this.RESOURCE_LOADING_LEVEL_ARRAY)
            try
            if level == AllBinary.getLevel(this.RESOURCE_LOADING_LEVEL_ARRAY[index + 1])
                return AllBinary.getName(this.RESOURCE_LOADING_LEVEL_ARRAY[index + 1])
            end
            finally
                index += Int32(1)
            end
            end
        end
        return jstr(level)
end

