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

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerCompositePaintable <: JObject
    upgradeCost::Any
    downGradeCost::Any
    UPGRADE::Any
    DOWNGRADE::Any
    upgradableRTSLayerHudPaintable::Any
    RTSLayerCompositePaintable() = new()
end


function initFieldsRTSLayerCompositePaintable(this::RTSLayerCompositePaintable)
    this.upgradeCost = nothing
    this.downGradeCost = nothing
    this.UPGRADE = nothing
    this.DOWNGRADE = nothing
    this.upgradableRTSLayerHudPaintable = nothing
    this.upgradeCost = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.downGradeCost = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.UPGRADE = "Up: \$"
    this.DOWNGRADE = "Down: \$-"
    
    nothing
end


function initRTSLayerCompositePaintable(this::RTSLayerCompositePaintable, upgradableRTSLayerHudPaintable)
        initPaintable(this)
        initFieldsRTSLayerCompositePaintable(this)
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable
        nothing
end

function newRTSLayerCompositePaintable(upgradableRTSLayerHudPaintable)
    this = RTSLayerCompositePaintable()
    initRTSLayerCompositePaintable(this, upgradableRTSLayerHudPaintable)
    this
end


function update(this::RTSLayerCompositePaintable, rtsLayer)
        if AllBinary.isUpgradeable(rtsLayer)
            AllBinary.setUpgradeCost(this, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), this.UPGRADE), ((AllBinary.getUpgradeCost(rtsLayer)) % Int32))))
        else
            AllBinary.setUpgradeCost(this, AllBinary.getInstance(StringUtil).EMPTY_STRING)
        end
        if AllBinary.isDowngradeable(rtsLayer)
            AllBinary.setDownGradeCost(this, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), this.DOWNGRADE), ((AllBinary.getDowngradeCost(rtsLayer)) % Int32))))
        else
            AllBinary.setDownGradeCost(this, AllBinary.getInstance(StringUtil).EMPTY_STRING)
        end
        nothing
end


function paint(this::RTSLayerCompositePaintable, graphics)
        AllBinary.drawString(graphics, AllBinary.getDownGradeCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, Int32(0))
        AllBinary.drawString(graphics, AllBinary.getUpgradeCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, Int32(0))
        nothing
end


function setUpgradeCost(this::RTSLayerCompositePaintable, upgradeCost)
        this.upgradeCost = upgradeCost
        nothing
end


function getUpgradeCost(this::RTSLayerCompositePaintable)
        return this.upgradeCost
end


function setDownGradeCost(this::RTSLayerCompositePaintable, downGradeCost)
        this.downGradeCost = downGradeCost
        nothing
end


function getDownGradeCost(this::RTSLayerCompositePaintable)
        return this.downGradeCost
end

