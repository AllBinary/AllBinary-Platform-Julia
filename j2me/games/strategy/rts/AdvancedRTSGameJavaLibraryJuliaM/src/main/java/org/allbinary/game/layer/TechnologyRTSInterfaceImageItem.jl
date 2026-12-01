#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

# extends ABCustomImageItem: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TechnologyRTSInterfaceImageItem <: JObject
    rtsInterface::Any
    primitiveLongUtil::Any
    LEVEL::Any
    COST::Any
    DOLLAR::Any
    myFontProcessor::Any
    costString::Any
    costLength::Int32
    levelString::Any
    levelLength::Int32
    adjustedCostLabelY::Int32
    adjustedCostX::Int32
    adjustedCostY::Int32
    adjustedLevelX::Int32
    adjustedLevelY::Int32
    TechnologyRTSInterfaceImageItem() = new()
end


function initFieldsTechnologyRTSInterfaceImageItem(this::TechnologyRTSInterfaceImageItem)
    this.rtsInterface = nothing
    this.primitiveLongUtil = nothing
    this.LEVEL = nothing
    this.COST = nothing
    this.DOLLAR = nothing
    this.myFontProcessor = nothing
    this.costString = nothing
    this.costLength = Int32(0)
    this.levelString = nothing
    this.levelLength = Int32(0)
    this.adjustedCostLabelY = Int32(0)
    this.adjustedCostX = Int32(0)
    this.adjustedCostY = Int32(0)
    this.adjustedLevelX = Int32(0)
    this.adjustedLevelY = Int32(0)
    
    this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, Int32(10000))
    this.LEVEL = "Level"
    this.COST = "Cost"
    this.DOLLAR = "\$"
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.costString = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
    this.costLength = Int32(0)
    this.levelString = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
    this.levelLength = Int32(0)
    this.adjustedCostLabelY = Int32(0)
    this.adjustedCostX = Int32(0)
    this.adjustedCostY = Int32(0)
    this.adjustedLevelX = Int32(0)
    this.adjustedLevelY = Int32(0)
    nothing
end


function initTechnologyRTSInterfaceImageItem(this::TechnologyRTSInterfaceImageItem, label, img, layout, altText, basicColor, rtsInterface)
        initABCustomImageItem(this, label, img, layout, altText, basicColor, Int32(0))
        initFieldsTechnologyRTSInterfaceImageItem(this)
        this.rtsInterface = rtsInterface
        AllBinary.update(this)
        nothing
end

function newTechnologyRTSInterfaceImageItem(label, img, layout, altText, basicColor, rtsInterface)
    this = TechnologyRTSInterfaceImageItem()
    initTechnologyRTSInterfaceImageItem(this, label, img, layout, altText, basicColor, rtsInterface)
    this
end


function updateMeasurement(this::TechnologyRTSInterfaceImageItem, graphics)
        local font = AllBinary.getFont(graphics)
        local fontHeight::Int32 = AllBinary.getHeight(font)
        local imageHeight::Int32 = Int32(0)
        local image = AllBinary.getImage(this)
        if image !== staticGet_NULL_IMAGE(NullImage)
            imageHeight = AllBinary.getHeight(image)
        end
        this.adjustedCostLabelY = -this.yOffset + imageHeight - (Int32(3) * fontHeight)
        this.adjustedCostY = -this.yOffset + imageHeight - (Int32(2) * fontHeight)
        this.adjustedCostX = Int32(2) + (jLength(this.DOLLAR) * (fontHeight - Int32(1)))
        this.adjustedLevelY = -this.yOffset + imageHeight - fontHeight
        this.adjustedLevelX = Int32(2) + (jLength(this.LEVEL) * (fontHeight - Int32(1)))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function getRtsInterface(this::TechnologyRTSInterfaceImageItem)
        return this.rtsInterface
end


function update(this::TechnologyRTSInterfaceImageItem)
        this.costString = AllBinary.getCharArray(this.primitiveLongUtil, AllBinary.getUpgradeCost(AllBinary.getRtsInterface(this)))
        this.levelString = AllBinary.getCharArray(this.primitiveLongUtil, AllBinary.getLevel(AllBinary.getRtsInterface(this)))
        nothing
end


function paintXY(this::TechnologyRTSInterfaceImageItem, graphics, x, y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paintXY(this, graphics, x, y)
        local xa::Int32 = x + Int32(2)
        AllBinary.drawString(graphics, this.COST, xa, y + this.adjustedCostLabelY, Int32(0))
        AllBinary.drawString(graphics, this.DOLLAR, xa, y + this.adjustedCostY, Int32(0))
        AllBinary.drawChars(graphics, this.costString, Int32(0), this.costLength, x + this.adjustedCostX, y + this.adjustedCostY, Int32(0))
        AllBinary.drawString(graphics, this.LEVEL, xa, y + this.adjustedLevelY, Int32(0))
        AllBinary.drawChars(graphics, this.levelString, Int32(0), this.levelLength, x + this.adjustedLevelX, y + this.adjustedLevelY, Int32(0))
        nothing
end

