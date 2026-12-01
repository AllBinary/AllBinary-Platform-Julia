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

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathAnimation <: JObject
    logUtil::Any
    linePathAnimation::Any
    pathFindingLayer::Any
    allBinaryGameLayerManagerP::Any
    startColor::Any
    middleColor::Any
    endColor::Any
    PathAnimation() = new()
end


function initFieldsPathAnimation(this::PathAnimation)
    this.logUtil = nothing
    this.linePathAnimation = nothing
    this.pathFindingLayer = nothing
    this.allBinaryGameLayerManagerP = nothing
    this.startColor = nothing
    this.middleColor = nothing
    this.endColor = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    this.allBinaryGameLayerManagerP = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    this.startColor = AllBinary.getInstance(BasicColorFactory).RED
    this.middleColor = AllBinary.getInstance(BasicColorFactory).BLUE
    this.endColor = AllBinary.getInstance(BasicColorFactory).GREEN
    nothing
end


function initPathAnimation(this::PathAnimation, pathFindingLayer, linePathAnimation)
        initAnimation(this)
        initFieldsPathAnimation(this)
        this.pathFindingLayer = pathFindingLayer
        this.linePathAnimation = linePathAnimation
        nothing
end

function newPathAnimation(pathFindingLayer, linePathAnimation)
    this = PathAnimation()
    initPathAnimation(this, pathFindingLayer, linePathAnimation)
    this
end


function setAllBinaryGameLayerManager(this::PathAnimation, allBinaryGameLayerManager)
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager
        nothing
end


function nextFrame(this::PathAnimation)
        nothing
        nothing
end


function paintXY(this::PathAnimation, graphics, x, y)
        try
            local waypointBehaviorBase = AllBinary.getWaypointBehavior(this.pathFindingLayer)
            if waypointBehaviorBase !== nothing
                local geographicMapCellHistory = AllBinary.getCurrentGeographicMapCellHistory(waypointBehaviorBase)
                local list = AllBinary.getTracked(geographicMapCellHistory)
                local size::Int32 = AllBinary.size(list)
                if size > Int32(0)
                    local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
                    local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
                    local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
                    local geographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    local nextPoint = nothing
                    local point = nothing
                    local start::Int32 = size - Int32(2)
                    let
                        local index::Int32 = Int32(0)
                        while index < size - Int32(1)
                        try
                        if index == start
                            AllBinary.setBasicColorP(this, this.startColor)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        elseif AllBinary.isVisited(geographicMapCellHistory, geographicMapCellPosition)
                            AllBinary.setBasicColorP(this, this.endColor)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        else
                            AllBinary.setBasicColorP(this, this.middleColor)
                            AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
                        end
                        geographicMapCellPosition = (AllBinary.get(list, index))
                        point = AllBinary.getMidPoint(geographicMapCellPosition)
                        geographicMapCellPosition = (AllBinary.get(list, index + Int32(1)))
                        nextPoint = AllBinary.getMidPoint(geographicMapCellPosition)
                        AllBinary.paint(this.linePathAnimation, graphics, point, nextPoint, tiledLayer)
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

