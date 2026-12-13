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
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.string.StringMaker

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerCompositePaintable <: JObject
    upgradeCost_pRTSLayerCompositePaintable::Any
    downGradeCost_pRTSLayerCompositePaintable::Any
    UPGRADE_pRTSLayerCompositePaintable::Any
    DOWNGRADE_pRTSLayerCompositePaintable::Any
    upgradableRTSLayerHudPaintable::Any
    RTSLayerCompositePaintable() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsRTSLayerCompositePaintable(this::RTSLayerCompositePaintable)
    this.upgradeCost_pRTSLayerCompositePaintable = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.downGradeCost_pRTSLayerCompositePaintable = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.UPGRADE_pRTSLayerCompositePaintable = "Up: \$"
    this.DOWNGRADE_pRTSLayerCompositePaintable = "Down: \$-"
    
    nothing
end


function initRTSLayerCompositePaintable(this::RTSLayerCompositePaintable, upgradableRTSLayerHudPaintable::jOverloadType(:UpgradableRTSLayerHudPaintable))
        jInitBase(:Paintable, this)
        initFieldsRTSLayerCompositePaintable(this)
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable
        nothing
end

function newRTSLayerCompositePaintable(upgradableRTSLayerHudPaintable::jOverloadType(:UpgradableRTSLayerHudPaintable))
    initializeJavaClass(RTSLayerCompositePaintable)
    this = RTSLayerCompositePaintable()
    initRTSLayerCompositePaintable(this, upgradableRTSLayerHudPaintable)
    this
end


function update(this::RTSLayerCompositePaintable, rtsLayer::jOverloadType(:RTSLayer))
        if AllBinary.isUpgradeable(rtsLayer)
            AllBinary.setUpgradeCost(this, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.UPGRADE_pRTSLayerCompositePaintable), jNarrow(Int32, AllBinary.getUpgradeCost(rtsLayer)))))
        else
            AllBinary.setUpgradeCost(this, AllBinary.getInstance(StringUtil).EMPTY_STRING)
        end
        if AllBinary.isDowngradeable(rtsLayer)
            AllBinary.setDownGradeCost(this, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.DOWNGRADE_pRTSLayerCompositePaintable), jNarrow(Int32, AllBinary.getDowngradeCost(rtsLayer)))))
        else
            AllBinary.setDownGradeCost(this, AllBinary.getInstance(StringUtil).EMPTY_STRING)
        end
        nothing
end


function paint(this::RTSLayerCompositePaintable, graphics::jOverloadType(:Graphics))
        AllBinary.drawString(graphics, AllBinary.getDownGradeCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, (0 % Int32))
        AllBinary.drawString(graphics, AllBinary.getUpgradeCost(this), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, (0 % Int32))
        nothing
end


function setUpgradeCost(this::RTSLayerCompositePaintable, upgradeCost)
        this.upgradeCost_pRTSLayerCompositePaintable = upgradeCost
        nothing
end


function getUpgradeCost(this::RTSLayerCompositePaintable)
        return this.upgradeCost_pRTSLayerCompositePaintable
end


function setDownGradeCost(this::RTSLayerCompositePaintable, downGradeCost)
        this.downGradeCost_pRTSLayerCompositePaintable = downGradeCost
        nothing
end


function getDownGradeCost(this::RTSLayerCompositePaintable)
        return this.downGradeCost_pRTSLayerCompositePaintable
end

