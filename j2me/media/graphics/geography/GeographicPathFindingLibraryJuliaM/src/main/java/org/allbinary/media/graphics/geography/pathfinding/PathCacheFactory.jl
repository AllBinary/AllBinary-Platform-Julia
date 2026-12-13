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
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListUtil

mutable struct PathCacheFactory <: JObject
    basicArrayListUtil_pPathCacheFactory::Any
    hashtable_pPathCacheFactory::Any
    PathCacheFactory() = new(nothing, nothing)
end

const PathCacheFactory_pathFactoryValue = Ref{Any}(nothing)
const PathCacheFactory_pathFactorySet = Ref(false)
function staticGet_pathFactory(::Type{PathCacheFactory})
    if !PathCacheFactory_pathFactorySet[]
        PathCacheFactory_pathFactorySet[] = true
        PathCacheFactory_pathFactoryValue[] = AllBinary.newPathCacheFactory()
    end
    PathCacheFactory_pathFactoryValue[]
end
function staticSet_pathFactory(::Type{PathCacheFactory}, value)
    PathCacheFactory_pathFactorySet[] = true
    PathCacheFactory_pathFactoryValue[] = value
end

function initFieldsPathCacheFactory(this::PathCacheFactory)
    this.basicArrayListUtil_pPathCacheFactory = AllBinary.getInstance(BasicArrayListUtil)
    this.hashtable_pPathCacheFactory = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    nothing
end


function initPathCacheFactory(this::PathCacheFactory)
        initFieldsPathCacheFactory(this)
        nothing
        nothing
end

function newPathCacheFactory()
    initializeJavaClass(PathCacheFactory)
    this = PathCacheFactory()
    initPathCacheFactory(this)
    this
end


function getInstance(::Type{PathCacheFactory})
        return staticGet_pathFactory(PathCacheFactory)
end


function getSize(this::PathCacheFactory)
        return AllBinary.size(this.hashtable_pPathCacheFactory)
end


function add(this::PathCacheFactory, pathId::jOverloadType(:Integer), list::jOverloadType(:BasicArrayList))
        AllBinary.put(this.hashtable_pPathCacheFactory, pathId, list)
        nothing
end


function remove(this::PathCacheFactory, pathId::jOverloadType(:Integer))
        AllBinary.remove(this.hashtable_pPathCacheFactory, pathId)
        nothing
end


function removeAll(this::PathCacheFactory)
        AllBinary.clear(this.hashtable_pPathCacheFactory)
        if AllBinary.size(this.hashtable_pPathCacheFactory) > (0 % Int32)
            throw(jNewException("Exception", "Did not clear"))
        end
        nothing
end


function getOrCreate(this::PathCacheFactory, pathIdInteger::jOverloadType(:Integer))
        local listCanBeNull = AllBinary.get(this.hashtable_pPathCacheFactory, pathIdInteger)
        if listCanBeNull === nothing
            listCanBeNull = AllBinary.getImmutableInstance(this.basicArrayListUtil_pPathCacheFactory)
        end
        return (listCanBeNull)
end

