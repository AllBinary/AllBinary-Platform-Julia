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
# package org.allbinary.input.motion.button
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.game.input.mapping.InputToGameKeyMapping
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct BasicTouchInputFactory <: JObject
    logUtil::Any
    SPECIAL_BUTTON_SEVEN_TESTING_ONLY::Any
    SPECIAL_BUTTON_EIGHT_TESTING_ONLY::Any
    SPECIAL_BUTTON_SIX::Any
    SPECIAL_BUTTON_FIVE::Any
    SPECIAL_BUTTON_FOUR::Any
    SPECIAL_BUTTON_THREE::Any
    SPECIAL_BUTTON_TWO::Any
    SPECIAL_BUTTON_ONE::Any
    UP::Any
    LEFT::Any
    RIGHT::Any
    DOWN::Any
    NONE::Any
    initialized::Bool
    list::Any
    BasicTouchInputFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing)
end

const BasicTouchInputFactory_instanceValue = Ref{Any}(nothing)
const BasicTouchInputFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicTouchInputFactory})
    if !BasicTouchInputFactory_instanceSet[]
        BasicTouchInputFactory_instanceSet[] = true
        BasicTouchInputFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    BasicTouchInputFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicTouchInputFactory}, value)
    BasicTouchInputFactory_instanceSet[] = true
    BasicTouchInputFactory_instanceValue[] = value
end

function initFieldsBasicTouchInputFactory(this::BasicTouchInputFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.initialized = false
    this.list = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{BasicTouchInputFactory})
        if staticGet_instance(BasicTouchInputFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(BasicTouchInputFactory, AllBinary.newBasicTouchInputFactory())
        end
        return (staticGet_instance(BasicTouchInputFactory))
end


function initBasicTouchInputFactory(this::BasicTouchInputFactory)
        initFieldsBasicTouchInputFactory(this)
        local MAX::Int32 = AllBinary.getInstance(InputFactory).MAX
        this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = AllBinary.newTouchButtonInput(MAX - (41 % Int32), "Button 7 - Testing Only May Cross Over Key Values")
        this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = AllBinary.newTouchButtonInput(MAX - (42 % Int32), "Button 8 - Testing Only May Cross Over Key Values")
        this.SPECIAL_BUTTON_SIX = AllBinary.newTouchButtonInput(MAX - (30 % Int32), "Button 6")
        this.SPECIAL_BUTTON_FIVE = AllBinary.newTouchButtonInput(MAX - (31 % Int32), "Button 5")
        this.SPECIAL_BUTTON_FOUR = AllBinary.newTouchButtonInput(MAX - (32 % Int32), "Button 4")
        this.SPECIAL_BUTTON_THREE = AllBinary.newTouchButtonInput(MAX - (33 % Int32), "Button 3")
        this.SPECIAL_BUTTON_TWO = AllBinary.newTouchButtonInput(MAX - (34 % Int32), "Button 2")
        this.SPECIAL_BUTTON_ONE = AllBinary.newTouchButtonInput(MAX - (35 % Int32), "Button 1")
        this.UP = AllBinary.newTouchButtonInput(MAX - (36 % Int32), "Up Button")
        this.LEFT = AllBinary.newTouchButtonInput(MAX - (37 % Int32), "Left Button")
        this.RIGHT = AllBinary.newTouchButtonInput(MAX - (38 % Int32), "Right Button")
        this.DOWN = AllBinary.newTouchButtonInput(MAX - (39 % Int32), "Down Button")
        this.NONE = AllBinary.newTouchButtonInput(MAX - (40 % Int32), "No Button")
        nothing
end

function newBasicTouchInputFactory()
    initializeJavaClass(BasicTouchInputFactory)
    this = BasicTouchInputFactory()
    initBasicTouchInputFactory(this)
    this
end


function init(this::BasicTouchInputFactory, inputToGameKeyMapping::jOverloadType(:InputToGameKeyMapping))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if !this.initialized
            this.initialized = true
            AllBinary.add(this.list, this.UP)
            AllBinary.add(this.list, this.LEFT)
            AllBinary.add(this.list, this.RIGHT)
            AllBinary.add(this.list, this.DOWN)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_TWO)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_FOUR)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_THREE)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_ONE)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_FIVE)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_SIX)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_SIX)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
            AllBinary.add(this.list, this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
            AllBinary.updateAllFromList(this, this.list, inputToGameKeyMapping)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function updateAll(this::BasicTouchInputFactory, inputToGameKeyMapping::jOverloadType(:InputToGameKeyMapping))
        AllBinary.updateAllFromList(this, this.list, inputToGameKeyMapping)
        nothing
end


function updateAllFromList(this::BasicTouchInputFactory, list::jOverloadType(:BasicArrayList), inputToGameKeyMapping::jOverloadType(:InputToGameKeyMapping))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).START_LABEL), AllBinary.size(list))), this, "updateAll")
        local touchButtonInput = nothing
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            touchButtonInput = (list.objectArray[index + 1])
            AllBinary.update(touchButtonInput, inputToGameKeyMapping)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function getList(this::BasicTouchInputFactory)
        return this.list
end

