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
# package org.allbinary.game.identification
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GroupFactory <: JObject
    logUtil::Any
    NULL_GROUP_ARRAY::Any
    list::Any
    index::Int32
    GroupFactory() = new(nothing, nothing, nothing, Int32(0))
end

const GroupFactory_instanceValue = Ref{Any}(nothing)
const GroupFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GroupFactory})
    if !GroupFactory_instanceSet[]
        GroupFactory_instanceSet[] = true
        GroupFactory_instanceValue[] = AllBinary.newGroupFactory()
    end
    GroupFactory_instanceValue[]
end
function staticSet_instance(::Type{GroupFactory}, value)
    GroupFactory_instanceSet[] = true
    GroupFactory_instanceValue[] = value
end

function initFieldsGroupFactory(this::GroupFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.NULL_GROUP_ARRAY = jNewArray(Any, (0 % Int32), nothing)
    this.list = AllBinary.newBasicArrayListD()
    this.index = (0 % Int32)
    nothing
end

function initGroupFactory(this::GroupFactory)
    initFieldsGroupFactory(this)
end

function newGroupFactory()
    this = GroupFactory()
    initGroupFactory(this)
    this
end


function getInstance(::Type{GroupFactory})
        return staticGet_instance(GroupFactory)
end


function getNextGroup(this::GroupFactory)
        local group = (this.list.objectArray[this.index + 1])
        this.index += Int32(1)
        return group
end


function getNextGroupByName(this::GroupFactory, name)
        local group = AllBinary.getNextGroup(this)
        AllBinary.setName(group, name)
        return group
end


function init(this::GroupFactory, groups, nameArray)
        local stringMaker = AllBinary.newStringMaker()
        local stringUtil = AllBinary.getInstance(StringUtil)
        local TEAM = "Team "
        AllBinary.clear(this.list)
        this.index = (0 % Int32)
        local size::Int32 = AllBinary.size(this.list)
        local name = nothing
        while size < jNarrow(Int32, groups)
            name = stringUtil.EMPTY_STRING
            if size < jArrayLength(nameArray)
                name = nameArray[size + 1]
            else
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                name = AllBinary.toString(AllBinary.appendint(AllBinary.append(stringMaker, TEAM), size))
            end
            AllBinary.add(this.list, AllBinary.newGroup(name, jNarrow(Int16, (size + (3 % Int32)))))
            size += Int32(1)
        end
        nothing
end

