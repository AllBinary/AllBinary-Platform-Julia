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
# java-import org.allbinary.game.input.resource.TouchButtonDowngradeResource
# java-import org.allbinary.game.input.resource.TouchButtonUpgradeResource
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.graphics.CellPositionFactory

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpgradeDowngradeTouchButtonsBuilder <: JObject
    logUtil::Any
    UpgradeDowngradeTouchButtonsBuilder() = new(nothing)
end


function initFieldsUpgradeDowngradeTouchButtonsBuilder(this::UpgradeDowngradeTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initUpgradeDowngradeTouchButtonsBuilder(this::UpgradeDowngradeTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsUpgradeDowngradeTouchButtonsBuilder(this)
end

function newUpgradeDowngradeTouchButtonsBuilder()
    this = UpgradeDowngradeTouchButtonsBuilder()
    initUpgradeDowngradeTouchButtonsBuilder(this)
    this
end


function getList(this::UpgradeDowngradeTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = AllBinary.newBasicArrayListD()
            local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
            local cellPositionFactory = AllBinary.getInstance(CellPositionFactory)
            local basicTouchButtonCellPositionFactory = AllBinary.newBasicTouchButtonCellPositionFactory()
            if basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT != cellPositionFactory.NONE && basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT != cellPositionFactory.NONE
                local commonButtons = AllBinary.getInstance(CommonButtons)
                local UP = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).SPECIAL_BUTTON_TWO, AllBinary.getInstance(TouchButtonUpgradeResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
                local DOWN = AllBinary.createButton(TouchButton, AllBinary.getInstance(BasicTouchInputFactory).SPECIAL_BUTTON_ONE, AllBinary.getInstance(TouchButtonDowngradeResource), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper), AllBinary.getRowsRemainderHalf(touchButtonLocationHelper))
                AllBinary.add(list, UP)
                AllBinary.add(list, DOWN)
            end
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

