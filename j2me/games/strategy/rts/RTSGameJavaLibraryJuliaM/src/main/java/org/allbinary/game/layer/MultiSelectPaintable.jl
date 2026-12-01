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

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultiSelectPaintable <: JObject
    rootNameList::Any
    totalCharArray::Any
    rootNamesString::Any
    TOTAL::Any
    backgroundColor::Int32
    totalWidth::Int32
    textLine2Y::Int32
    MultiSelectPaintable() = new()
end


function initFieldsMultiSelectPaintable(this::MultiSelectPaintable)
    this.rootNameList = nothing
    this.totalCharArray = nothing
    this.rootNamesString = nothing
    this.TOTAL = nothing
    this.backgroundColor = Int32(0)
    this.totalWidth = Int32(0)
    this.textLine2Y = Int32(0)
    this.rootNameList = newBasicArrayListD()
    this.totalCharArray = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    this.rootNamesString = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.TOTAL = "Total Selected: "
    this.backgroundColor = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREY)
    this.totalWidth = Int32(0)
    this.textLine2Y = Int32(0)
    nothing
end


function initMultiSelectPaintable(this::MultiSelectPaintable)
        initSelectionHudPaintable(this)
        initFieldsMultiSelectPaintable(this)
        nothing
        nothing
end

function newMultiSelectPaintable()
    this = MultiSelectPaintable()
    initMultiSelectPaintable(this)
    this
end


function updateMeasurement(this::MultiSelectPaintable, graphics)
        AllBinary.updateMeasurement(this, graphics)
        local font = AllBinary.getFont(graphics)
        this.totalWidth = AllBinary.stringWidth(font, this.TOTAL)
        this.textLine2Y = (this.y + AllBinary.getHeight(font))
        nothing
end


function update(this::MultiSelectPaintable, list)
        AllBinary.clear(this)
        local size::Int32 = AllBinary.size(list)
        this.totalCharArray = AllBinary.getCharArray(AllBinary.getPrimitiveLongUtil(this), size)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(list, index))
            if !AllBinary.contains(this.rootNameList, AllBinary.getRootName(rtsLayer))
                AllBinary.add(this.rootNameList, AllBinary.getRootName(rtsLayer))
            end
            finally
                index -= Int32(1)
            end
            end
        end
        local COMMA_SEP = AllBinary.getInstance(CommonSeps).COMMA_SEP
        local stringBuffer = newStringMaker()
        let
            index = AllBinary.size(this.rootNameList) - Int32(1)
            while index >= Int32(0)
            try
            local rootName = (AllBinary.get(this.rootNameList, index))
            AllBinary.append(stringBuffer, rootName)
            if index != Int32(0)
                AllBinary.append(stringBuffer, COMMA_SEP)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        this.rootNamesString = AllBinary.toString(stringBuffer)
        nothing
end


function clear(this::MultiSelectPaintable)
        AllBinary.clear(this.rootNameList)
        nothing
end


function paint(this::MultiSelectPaintable, graphics)
        AllBinary.setColor(graphics, this.backgroundColor)
        AllBinary.drawRect(graphics, AllBinary.getX(this), this.y, AllBinary.getWidth(this), AllBinary.getHeight(this))
        AllBinary.setColor(graphics, AllBinary.getColor(this))
        AllBinary.drawString(graphics, this.TOTAL, this.textX, this.y, Int32(0))
        AllBinary.drawChars(graphics, this.totalCharArray, Int32(0), AllBinary.getCurrentTotalDigits(AllBinary.getPrimitiveLongUtil(this)), this.textX + this.totalWidth, this.y, Int32(0))
        AllBinary.drawString(graphics, this.rootNamesString, this.textX, this.textLine2Y, Int32(0))
        nothing
end

