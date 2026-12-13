#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.logic.communication.log.LogUtil

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameScrollSelectionTouchButtonsBuilder <: JObject
    logUtil::Any
    PreGameScrollSelectionTouchButtonsBuilder() = new(nothing)
end


function initFieldsPreGameScrollSelectionTouchButtonsBuilder(this::PreGameScrollSelectionTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initPreGameScrollSelectionTouchButtonsBuilder(this::PreGameScrollSelectionTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsPreGameScrollSelectionTouchButtonsBuilder(this)
end

function newPreGameScrollSelectionTouchButtonsBuilder()
    this = PreGameScrollSelectionTouchButtonsBuilder()
    initPreGameScrollSelectionTouchButtonsBuilder(this)
    this
end


function getList(this::PreGameScrollSelectionTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.GET_LIST)
            local list = AllBinary.newBasicArrayListD()
            local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
            local commonButtons = AllBinary.getInstance(CommonButtons)
            local basicTouchButtonCellPositionFactory = AllBinary.newBasicTouchButtonCellPositionFactory()
            local LEFT = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).LEFT, AllBinary.getInstance(TouchButtonStrafeLeftResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).RIGHT, AllBinary.getInstance(TouchButtonStrafeRightResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local START = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).SPECIAL_BUTTON_FIVE, AllBinary.getInstance(TouchButtonStartResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            AllBinary.add(list, LEFT)
            AllBinary.add(list, RIGHT)
            AllBinary.add(list, START)
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

