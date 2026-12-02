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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButton <: JObject
    logUtil::Any
    commonStrings::Any
    touchButtonInput::Any
    animationInterface::Any
    hintAnimationInterface::Any
    rawRectangle::Any
    xBorder::Int32
    yBorder::Int32
    rectangleP::Any
    cellPositionP::Any
    animationX::Int32
    animationY::Int32
    hintAnimationY::Int32
    TouchButton() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsTouchButton(this::TouchButton)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    
    
    this.rectangleP = staticGet_SINGLETON(RectangleFactory)
    
    
    
    
    nothing
end


function createButton(::Type{TouchButton}, touchButtonInput::jOverloadType(:TouchButtonInput), touchButtonResource::jOverloadType(:TouchButtonResource), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
        return AllBinary.newTouchButton(touchButtonInput, AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), touchButtonResource.RESOURCE), (0 % Int32)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), touchButtonResource.HINT), (0 % Int32)), rawRectangle, cellPosition, xBorder, yBorder)
end


function initTouchButton(this::TouchButton, touchButtonInput::jOverloadType(:TouchButtonInput), animationInterface::jOverloadType(:Animation), hintAnimationInterface::jOverloadType(:Animation), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
        jInitBase(:Paintable, this)
        initFieldsTouchButton(this)
        this.touchButtonInput = touchButtonInput
        this.animationInterface = animationInterface
        this.hintAnimationInterface = hintAnimationInterface
        this.rawRectangle = rawRectangle
        this.cellPositionP = cellPosition
        this.xBorder = xBorder
        this.yBorder = yBorder
        AllBinary.updateRectangle(this)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Created: "), AllBinary.toString(this))), this, this.commonStrings.CONSTRUCTOR)
        nothing
end

function newTouchButton(touchButtonInput::jOverloadType(:TouchButtonInput), animationInterface::jOverloadType(:Animation), hintAnimationInterface::jOverloadType(:Animation), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
    initializeJavaClass(TouchButton)
    this = TouchButton()
    initTouchButton(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder)
    this
end


function paintHint(this::TouchButton, graphics::jOverloadType(:Graphics))
        AllBinary.paintXY(this.hintAnimationInterface, graphics, this.animationX, this.hintAnimationY)
        nothing
end


function paint(this::TouchButton, graphics::jOverloadType(:Graphics))
        AllBinary.paintXY(this.animationInterface, graphics, this.animationX, this.animationY)
        nothing
end


function updateRectangle(this::TouchButton)
        try
            local pointFactory = AllBinary.getInstance(PointFactory)
            local x::Int32 = AllBinary.getWidth(this.rawRectangle) * AllBinary.getColumn(this.cellPositionP)
            local y::Int32 = AllBinary.getHeight(this.rawRectangle) * AllBinary.getRow(this.cellPositionP)
            this.rectangleP = AllBinary.newRectangle(AllBinary.createXY(pointFactory, x + this.xBorder, y + this.yBorder), AllBinary.getWidth(this.rawRectangle), AllBinary.getHeight(this.rawRectangle))
            local point = AllBinary.getPoint(this.rectangleP)
            this.animationX = AllBinary.getX(point)
            this.animationY = AllBinary.getY(point)
            this.hintAnimationY = this.animationY - (32 % Int32)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "updateRectangle", e)
        end
        nothing
end


function getCellPosition(this::TouchButton)
        return this.cellPositionP
end


function getRectangle(this::TouchButton)
        return this.rectangleP
end


function getTouchButtonInput(this::TouchButton)
        return this.touchButtonInput
end


function toString(this::TouchButton)
        local stringBuffer = AllBinary.newStringMaker()
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.append(stringBuffer, "TouchButton: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, AllBinary.getRectangle(this)))
        AllBinary.append(stringBuffer, " CellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.cellPositionP))
        AllBinary.append(stringBuffer, " xBorder: ")
        AllBinary.appendint(stringBuffer, this.xBorder)
        AllBinary.append(stringBuffer, " yBorder: ")
        AllBinary.appendint(stringBuffer, this.yBorder)
        return AllBinary.toString(stringBuffer)
end

