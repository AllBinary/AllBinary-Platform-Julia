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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle

# extends TouchButton: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FullTouchButton <: JObject
    FullTouchButton() = new()
end


function initFieldsFullTouchButton(this::FullTouchButton)
    nothing
end


function createButton(::Type{FullTouchButton}, touchButtonInput::jOverloadType(:TouchButtonInput), touchButtonResource::jOverloadType(:TouchButtonResource), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
        return AllBinary.newFullTouchButton(touchButtonInput, AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), touchButtonResource.RESOURCE), (0 % Int32)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), touchButtonResource.HINT), (0 % Int32)), rawRectangle, cellPosition, xBorder, yBorder)
end


function initFullTouchButton(this::FullTouchButton, touchButtonInput::jOverloadType(:TouchButtonInput), animationInterface::jOverloadType(:Animation), hintAnimationInterface::jOverloadType(:Animation), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
        jInitBase(:TouchButton, this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder)
        nothing
end

function newFullTouchButton(touchButtonInput::jOverloadType(:TouchButtonInput), animationInterface::jOverloadType(:Animation), hintAnimationInterface::jOverloadType(:Animation), rawRectangle::jOverloadType(:Rectangle), cellPosition::jOverloadType(:CellPosition), xBorder, yBorder)
    initializeJavaClass(FullTouchButton)
    this = FullTouchButton()
    initFullTouchButton(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder)
    this
end


function updateRectangle(this::FullTouchButton)
        try
            local pointFactory = AllBinary.getInstance(PointFactory)
            local x::Int32 = AllBinary.getWidth(this.rawRectangle) * AllBinary.getColumn(this.cellPositionP)
            local y::Int32 = AllBinary.getHeight(this.rawRectangle) * AllBinary.getRow(this.cellPositionP)
            this.rectangleP = AllBinary.newRectangle(AllBinary.createXY(pointFactory, x, y), jAdd(AllBinary.getWidth(this.rawRectangle), ((2 % Int32) * this.xBorder)), jAdd(AllBinary.getHeight(this.rawRectangle), ((2 % Int32) * this.yBorder)))
            local point = AllBinary.getPoint(this.rectangleP)
            this.animationX = jAdd(AllBinary.getX(point), this.xBorder)
            this.animationY = jAdd(AllBinary.getY(point), this.yBorder)
            this.hintAnimationY = this.animationY - AllBinary.getHeight(this.rectangleP) >> (1 % Int32)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "updateRectangle", e)
        end
        nothing
end

