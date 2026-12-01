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
# package org.allbinary.game.layer.building

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingInfoHudPaintable <: JObject
    logUtil::Any
    HEALTH::Any
    productivityHud::Any
    efficiencyHud::Any
    healthHud::Any
    maxHealthHud::Any
    rtsLayer::Any
    currentHealth::Int32
    BuildingInfoHudPaintable() = new()
end

const BuildingInfoHudPaintable_instanceValue = Ref{Any}(nothing)
const BuildingInfoHudPaintable_instanceSet = Ref(false)
function staticGet_instance(::Type{BuildingInfoHudPaintable})
    if !BuildingInfoHudPaintable_instanceSet[]
        BuildingInfoHudPaintable_instanceSet[] = true
        BuildingInfoHudPaintable_instanceValue[] = newBuildingInfoHudPaintable()
    end
    BuildingInfoHudPaintable_instanceValue[]
end
function staticSet_instance(::Type{BuildingInfoHudPaintable}, value)
    BuildingInfoHudPaintable_instanceSet[] = true
    BuildingInfoHudPaintable_instanceValue[] = value
end

function initFieldsBuildingInfoHudPaintable(this::BuildingInfoHudPaintable)
    this.logUtil = nothing
    this.HEALTH = nothing
    this.productivityHud = nothing
    this.efficiencyHud = nothing
    this.healthHud = nothing
    this.maxHealthHud = nothing
    this.rtsLayer = nothing
    this.currentHealth = Int32(0)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.HEALTH = "Health:"
    
    
    
    
    this.rtsLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    this.currentHealth = Int32(0)
    nothing
end


function getInstance(::Type{BuildingInfoHudPaintable})
        return staticGet_instance(BuildingInfoHudPaintable)
end


function initBuildingInfoHudPaintable(this::BuildingInfoHudPaintable)
        initSelectionHudPaintable(this)
        initFieldsBuildingInfoHudPaintable(this)
        local numberStringHudFactory = AllBinary.getInstance(NumberStringHudFactory)
        local productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        local efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        local healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        local maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        try
            local basicHudFactory = AllBinary.getInstance(BasicHudFactory)
            local basicColor = AllBinary.getBasicColorP(this)
            local textX::Int32 = this.textX
            local y::Int32 = this.y
            productivityHud = newBuildingNumberHud("Productivity:", Int32(999), basicHudFactory, basicColor, textX, y, Int32(1), Int32(0), true)
            efficiencyHud = newBuildingNumberHud("Efficiency:", Int32(999), basicHudFactory, basicColor, textX, y, Int32(2), Int32(0), false)
            healthHud = newBuildingNumberHud(this.HEALTH, Int32(99999), basicHudFactory, basicColor, textX, y, Int32(3), Int32(0), true)
            maxHealthHud = newBuildingNumberHud("/ ", Int32(99999), basicHudFactory, basicColor, textX, y, Int32(3), jLength(this.HEALTH) + Int32(1), false)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        end
        this.productivityHud = productivityHud
        this.efficiencyHud = efficiencyHud
        this.healthHud = healthHud
        this.maxHealthHud = maxHealthHud
        nothing
end

function newBuildingInfoHudPaintable()
    this = BuildingInfoHudPaintable()
    initBuildingInfoHudPaintable(this)
    this
end


function updateMeasurement(this::BuildingInfoHudPaintable, graphics)
        local font = AllBinary.getFont(graphics)
        local totalLength::Int32 = jLength(this.HEALTH) + AllBinary.getTotalDigits(AllBinary.getInstance(MathUtil), this.currentHealth)
        AllBinary.setX(this.maxHealthHud, this.textX + AllBinary.defaultStringWidth(MyFontProcessor, font, totalLength))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function setBasicColorP(this::BuildingInfoHudPaintable, basicColor)
        AllBinary.setBasicColorP(this, basicColor)
        AllBinary.setBasicColorP(this.productivityHud, basicColor)
        AllBinary.setBasicColorP(this.efficiencyHud, basicColor)
        AllBinary.setBasicColorP(this.healthHud, basicColor)
        AllBinary.setBasicColorP(this.maxHealthHud, basicColor)
        nothing
end


function paint(this::BuildingInfoHudPaintable, graphics)
        AllBinary.paint(this, graphics)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paint(this.productivityHud, graphics)
        AllBinary.paint(this.efficiencyHud, graphics)
        AllBinary.paint(this.healthHud, graphics)
        AllBinary.paint(this.maxHealthHud, graphics)
        AllBinary.paintXY(AllBinary.getAnimationInterface(this), graphics, this.imageX, this.y)
        nothing
end


function updateSelectionInfo(this::BuildingInfoHudPaintable)
        local buildingLayer = (this.rtsLayer)
        AllBinary.setName(this, AllBinary.getName(buildingLayer))
        AllBinary.setAnimationInterface(this, AllBinary.getVerticleBuildAnimationInterface(buildingLayer))
        AllBinary.set(this.productivityHud, AllBinary.getProductivity(buildingLayer))
        AllBinary.set(this.efficiencyHud, AllBinary.getEfficiency(buildingLayer) ÷ Int32(100))
        this.currentHealth = AllBinary.getHealth(AllBinary.getHealthInterface(buildingLayer))
        AllBinary.set(this.healthHud, this.currentHealth)
        this.myFontProcessor = this.updateMyFontProcessor
        AllBinary.set(this.maxHealthHud, AllBinary.getMaxHealth(AllBinary.getHealthInterface(buildingLayer)))
        nothing
end


function setRtsLayer(this::BuildingInfoHudPaintable, rtsLayer)
        this.rtsLayer = rtsLayer
        nothing
end

# extends NumberStringHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingNumberHud <: JObject
    baseTextX::Int32
    baseY::Int32
    row::Int32
    prefixLength::Int32
    positionBeforeMeasurement::Bool
    BuildingNumberHud() = new()
end


function initFieldsBuildingNumberHud(this::BuildingNumberHud)
    this.baseTextX = Int32(0)
    this.baseY = Int32(0)
    this.row = Int32(0)
    this.prefixLength = Int32(0)
    this.positionBeforeMeasurement = false
        
        
        
        
        
    nothing
end
    

function initBuildingNumberHud(this::BuildingNumberHud, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)
            initSelectionHudPaintable(this, label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, Int32(0), basicColor)
            initFieldsBuildingNumberHud(this)
            this.baseTextX = baseTextX
            this.baseY = baseY
            this.row = row
            this.prefixLength = prefixLength
            this.positionBeforeMeasurement = positionBeforeMeasurement
        nothing
end

function newBuildingNumberHud(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)
    this = BuildingNumberHud()
    initBuildingNumberHud(this, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)
    this
end
    

function updateMeasurement(this::BuildingNumberHud, graphics)
            if !this.positionBeforeMeasurement
                AllBinary.updateMeasurement(this, graphics)
            end
            local font = AllBinary.getFont(graphics)
            this.updateMaxWidth = this.baseTextX + this.prefixLength * AllBinary.getHeight(font)
            this.updateMaxHeight = this.baseY + this.row * AllBinary.getHeight(font)
            if this.positionBeforeMeasurement
                AllBinary.updateMeasurement(this, graphics)
            end
        nothing
end

