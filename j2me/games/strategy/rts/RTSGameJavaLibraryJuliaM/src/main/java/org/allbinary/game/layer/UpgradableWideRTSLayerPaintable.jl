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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil

# extends RTSLayerCompositePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpgradableWideRTSLayerPaintable <: JObject
    cost_pUpgradableWideRTSLayerPaintable::Any
    UpgradableWideRTSLayerPaintable() = new(nothing)
end


function initFieldsUpgradableWideRTSLayerPaintable(this::UpgradableWideRTSLayerPaintable)
    this.cost_pUpgradableWideRTSLayerPaintable = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initUpgradableWideRTSLayerPaintable(this::UpgradableWideRTSLayerPaintable, upgradableRTSLayerHudPaintable::jOverloadType(:UpgradableRTSLayerHudPaintable))
        jInitBase(:RTSLayerCompositePaintable, this, upgradableRTSLayerHudPaintable)
        initFieldsUpgradableWideRTSLayerPaintable(this)
        nothing
end

function newUpgradableWideRTSLayerPaintable(upgradableRTSLayerHudPaintable::jOverloadType(:UpgradableRTSLayerHudPaintable))
    initializeJavaClass(UpgradableWideRTSLayerPaintable)
    this = UpgradableWideRTSLayerPaintable()
    initUpgradableWideRTSLayerPaintable(this, upgradableRTSLayerHudPaintable)
    this
end


function update(this::UpgradableWideRTSLayerPaintable, rtsLayer::jOverloadType(:RTSLayer))
        jSuperInvoke(AllBinary.update, RTSLayerCompositePaintable, this, rtsLayer)
        AllBinary.setCost(this, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getUpgradeCost(this)), AllBinary.getInstance(CommonSeps).SPACE), AllBinary.getDownGradeCost(this))))
        nothing
end


function paint(this::UpgradableWideRTSLayerPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.drawString(graphics, AllBinary.getCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, (0 % Int32))
        nothing
end


function setCost(this::UpgradableWideRTSLayerPaintable, cost)
        this.cost_pUpgradableWideRTSLayerPaintable = cost
        nothing
end


function getCost(this::UpgradableWideRTSLayerPaintable)
        return this.cost_pUpgradableWideRTSLayerPaintable
end

