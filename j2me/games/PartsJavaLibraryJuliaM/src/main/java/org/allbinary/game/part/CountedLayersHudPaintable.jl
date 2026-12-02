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
# package org.allbinary.game.part
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-interfaces CountedLayersHudPaintable PaintableInterface UpdateMyFontInterface

mutable struct CountedLayersHudPaintable <: JObject
    displayInfoSingleton::Any
    partInterfaceArray::Any
    countedTotalStringColor::Int32
    countedPartsBorder::Int32
    startIndex::Int32
    dropSize::Int32
    myFontProcessor::Any
    height::Int32
    CountedLayersHudPaintable() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, Int32(0))
end

const CountedLayersHudPaintable_XXStringWidthValue = Ref{Any}(nothing)
const CountedLayersHudPaintable_XXStringWidthSet = Ref(false)
function staticGet_XXStringWidth(::Type{CountedLayersHudPaintable})
    if !CountedLayersHudPaintable_XXStringWidthSet[]
        CountedLayersHudPaintable_XXStringWidthSet[] = true
        CountedLayersHudPaintable_XXStringWidthValue[] = (0 % Int32)
    end
    CountedLayersHudPaintable_XXStringWidthValue[]
end
function staticSet_XXStringWidth(::Type{CountedLayersHudPaintable}, value)
    CountedLayersHudPaintable_XXStringWidthSet[] = true
    CountedLayersHudPaintable_XXStringWidthValue[] = value
end

function initFieldsCountedLayersHudPaintable(this::CountedLayersHudPaintable)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    
    
    
    
    
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    nothing
end


function initCountedLayersHudPaintable(this::CountedLayersHudPaintable, partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder)
        initFieldsCountedLayersHudPaintable(this)
        this.partInterfaceArray = partInterfaceArray
        this.startIndex = startIndex
        this.countedTotalStringColor = countedTotalStringColor
        this.countedPartsBorder = countedPartsBorder
        this.dropSize = dropSize
        nothing
end

function newCountedLayersHudPaintable(partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder)
    initializeJavaClass(CountedLayersHudPaintable)
    this = CountedLayersHudPaintable()
    initCountedLayersHudPaintable(this, partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder)
    this
end


function updateMeasurement(this::CountedLayersHudPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.height = AllBinary.getHeight(font)
        if this.dropSize > AllBinary.getHeight(font)
            this.height = this.dropSize
        end
        if staticGet_XXStringWidth(CountedLayersHudPaintable) == (0 % Int32)
            local XXString = "XX"
            staticSet_XXStringWidth(CountedLayersHudPaintable, AllBinary.stringWidth(font, XXString))
        end
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::CountedLayersHudPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local lastWidth::Int32 = AllBinary.getLastWidth(this.displayInfoSingleton)
        local widthEdge::Int32 = lastWidth - this.dropSize
        local size::Int32 = jArrayLength(this.partInterfaceArray)
        local count::Int32 = (0 % Int32)
        local y::Int32 = Int32(0)
        local countedLayerInterfaceFactory = nothing
        local pickedUpLayerInterfaceFactoryInterface = nothing
        local layerInterface = nothing
        local charArray = nothing
        let
            local index::Int32 = this.startIndex
            while index < size
            try
            countedLayerInterfaceFactory = (this.partInterfaceArray[index + 1])
            if AllBinary.getTotal(countedLayerInterfaceFactory) > (0 % Int32)
                pickedUpLayerInterfaceFactoryInterface = AllBinary.getCountedPickedUpLayerInterfaceFactory(countedLayerInterfaceFactory)
                layerInterface = AllBinary.getIconLayer(pickedUpLayerInterfaceFactoryInterface)
                y = (40 % Int32) + (count * this.height)
                AllBinary.setPosition(layerInterface, widthEdge, y, AllBinary.getZP(layerInterface))
                AllBinary.paint(layerInterface, graphics)
                AllBinary.setColor(graphics, this.countedTotalStringColor)
                AllBinary.paint(countedLayerInterfaceFactory, graphics)
                charArray = AllBinary.getTotalString(countedLayerInterfaceFactory)
                AllBinary.drawChars(graphics, charArray, (0 % Int32), jArrayLength(charArray), widthEdge - AllBinary.getXOffset(countedLayerInterfaceFactory), y, (0 % Int32))
                count += Int32(1)
            end
            finally
                index += Int32(1)
            end
            end
        end
        if count > (0 % Int32)
            AllBinary.setColor(graphics, this.countedPartsBorder)
            AllBinary.drawRect(graphics, lastWidth - (staticGet_XXStringWidth(CountedLayersHudPaintable) + this.dropSize), (40 % Int32), staticGet_XXStringWidth(CountedLayersHudPaintable) + this.dropSize, (count * this.height) + (3 % Int32))
        end
        nothing
end


function paintThreed(this::CountedLayersHudPaintable, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

