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
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.graphics.CellPositionFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct BasicTouchButtonCellPositionFactory <: JObject
    logUtil::Any
    commonStrings::Any
    TOP_RIGHT::Any
    TOP_LEFT::Any
    SECOND_FROM_TOP_LEFT::Any
    SECOND_FROM_TOP_RIGHT::Any
    TOP_SECOND_FROM_LEFT::Any
    TOP_SECOND_FROM_RIGHT::Any
    BOTTOM_RIGHT::Any
    BOTTOM_SECOND_FROM_RIGHT::Any
    SECOND_FROM_BOTTOM_RIGHT::Any
    THIRD_FROM_BOTTOM_RIGHT::Any
    FOURTH_FROM_BOTTOM_RIGHT::Any
    SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT::Any
    SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT::Any
    SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT::Any
    BOTTOM_THIRD_FROM_RIGHT::Any
    BOTTOM_FOURTH_FROM_RIGHT::Any
    BOTTOM_SECOND_FROM_LEFT::Any
    SECOND_FROM_BOTTOM_LEFT::Any
    THIRD_FROM_BOTTOM_LEFT::Any
    BOTTOM_LEFT::Any
    SECOND_FROM_BOTTOM_SECOND_FROM_LEFT::Any
    BasicTouchButtonCellPositionFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBasicTouchButtonCellPositionFactory(this::BasicTouchButtonCellPositionFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    nothing
end


function initBasicTouchButtonCellPositionFactory(this::BasicTouchButtonCellPositionFactory)
        initFieldsBasicTouchButtonCellPositionFactory(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        local touchButtonLocationHelper = AllBinary.newTouchButtonLocationHelper()
        local cellPositionFactory = AllBinary.getInstance(CellPositionFactory)
        AllBinary.init(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper), AllBinary.getTotalRows(touchButtonLocationHelper))
        this.TOP_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (0 % Int32), (0 % Int32))
        this.TOP_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), (0 % Int32))
        this.BOTTOM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (0 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
        this.BOTTOM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
        this.BOTTOM_SECOND_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (2 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
        this.SECOND_FROM_BOTTOM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
        this.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (2 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
        this.BOTTOM_SECOND_FROM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
        this.SECOND_FROM_BOTTOM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (0 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
        this.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
        if AllBinary.getTotalRows(touchButtonLocationHelper) > (2 % Int32)
            this.SECOND_FROM_TOP_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (0 % Int32), (1 % Int32))
            this.SECOND_FROM_TOP_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), (1 % Int32))
        else
            this.SECOND_FROM_TOP_LEFT = cellPositionFactory.NONE
            this.SECOND_FROM_TOP_RIGHT = cellPositionFactory.NONE
        end
        if AllBinary.getTotalRows(touchButtonLocationHelper) >= (4 % Int32)
            this.THIRD_FROM_BOTTOM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (3 % Int32))
            this.FOURTH_FROM_BOTTOM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (1 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (4 % Int32))
            this.THIRD_FROM_BOTTOM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (0 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (3 % Int32))
        else
            this.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
            this.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
            this.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.NONE
        end
        if AllBinary.getTotalColumns(touchButtonLocationHelper) >= (4 % Int32)
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (3 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (4 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (2 % Int32))
            this.BOTTOM_THIRD_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (3 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
            this.BOTTOM_FOURTH_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (4 % Int32), AllBinary.getTotalRows(touchButtonLocationHelper) - (1 % Int32))
            this.TOP_SECOND_FROM_LEFT = AllBinary.getInstanceColRow(cellPositionFactory, (1 % Int32), (0 % Int32))
            this.TOP_SECOND_FROM_RIGHT = AllBinary.getInstanceColRow(cellPositionFactory, AllBinary.getTotalColumns(touchButtonLocationHelper) - (2 % Int32), (0 % Int32))
        else
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE
            this.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE
            this.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE
            this.TOP_SECOND_FROM_LEFT = cellPositionFactory.NONE
            this.TOP_SECOND_FROM_RIGHT = cellPositionFactory.NONE
        end
        nothing
end

function newBasicTouchButtonCellPositionFactory()
    initializeJavaClass(BasicTouchButtonCellPositionFactory)
    this = BasicTouchButtonCellPositionFactory()
    initBasicTouchButtonCellPositionFactory(this)
    this
end

