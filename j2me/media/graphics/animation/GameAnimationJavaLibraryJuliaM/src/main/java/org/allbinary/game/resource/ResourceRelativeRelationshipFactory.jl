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
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-interfaces ResourceRelativeRelationshipFactory ResourceRelativeRelationshipFactoryInterface

mutable struct ResourceRelativeRelationshipFactory <: JObject
    basicArrayListUtil::Any
    hashtable::Any
    initialized::Bool
    ResourceRelativeRelationshipFactory() = new(nothing, nothing, false)
end


function initFieldsResourceRelativeRelationshipFactory(this::ResourceRelativeRelationshipFactory)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    
    nothing
end

function initResourceRelativeRelationshipFactory(this::ResourceRelativeRelationshipFactory)
    initFieldsResourceRelativeRelationshipFactory(this)
end

function newResourceRelativeRelationshipFactory()
    this = ResourceRelativeRelationshipFactory()
    initResourceRelativeRelationshipFactory(this)
    this
end


function init(this::ResourceRelativeRelationshipFactory, level)
        AllBinary.setInitialized(this, true)
        nothing
end


function getResourceRelativeRelationshipList(this::ResourceRelativeRelationshipFactory, resource)
        local listCanBeNull = AllBinary.get(this.hashtable, resource)
        if listCanBeNull === nothing
            return AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
        return (listCanBeNull)
end


function addResourceRelativeRelationship(this::ResourceRelativeRelationshipFactory, resource, hardPoint::jOverloadType(:RelativeRelationship))
        local list = AllBinary.getResourceRelativeRelationshipList(this, resource)
        if list === AllBinary.getImmutableInstance(this.basicArrayListUtil)
            list = AllBinary.newBasicArrayListD()
        end
        AllBinary.add(list, hardPoint)
        AllBinary.put(this.hashtable, resource, list)
        nothing
end


function isLoadingLevel(this::ResourceRelativeRelationshipFactory, level)
        return false
end


function isFeature(this::ResourceRelativeRelationshipFactory)
        return false
end


function setInitialized(this::ResourceRelativeRelationshipFactory, initialized)
        this.initialized = initialized
        nothing
end


function isInitialized(this::ResourceRelativeRelationshipFactory)
        return this.initialized
end

