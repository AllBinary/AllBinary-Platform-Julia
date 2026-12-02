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
# package org.allbinary.game.input.mapping
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.input.Input
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends InputMapping: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct InputToGameKeyMapping <: JObject
    gameKeyFactory::Any
    mappedGameKeys::Any
    platformToGameKeyMapping::Any
    negativePlatformToGameKeyMapping::Any
    InputToGameKeyMapping() = new(nothing, nothing, nothing, nothing)
end

const InputToGameKeyMapping_instanceValue = Ref{Any}(nothing)
const InputToGameKeyMapping_instanceSet = Ref(false)
function staticGet_instance(::Type{InputToGameKeyMapping})
    if !InputToGameKeyMapping_instanceSet[]
        InputToGameKeyMapping_instanceSet[] = true
        InputToGameKeyMapping_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    InputToGameKeyMapping_instanceValue[]
end
function staticSet_instance(::Type{InputToGameKeyMapping}, value)
    InputToGameKeyMapping_instanceSet[] = true
    InputToGameKeyMapping_instanceValue[] = value
end

function initFieldsInputToGameKeyMapping(this::InputToGameKeyMapping)
    this.gameKeyFactory = AllBinary.getInstance(GameKeyFactory)
    this.mappedGameKeys = Any[this.gameKeyFactory.UP, this.gameKeyFactory.DOWN, this.gameKeyFactory.LEFT, this.gameKeyFactory.RIGHT]
    this.platformToGameKeyMapping = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.negativePlatformToGameKeyMapping = jNewArray(Any, (0 % Int32), nothing)
    nothing
end


function getNullInstance(::Type{InputToGameKeyMapping})
        if staticGet_instance(InputToGameKeyMapping) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(InputToGameKeyMapping, AllBinary.newInputToGameKeyMapping())
        end
        return (staticGet_instance(InputToGameKeyMapping))
end


function initInputToGameKeyMapping(this::InputToGameKeyMapping)
        jInitBase(:InputMapping, this)
        initFieldsInputToGameKeyMapping(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        AllBinary.clear(this)
        nothing
end

function newInputToGameKeyMapping()
    initializeJavaClass(InputToGameKeyMapping)
    this = InputToGameKeyMapping()
    initInputToGameKeyMapping(this)
    this
end


function clear(this::InputToGameKeyMapping)
        let
            local index::Int32 = jArrayLength(this.platformToGameKeyMapping) - (1 % Int32)
            while index >= (0 % Int32)
            try
            this.platformToGameKeyMapping[index + 1] = this.gameKeyFactory.NONE
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function removeAll(this::InputToGameKeyMapping)
        jSuperInvoke(AllBinary.removeAll, InputMapping, this)
        AllBinary.clear(this)
        nothing
end


function addMapping(this::InputToGameKeyMapping, inputToGameKeyMapping::jOverloadType(:InputToGameKeyMapping))
        let
            local index::Int32 = AllBinary.getMaxMappable(inputToGameKeyMapping) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local input = AllBinary.getInstance(inputToGameKeyMapping, index)
            if input !== this.gameKeyFactory.NONE
                AllBinary.addAll(this, input, AllBinary.getMappedInput(inputToGameKeyMapping, input))
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function addAll(this::InputToGameKeyMapping, input::jOverloadType(:Input), list::jOverloadType(:BasicArrayList))
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local mappedToInput = (list.objectArray[index + 1])
            AllBinary.add(this, input, mappedToInput)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function add(this::InputToGameKeyMapping, input::jOverloadType(:Input), mappedToInput::jOverloadType(:Input))
        jSuperInvoke(AllBinary.add, InputMapping, this, input, mappedToInput)
        AllBinary.set(this, input, mappedToInput)
        nothing
end


function remove(this::InputToGameKeyMapping, input::jOverloadType(:Input), mappedToInput::jOverloadType(:Input))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).START_LABEL), AllBinary.toString(AllBinary.getInstance(StringUtil), input)), " == "), AllBinary.toString(AllBinary.getInstance(StringUtil), mappedToInput))), this, "InputToGameKeyMapping::remove")
        jSuperInvoke(AllBinary.remove, InputMapping, this, input, mappedToInput)
        AllBinary.set(this, input, this.gameKeyFactory.NONE)
        nothing
end


