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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathCacheFactory <: JObject
    basicArrayListUtil::Any
    hashtable::Any
    PathCacheFactory() = new()
end

const PathCacheFactory_pathFactoryValue = Ref{Any}(nothing)
const PathCacheFactory_pathFactorySet = Ref(false)
function staticGet_pathFactory(::Type{PathCacheFactory})
    if !PathCacheFactory_pathFactorySet[]
        PathCacheFactory_pathFactorySet[] = true
        PathCacheFactory_pathFactoryValue[] = newPathCacheFactory()
    end
    PathCacheFactory_pathFactoryValue[]
end
function staticSet_pathFactory(::Type{PathCacheFactory}, value)
    PathCacheFactory_pathFactorySet[] = true
    PathCacheFactory_pathFactoryValue[] = value
end

function initFieldsPathCacheFactory(this::PathCacheFactory)
    this.basicArrayListUtil = nothing
    this.hashtable = nothing
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    nothing
end


function initPathCacheFactory(this::PathCacheFactory)
        initFieldsPathCacheFactory(this)
        nothing
        nothing
end

function newPathCacheFactory()
    this = PathCacheFactory()
    initPathCacheFactory(this)
    this
end


function getInstance(::Type{PathCacheFactory})
        return staticGet_pathFactory(PathCacheFactory)
end


function getSize(this::PathCacheFactory)
        return AllBinary.size(this.hashtable)
end


function add(this::PathCacheFactory, pathId, list)
        AllBinary.put(this.hashtable, pathId, list)
        nothing
end


function remove(this::PathCacheFactory, pathId)
        AllBinary.remove(this.hashtable, pathId)
        nothing
end


function removeAll(this::PathCacheFactory)
        AllBinary.clear(this.hashtable)
        if AllBinary.size(this.hashtable) > Int32(0)
            throw(jNewException("Exception", "Did not clear"))
        end
        nothing
end


function getOrCreate(this::PathCacheFactory, pathIdInteger)
        local listCanBeNull = AllBinary.get(this.hashtable, pathIdInteger)
        if listCanBeNull === nothing
            listCanBeNull = AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
        return (listCanBeNull)
end

