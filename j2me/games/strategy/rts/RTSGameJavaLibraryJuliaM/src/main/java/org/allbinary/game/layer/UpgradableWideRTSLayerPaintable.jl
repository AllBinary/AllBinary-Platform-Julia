#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

# extends RTSLayerCompositePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpgradableWideRTSLayerPaintable <: JObject
    cost::Any
    UpgradableWideRTSLayerPaintable() = new()
end


function initFieldsUpgradableWideRTSLayerPaintable(this::UpgradableWideRTSLayerPaintable)
    this.cost = nothing
    this.cost = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initUpgradableWideRTSLayerPaintable(this::UpgradableWideRTSLayerPaintable, upgradableRTSLayerHudPaintable)
        initRTSLayerCompositePaintable(this, upgradableRTSLayerHudPaintable)
        initFieldsUpgradableWideRTSLayerPaintable(this)
        nothing
end

function newUpgradableWideRTSLayerPaintable(upgradableRTSLayerHudPaintable)
    this = UpgradableWideRTSLayerPaintable()
    initUpgradableWideRTSLayerPaintable(this, upgradableRTSLayerHudPaintable)
    this
end


function update(this::UpgradableWideRTSLayerPaintable, rtsLayer)
        AllBinary.update(this, rtsLayer)
        AllBinary.setCost(this, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getUpgradeCost(this)), AllBinary.getInstance(CommonSeps).SPACE), AllBinary.getDownGradeCost(this))))
        nothing
end


function paint(this::UpgradableWideRTSLayerPaintable, graphics)
        AllBinary.drawString(graphics, AllBinary.getCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, Int32(0))
        nothing
end


function setCost(this::UpgradableWideRTSLayerPaintable, cost)
        this.cost = cost
        nothing
end


function getCost(this::UpgradableWideRTSLayerPaintable)
        return this.cost
end