function set(this::InputToGameKeyMapping, input::jOverloadType(:Input), mappedToInput::jOverloadType(:Input))
        local id::Int32 = AllBinary.getId(mappedToInput)
        if id >= (0 % Int32) && id < jArrayLength(this.platformToGameKeyMapping)
            this.platformToGameKeyMapping[id + 1] = (input)
        end
        nothing
end


function getMaxMappable(this::InputToGameKeyMapping)
        return jArrayLength(this.platformToGameKeyMapping)
end


function getReverseInstance(this::InputToGameKeyMapping, id)
        local list = AllBinary.newBasicArrayListD()
        local inputFactory = AllBinary.getInstance(InputFactory)
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(this.platformToGameKeyMapping)
            try
            if AllBinary.getId(this.platformToGameKeyMapping[index + 1]) == id
                local input = AllBinary.getInstanceById(inputFactory, index)
                if input !== nothing
                    AllBinary.add(list, input)
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        return list
end


function initGameKey(this::InputToGameKeyMapping, canvas::jOverloadType(:Canvas), gameKey::jOverloadType(:GameKey))
        local key::Int32 = AllBinary.getKeyCode(canvas, AllBinary.getId(gameKey))
        if key < (0 % Int32) && -key < jArrayLength(this.negativePlatformToGameKeyMapping)
            this.negativePlatformToGameKeyMapping[-key + 1] = gameKey
        elseif key > (0 % Int32)
            if this.platformToGameKeyMapping[key + 1] === this.gameKeyFactory.NONE
                this.platformToGameKeyMapping[key + 1] = gameKey
            end
        else
            AllBinary.putOE(PreLogUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.toString(gameKey)), AllBinary.getInstance(CommonSeps).COLON_SEP), key)), this, this.commonStrings.INIT, jNewException("Exception", ""))
        end
        nothing
end


function getSmallestCanvasGameKeyCode(this::InputToGameKeyMapping, canvas::jOverloadType(:Canvas))
        local nextKey::Int32 = (0 % Int32)
        local smallestKey::Int32 = (0 % Int32)
        let
            local index::Int32 = jArrayLength(this.mappedGameKeys)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            nextKey = AllBinary.getKeyCode(canvas, AllBinary.getId(this.mappedGameKeys[index + 1]))
            if nextKey < smallestKey
                smallestKey = nextKey
            end
            finally
            end
            end
        end
        return smallestKey
end


function init(this::InputToGameKeyMapping, canvas::jOverloadType(:Canvas))
        try
            local negativePlatformToGameKeyMapping = jNewArray(Any, (0 % Int32), nothing)
            local smallestKey::Int32 = AllBinary.getSmallestCanvasGameKeyCode(this, canvas)
            if smallestKey < (0 % Int32)
                smallestKey -= Int32(1)
                if smallestKey < -(256 % Int32)
                    smallestKey = -(256 % Int32)
                end
                negativePlatformToGameKeyMapping = jNewArray(Any, -smallestKey, nothing)
                let
                    local index::Int32 = jArrayLength(negativePlatformToGameKeyMapping)
                    while (index -= Int32(1)) >= (0 % Int32)
                    try
                    negativePlatformToGameKeyMapping[index + 1] = this.gameKeyFactory.NONE
                    finally
                    end
                    end
                end
                this.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping
            end
            let
                index = jArrayLength(this.mappedGameKeys)
                while (index -= Int32(1)) >= (0 % Int32)
                try
                AllBinary.initGameKey(this, canvas, this.mappedGameKeys[index + 1])
                finally
                end
                end
            end
        catch t
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, t)
        end
        nothing
end


function getInstanceForCanvas(this::InputToGameKeyMapping, canvas::jOverloadType(:Canvas), id)
        if id >= (0 % Int32) && id < jArrayLength(this.platformToGameKeyMapping)
            return this.platformToGameKeyMapping[id + 1]
        elseif id < (0 % Int32) && -id < jArrayLength(this.negativePlatformToGameKeyMapping)
            return this.negativePlatformToGameKeyMapping[-id + 1]
        else
            return this.gameKeyFactory.NONE
        end
end


function getInstance(this::InputToGameKeyMapping, id)
        if id >= (0 % Int32) && id < jArrayLength(this.platformToGameKeyMapping)
            return this.platformToGameKeyMapping[id + 1]
        elseif id < (0 % Int32) && -id < jArrayLength(this.negativePlatformToGameKeyMapping)
            return this.negativePlatformToGameKeyMapping[-id + 1]
        else
            return this.gameKeyFactory.NONE
        end
end

