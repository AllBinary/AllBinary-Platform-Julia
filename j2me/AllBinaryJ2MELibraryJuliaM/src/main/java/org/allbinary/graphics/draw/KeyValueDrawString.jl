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
# package org.allbinary.graphics.draw
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.logic.string.StringUtil
# java-interfaces KeyValueDrawString UpdateMyFontInterface

mutable struct KeyValueDrawString <: JObject
    myFontProcessor::Any
    LABEL::Any
    labelX::Int32
    valueX::Int32
    value::Any
    KeyValueDrawString() = new(nothing, nothing, Int32(0), Int32(0), nothing)
end


function initFieldsKeyValueDrawString(this::KeyValueDrawString)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    
    
    this.value = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initKeyValueDrawString(this::KeyValueDrawString, label, x)
        initFieldsKeyValueDrawString(this)
        this.LABEL = label
        this.labelX = x
        nothing
end

function newKeyValueDrawString(label, x)
    initializeJavaClass(KeyValueDrawString)
    this = KeyValueDrawString()
    initKeyValueDrawString(this, label, x)
    this
end


function updateMeasurement(this::KeyValueDrawString, graphics::jOverloadType(:Graphics))
        local labelWidth::Int32 = AllBinary.stringWidth(AllBinary.getFont(graphics), this.LABEL) - jLength(this.LABEL)
        this.valueX = labelWidth + this.labelX
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::KeyValueDrawString, graphics::jOverloadType(:Graphics), y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.drawString(graphics, this.LABEL, this.labelX, y, (0 % Int32))
        AllBinary.drawString(graphics, this.value, this.valueX, y, (0 % Int32))
        nothing
end


function update(this::KeyValueDrawString, value)
        this.value = value
        nothing
end

