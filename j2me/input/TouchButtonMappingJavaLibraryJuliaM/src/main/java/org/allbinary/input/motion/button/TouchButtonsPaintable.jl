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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.util.BasicArrayList

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonsPaintable <: JObject
    foregroundBasicColor::Any
    foregroundColor::Int32
    basicSetColorUtil::Any
    touchButtonFactory::Any
    TouchButtonsPaintable() = new(nothing, Int32(0), nothing, nothing)
end


function initFieldsTouchButtonsPaintable(this::TouchButtonsPaintable)
    
    
    this.basicSetColorUtil = AllBinary.getInstance(BasicColorSetUtil)
    this.touchButtonFactory = AllBinary.getInstance(TouchButtonFactory)
    nothing
end


function initTouchButtonsPaintable(this::TouchButtonsPaintable, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Paintable, this)
        initFieldsTouchButtonsPaintable(this)
        this.foregroundBasicColor = basicColor
        this.foregroundColor = AllBinary.intValue(basicColor)
        nothing
end

function newTouchButtonsPaintable(basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(TouchButtonsPaintable)
    this = TouchButtonsPaintable()
    initTouchButtonsPaintable(this, basicColor)
    this
end


function paint(this::TouchButtonsPaintable, graphics::jOverloadType(:Graphics))
        local list = AllBinary.getList(this.touchButtonFactory)
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, this.foregroundBasicColor, this.foregroundColor)
        local touchButton = nothing
        let
            local index::Int32 = AllBinary.size(list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            touchButton = (list.objectArray[index + 1])
            AllBinary.paint(touchButton, graphics)
            finally
            end
            end
        end
        let
            index = AllBinary.size(list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            touchButton = (list.objectArray[index + 1])
            AllBinary.paintHint(touchButton, graphics)
            finally
            end
            end
        end
        nothing
end

