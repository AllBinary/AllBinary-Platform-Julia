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
# package org.allbinary.game.input
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings

mutable struct InputFactory <: JObject
    logUtil::Any
    commonStrings::Any
    KEY_CODE_LABEL::Any
    DEVICE_ID_LABEL::Any
    MAX::Int32
    inputIntegerArray::Any
    NO_INPUT::Any
    InputFactory() = new(nothing, nothing, nothing, nothing, Int32(0), nothing, nothing)
end

const InputFactory_instanceValue = Ref{Any}(nothing)
const InputFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{InputFactory})
    if !InputFactory_instanceSet[]
        InputFactory_instanceSet[] = true
        InputFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    InputFactory_instanceValue[]
end
function staticSet_instance(::Type{InputFactory}, value)
    InputFactory_instanceSet[] = true
    InputFactory_instanceValue[] = value
end

function initFieldsInputFactory(this::InputFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.KEY_CODE_LABEL = "KeyCode: "
    this.DEVICE_ID_LABEL = "DeviceId: "
    this.MAX = AllBinary.getMin(AllBinary.getInstance(SmallIntegerSingletonFactory))
    this.inputIntegerArray = jNewArray(Any, this.MAX, nothing)
    this.NO_INPUT = AllBinary.newInput((0 % Int32), this.commonStrings.UNKNOWN)
    nothing
end


function getInstance(::Type{InputFactory})
        if staticGet_instance(InputFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(InputFactory, AllBinary.newInputFactory())
        end
        return (staticGet_instance(InputFactory))
end


function initInputFactory(this::InputFactory)
        initFieldsInputFactory(this)
        local size::Int32 = jArrayLength(this.inputIntegerArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            this.inputIntegerArray[index + 1] = this.NO_INPUT
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newInputFactory()
    initializeJavaClass(InputFactory)
    this = InputFactory()
    initInputFactory(this)
    this
end


function add(this::InputFactory, id, input::jOverloadType(:Input))
        this.inputIntegerArray[id + 1] = input
        nothing
end


function getInstanceById(this::InputFactory, id)
        if id < (0 % Int32)
            id = -id
        end
        if id > jArrayLength(this.inputIntegerArray)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "Warning id: "), id)), this, this.commonStrings.GET_INSTANCE)
            return this.NO_INPUT
        end
        return this.inputIntegerArray[id + 1]
end

