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
# package org.allbinary.game.identification
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory

mutable struct GroupCommonFactory <: JObject
    ID::Any
    GROUP_NAME_LABEL::Any
    ID_LABEL::Any
    ADDING_LABEL::Any
    TO_LABEL::Any
    GroupCommonFactory() = new(nothing, nothing, nothing, nothing, nothing)
end

const GroupCommonFactory_instanceValue = Ref{Any}(nothing)
const GroupCommonFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GroupCommonFactory})
    if !GroupCommonFactory_instanceSet[]
        GroupCommonFactory_instanceSet[] = true
        GroupCommonFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GroupCommonFactory_instanceValue[]
end
function staticSet_instance(::Type{GroupCommonFactory}, value)
    GroupCommonFactory_instanceSet[] = true
    GroupCommonFactory_instanceValue[] = value
end

function initFieldsGroupCommonFactory(this::GroupCommonFactory)
    this.ID = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (10 % Int32))
    this.GROUP_NAME_LABEL = "Group Name: "
    this.ID_LABEL = " Id: "
    this.ADDING_LABEL = "Adding: "
    this.TO_LABEL = " to: "
    nothing
end

function initGroupCommonFactory(this::GroupCommonFactory)
    initFieldsGroupCommonFactory(this)
end

function newGroupCommonFactory()
    this = GroupCommonFactory()
    initGroupCommonFactory(this)
    this
end


function getInstance(::Type{GroupCommonFactory})
        if staticGet_instance(GroupCommonFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(GroupCommonFactory, AllBinary.newGroupCommonFactory())
        end
        return (staticGet_instance(GroupCommonFactory))
end

