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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.util.BasicArrayList

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathAnimation <: JObject
    logUtil::Any
    linePathAnimation_pPathAnimation::Any
    pathFindingLayer_pPathAnimation::Any
    allBinaryGameLayerManagerP::Any
    startColor_pPathAnimation::Any
    middleColor_pPathAnimation::Any
    endColor_pPathAnimation::Any
    PathAnimation() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsPathAnimation(this::PathAnimation)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    this.allBinaryGameLayerManagerP = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    this.startColor_pPathAnimation = AllBinary.getInstance(BasicColorFactory).RED
    this.middleColor_pPathAnimation = AllBinary.getInstance(BasicColorFactory).BLUE
    this.endColor_pPathAnimation = AllBinary.getInstance(BasicColorFactory).GREEN
    nothing
end


function initPathAnimation(this::PathAnimation, pathFindingLayer::jOverloadType(:PathFindingLayerInterface), linePathAnimation::jOverloadType(:LinePathAnimation))
        jInitBase(:Animation, this)
        initFieldsPathAnimation(this)
        this.pathFindingLayer_pPathAnimation = pathFindingLayer
        this.linePathAnimation_pPathAnimation = linePathAnimation
        nothing
end

function newPathAnimation(pathFindingLayer::jOverloadType(:PathFindingLayerInterface), linePathAnimation::jOverloadType(:LinePathAnimation))
    initializeJavaClass(PathAnimation)
    this = PathAnimation()
    initPathAnimation(this, pathFindingLayer, linePathAnimation)
    this
end


function setAllBinaryGameLayerManager(this::PathAnimation, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager
        nothing
end


function nextFrame(this::PathAnimation)
        nothing
        nothing
end


function paintXY(this::PathAnimation, graphics::jOverloadType(:Graphics), x, y)
        try
            local waypointBehaviorBase = AllBinary.getWaypointBehavior(this.pathFindingLayer_pPathAnimation)
            if waypointBehaviorBase !== nothing
                local geographicMapCellHistory = AllBinary.getCurrentGeographicMapCellHistory(waypointBehaviorBase)
                local list = AllBinary.getTracked(geographicMapCellHistory)
                local size::Int32 = AllBinary.size(list)
                if size > (0 % Int32)
                    local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
                    local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
                    local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
                    local geographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    local nextPoint = nothing
                    local point = nothing
                    local start::Int32 = size - (2 % Int32)
                    let
                        local index::Int32 = (0 % Int32)
                        while index < size - (1 % Int32)
                        try
                        if index == start
                            AllBinary.setBasicColorP(this, this.startColor_pPathAnimation)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        elseif AllBinary.isVisited(geographicMapCellHistory, geographicMapCellPosition)
                            AllBinary.setBasicColorP(this, this.endColor_pPathAnimation)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        else
                            AllBinary.setBasicColorP(this, this.middleColor_pPathAnimation)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        end
                        geographicMapCellPosition = (AllBinary.get(list, index))
                        point = AllBinary.getMidPoint(geographicMapCellPosition)
                        geographicMapCellPosition = (AllBinary.get(list, index + (1 % Int32)))
                        nextPoint = AllBinary.getMidPoint(geographicMapCellPosition)
                        AllBinary.paint(this.linePathAnimation_pPathAnimation, graphics, point, nextPoint, tiledLayer)
                        finally
                            index += Int32(1)
                        end
                        end
                    end
                end
            end
        catch e
            AllBinary.putF(this.logUtil, "Cleared Target", this, AllBinary.getInstance(CanvasStrings).PAINT)
        end
        nothing
end

