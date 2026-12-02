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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicNeededTouchButtonsBuilder <: JObject
    logUtil::Any
    BasicNeededTouchButtonsBuilder() = new(nothing)
end


function initFieldsBasicNeededTouchButtonsBuilder(this::BasicNeededTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initBasicNeededTouchButtonsBuilder(this::BasicNeededTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsBasicNeededTouchButtonsBuilder(this)
end

function newBasicNeededTouchButtonsBuilder()
    this = BasicNeededTouchButtonsBuilder()
    initBasicNeededTouchButtonsBuilder(this)
    this
end


function getList(this::BasicNeededTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = AllBinary.newBasicArrayListD()
            local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
            local basicTouchButtonCellPositionFactory = AllBinary.newBasicTouchButtonCellPositionFactory()
            local commonButtons = AllBinary.getInstance(CommonButtons)
            local animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
            local UP = AllBinary.newTouchButton(AllBinary.getInstance(BasicTouchInputFactory).UP, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local DOWN = AllBinary.newTouchButton(AllBinary.getInstance(BasicTouchInputFactory).DOWN, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local LEFT = AllBinary.newTouchButton(AllBinary.getInstance(BasicTouchInputFactory).LEFT, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT = AllBinary.newTouchButton(AllBinary.getInstance(BasicTouchInputFactory).RIGHT, animationInterface, animationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            AllBinary.add(list, UP)
            AllBinary.add(list, DOWN)
            AllBinary.add(list, LEFT)
            AllBinary.add(list, RIGHT)
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

