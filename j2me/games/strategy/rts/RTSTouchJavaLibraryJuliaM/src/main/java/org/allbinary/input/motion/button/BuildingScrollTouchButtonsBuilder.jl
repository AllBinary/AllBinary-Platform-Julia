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

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingScrollTouchButtonsBuilder <: JObject
    logUtil::Any
    BuildingScrollTouchButtonsBuilder() = new()
end


function initFieldsBuildingScrollTouchButtonsBuilder(this::BuildingScrollTouchButtonsBuilder)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initBuildingScrollTouchButtonsBuilder(this::BuildingScrollTouchButtonsBuilder)
    initBaseTouchInput(this)
    initFieldsBuildingScrollTouchButtonsBuilder(this)
end

function newBuildingScrollTouchButtonsBuilder()
    this = BuildingScrollTouchButtonsBuilder()
    initBuildingScrollTouchButtonsBuilder(this)
    this
end


function getList(this::BuildingScrollTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = newBasicArrayListD()
            local touchButtonLocationHelper = newTouchButtonLocationHelper()
            local commonButtons = AllBinary.getInstance(CommonButtons)
            local basicTouchButtonCellPositionFactory = newBasicTouchButtonCellPositionFactory()
            local LEFT = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).LEFT, AllBinary.getInstance(TouchButtonStrafeLeftResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            local RIGHT = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).RIGHT, AllBinary.getInstance(TouchButtonStrafeRightResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
            AllBinary.add(list, LEFT)
            AllBinary.add(list, RIGHT)
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

