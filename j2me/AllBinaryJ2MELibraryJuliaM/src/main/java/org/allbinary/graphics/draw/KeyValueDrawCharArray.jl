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
# java-import org.allbinary.logic.java.character.CharArrayFactory
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-interfaces KeyValueDrawCharArray UpdateMyFontInterface

mutable struct KeyValueDrawCharArray <: JObject
    myFontProcessor::Any
    LABEL::Any
    labelX::Int32
    valueX::Int32
    value::Any
    len::Int32
    KeyValueDrawCharArray() = new(nothing, nothing, Int32(0), Int32(0), nothing, Int32(0))
end


function initFieldsKeyValueDrawCharArray(this::KeyValueDrawCharArray)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    
    
    this.value = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
    
    nothing
end


function initKeyValueDrawCharArray(this::KeyValueDrawCharArray, label, x)
        initFieldsKeyValueDrawCharArray(this)
        this.LABEL = label
        this.labelX = x
        nothing
end

function newKeyValueDrawCharArray(label, x)
    initializeJavaClass(KeyValueDrawCharArray)
    this = KeyValueDrawCharArray()
    initKeyValueDrawCharArray(this, label, x)
    this
end


function updateMeasurement(this::KeyValueDrawCharArray, graphics::jOverloadType(:Graphics))
        local labelWidth::Int32 = AllBinary.stringWidth(AllBinary.getFont(graphics), this.LABEL) - jLength(this.LABEL)
        this.valueX = labelWidth + this.labelX
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::KeyValueDrawCharArray, graphics::jOverloadType(:Graphics), y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.drawString(graphics, this.LABEL, this.labelX, y, (0 % Int32))
        AllBinary.drawChars(graphics, this.value, (0 % Int32), this.len, this.valueX, y, (0 % Int32))
        nothing
end


function update(this::KeyValueDrawCharArray, value, len)
        this.value = value
        this.len = len
        nothing
end

