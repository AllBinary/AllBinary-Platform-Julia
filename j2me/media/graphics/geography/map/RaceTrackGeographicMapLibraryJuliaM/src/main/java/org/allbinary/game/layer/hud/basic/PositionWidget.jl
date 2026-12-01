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

#super.paint(graphics, positionString, currentPostString, offset2, offset);
# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PositionWidget <: JObject
    position::Int32
    positionString::Any
    PositionWidget() = new()
end


function initFieldsPositionWidget(this::PositionWidget)
    this.position = Int32(0)
    this.positionString = nothing
    this.position = Int32(0)
    this.positionString = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initPositionWidget(this::PositionWidget, position, location, direction, basicColor)
        initBasicHud(this, location, direction, Int32(2), basicColor)
        initFieldsPositionWidget(this)
        this.updateMaxHeight = Int32(10)
        this.updateMaxWidth = Int32(40)
        nothing
end

function newPositionWidget(position, location, direction, basicColor)
    this = PositionWidget()
    initPositionWidget(this, position, location, direction, basicColor)
    this
end


function get(this::PositionWidget)
        return this.position
end


function set(this::PositionWidget, position)
        this.position = position
        this.positionString = AllBinary.toString(PositionWidget, AllBinary.get(this))
        nothing
end


function paint(this::PositionWidget, graphics)
        AllBinary.paintString(this, graphics, this.positionString)
        nothing
end


function toString(::Type{PositionWidget}, position)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, jstr(position))
        if position == Int32(1)
            AllBinary.append(stringBuffer, "st")
        elseif position == Int32(2)
            AllBinary.append(stringBuffer, "nd")
        elseif position == Int32(3)
            AllBinary.append(stringBuffer, "rd")
        else
            AllBinary.append(stringBuffer, "th")
        end
        return AllBinary.toString(stringBuffer)
end

