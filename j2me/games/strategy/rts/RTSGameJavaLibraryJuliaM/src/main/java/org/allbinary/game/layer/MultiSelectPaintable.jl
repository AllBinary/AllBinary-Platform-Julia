#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.NullUtil

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultiSelectPaintable <: JObject
    rootNameList_pMultiSelectPaintable::Any
    totalCharArray_pMultiSelectPaintable::Any
    rootNamesString_pMultiSelectPaintable::Any
    TOTAL_pMultiSelectPaintable::Any
    backgroundColor_pMultiSelectPaintable::Int32
    totalWidth_pMultiSelectPaintable::Int32
    textLine2Y_pMultiSelectPaintable::Int32
    MultiSelectPaintable() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsMultiSelectPaintable(this::MultiSelectPaintable)
    this.rootNameList_pMultiSelectPaintable = AllBinary.newBasicArrayListD()
    this.totalCharArray_pMultiSelectPaintable = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    this.rootNamesString_pMultiSelectPaintable = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.TOTAL_pMultiSelectPaintable = "Total Selected: "
    this.backgroundColor_pMultiSelectPaintable = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREY)
    
    
    nothing
end


function initMultiSelectPaintable(this::MultiSelectPaintable)
        jInitBase(:SelectionHudPaintable, this)
        initFieldsMultiSelectPaintable(this)
        nothing
        nothing
end

function newMultiSelectPaintable()
    initializeJavaClass(MultiSelectPaintable)
    this = MultiSelectPaintable()
    initMultiSelectPaintable(this)
    this
end


function updateMeasurement(this::MultiSelectPaintable, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.updateMeasurement, SelectionHudPaintable, this, graphics)
        local font = AllBinary.getFont(graphics)
        this.totalWidth_pMultiSelectPaintable = AllBinary.stringWidth(font, this.TOTAL_pMultiSelectPaintable)
        this.textLine2Y_pMultiSelectPaintable = (jAdd(this.y, AllBinary.getHeight(font)))
        nothing
end


function update(this::MultiSelectPaintable, list::jOverloadType(:BasicArrayList))
        AllBinary.clear(this)
        local size::Int32 = AllBinary.size(list)
        this.totalCharArray_pMultiSelectPaintable = AllBinary.getCharArray(AllBinary.getPrimitiveLongUtil(this), size)
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(list, index))
            if !AllBinary.contains(this.rootNameList_pMultiSelectPaintable, AllBinary.getRootName(rtsLayer))
                AllBinary.add(this.rootNameList_pMultiSelectPaintable, AllBinary.getRootName(rtsLayer))
            end
            finally
                index -= Int32(1)
            end
            end
        end
        local COMMA_SEP = AllBinary.getInstance(CommonSeps).COMMA_SEP
        local stringBuffer = AllBinary.newStringMaker()
        let
            index = AllBinary.size(this.rootNameList_pMultiSelectPaintable) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rootName = (AllBinary.get(this.rootNameList_pMultiSelectPaintable, index))
            AllBinary.append(stringBuffer, rootName)
            if index != (0 % Int32)
                AllBinary.append(stringBuffer, COMMA_SEP)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        this.rootNamesString_pMultiSelectPaintable = AllBinary.toString(stringBuffer)
        nothing
end


function clear(this::MultiSelectPaintable)
        AllBinary.clear(this.rootNameList_pMultiSelectPaintable)
        nothing
end


function paint(this::MultiSelectPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.setColor(graphics, this.backgroundColor_pMultiSelectPaintable)
        AllBinary.drawRect(graphics, AllBinary.getX(this), this.y, AllBinary.getWidth(this), AllBinary.getHeight(this))
        AllBinary.setColor(graphics, AllBinary.getColor(this))
        AllBinary.drawString(graphics, this.TOTAL_pMultiSelectPaintable, this.textX, this.y, (0 % Int32))
        AllBinary.drawChars(graphics, this.totalCharArray_pMultiSelectPaintable, (0 % Int32), AllBinary.getCurrentTotalDigits(AllBinary.getPrimitiveLongUtil(this)), jAdd(this.textX, this.totalWidth_pMultiSelectPaintable), this.y, (0 % Int32))
        AllBinary.drawString(graphics, this.rootNamesString_pMultiSelectPaintable, this.textX, this.textLine2Y_pMultiSelectPaintable, (0 % Int32))
        nothing
end

