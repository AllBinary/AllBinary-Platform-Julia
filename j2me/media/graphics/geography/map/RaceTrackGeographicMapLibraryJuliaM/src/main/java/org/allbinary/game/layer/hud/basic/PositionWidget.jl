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
# package org.allbinary.game.layer.hud.basic
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.graphics.color.BasicColor

#super.paint(graphics, positionString, currentPostString, offset2, offset);
# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PositionWidget <: JObject
    position_pPositionWidget::Int32
    positionString_pPositionWidget::Any
    PositionWidget() = new(Int32(0), nothing)
end


function initFieldsPositionWidget(this::PositionWidget)
    
    this.positionString_pPositionWidget = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initPositionWidget(this::PositionWidget, position, location, direction, basicColor::jOverloadType(:BasicColor))
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), basicColor)
        initFieldsPositionWidget(this)
        this.updateMaxHeight = (10 % Int32)
        this.updateMaxWidth = (40 % Int32)
        nothing
end

function newPositionWidget(position, location, direction, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(PositionWidget)
    this = PositionWidget()
    initPositionWidget(this, position, location, direction, basicColor)
    this
end


function get(this::PositionWidget)
        return this.position_pPositionWidget
end


function set(this::PositionWidget, position)
        this.position_pPositionWidget = position
        this.positionString_pPositionWidget = AllBinary.toString(PositionWidget, AllBinary.get(this))
        nothing
end


function paint(this::PositionWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintString, BasicHud, this, graphics, this.positionString_pPositionWidget)
        nothing
end


function toString(::Type{PositionWidget}, position)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, jstr(position))
        if position == (1 % Int32)
            AllBinary.append(stringBuffer, "st")
        elseif position == (2 % Int32)
            AllBinary.append(stringBuffer, "nd")
        elseif position == (3 % Int32)
            AllBinary.append(stringBuffer, "rd")
        else
            AllBinary.append(stringBuffer, "th")
        end
        return AllBinary.toString(stringBuffer)
end

