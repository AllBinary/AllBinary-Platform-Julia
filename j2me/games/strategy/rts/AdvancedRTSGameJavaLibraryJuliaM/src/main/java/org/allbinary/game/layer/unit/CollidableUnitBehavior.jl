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
# package org.allbinary.game.layer.unit

# extends CollidableRTSBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableUnitBehavior <: JObject
    layerPartialCellPositionsUtil::Any
    simpleSteeringVisitor::Any
    CollidableUnitBehavior() = new()
end


function initFieldsCollidableUnitBehavior(this::CollidableUnitBehavior)
    this.layerPartialCellPositionsUtil = nothing
    this.simpleSteeringVisitor = nothing
    this.layerPartialCellPositionsUtil = AllBinary.getInstance(LayerPartialCellPositionsUtil)
    this.simpleSteeringVisitor = newSimpleSteeringVisitor()
    nothing
end


function initCollidableUnitBehavior(this::CollidableUnitBehavior, collidable)
        initCollidableRTSBehavior(this, collidable)
        initFieldsCollidableUnitBehavior(this)
        nothing
end

function newCollidableUnitBehavior(collidable)
    this = CollidableUnitBehavior()
    initCollidableUnitBehavior(this, collidable)
    this
end


function collideNone(this::CollidableUnitBehavior, ownerLayer, collidableInterfaceCompositeInterface)
        AllBinary.chase(this, ownerLayer, collidableInterfaceCompositeInterface)
        local rtsLayer = (collidableInterfaceCompositeInterface)
        if AllBinary.getType(rtsLayer) == AllBinary.getStaticType(UnitLayer)
            AllBinary.collideUnit(this, ownerLayer, (rtsLayer))
        end
        nothing
end


function steer(this::CollidableUnitBehavior, ownerLayer, collidableInterfaceCompositeInterface)
        local ownerUnitLayer = (ownerLayer)
        local unitLayer = (collidableInterfaceCompositeInterface)
        local angleInfo2 = AllBinary.getAngleInfoP(AllBinary.getRotationAnimationInterface(unitLayer))
        local angleInfo = AllBinary.getAngleInfoP(AllBinary.getRotationAnimationInterface(ownerUnitLayer))
        local angle::Int32 = AllBinary.getAngle(angleInfo) - AllBinary.getAngle(angleInfo2)
        if angle < Int32(90) || angle > Int32(270)
            return true
        elseif angle >= Int32(90) || angle <= Int32(270)
            AllBinary.add(AllBinary.getGameKeyEventList(ownerUnitLayer), AllBinary.getInstanceForKey(AllBinary.getInstance(GameKeyEventFactory), ownerUnitLayer, staticGet_RIGHT(Canvas)))
            return false
        end
        throw(jNewException("Exception", "Error"))
end


function chase(this::CollidableUnitBehavior, ownerLayer, collidableInterfaceCompositeInterface)
        local rtsLayer = (collidableInterfaceCompositeInterface)
        if AllBinary.getType(rtsLayer) == AllBinary.getStaticType(UnitLayer)
            if !AllBinary.contains(AllBinary.getList(this.simpleSteeringVisitor), collidableInterfaceCompositeInterface)
                AllBinary.add(AllBinary.getList(this.simpleSteeringVisitor), collidableInterfaceCompositeInterface)
            end
            local ownerUnitLayer = (ownerLayer)
            local list = AllBinary.getSteeringVisitorList(AllBinary.getUnitWaypointBehavior(ownerUnitLayer))
            if !AllBinary.contains(list, this.simpleSteeringVisitor)
                AllBinary.add(list, this.simpleSteeringVisitor)
            end
        end
        nothing
end


function collideUnit(this::CollidableUnitBehavior, ownerLayer, unitLayer)
        local ownerUnitLayer = (ownerLayer)
        local partialPositionList = AllBinary.getPartialpositionlist(UnitLayer)
        local geographicMapCompositeInterface = (ownerUnitLayer.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local basicGeographicMap = geographicMapInterface
        local dropCellPositionHistory = AllBinary.getInstance(DropCellPositionHistory)
        local tiledLayerUtil = AllBinary.getInstance(TiledLayerUtil)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(basicGeographicMap)
        if AllBinary.getXP(ownerLayer) < AllBinary.getXP(unitLayer) && AllBinary.getX2(ownerLayer) > AllBinary.getXP(unitLayer)
            local diff::Int32 = AllBinary.getWidth(ownerLayer) + Int32(1)
            AllBinary.getAllDXY(this.layerPartialCellPositionsUtil, basicGeographicMap, ownerLayer, -diff, Int32(0), partialPositionList)
            if !AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, partialPositionList)
                local x::Int32 = AllBinary.getXP(unitLayer) - diff
                local y::Int32 = AllBinary.getYP(ownerLayer)
                x = AllBinary.keepOnMapX(tiledLayerUtil, tiledLayer, x, AllBinary.getWidth(ownerLayer))
                y = AllBinary.keepOnMapY(tiledLayerUtil, tiledLayer, y, AllBinary.getHeight(ownerLayer))
                AllBinary.setPosition(ownerLayer, x, y, AllBinary.getZP(ownerLayer))
            end
            AllBinary.getAllDXY(this.layerPartialCellPositionsUtil, basicGeographicMap, unitLayer, diff, Int32(0), partialPositionList)
            if !AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, partialPositionList)
                x = AllBinary.getXP(unitLayer) + diff
                y = AllBinary.getYP(unitLayer)
                x = AllBinary.keepOnMapX(tiledLayerUtil, tiledLayer, x, AllBinary.getWidth(unitLayer))
                y = AllBinary.keepOnMapY(tiledLayerUtil, tiledLayer, y, AllBinary.getHeight(unitLayer))
                AllBinary.setPosition(unitLayer, x, y, AllBinary.getZP(unitLayer))
            end
        end
        if AllBinary.getYP(ownerLayer) < AllBinary.getYP(unitLayer) && AllBinary.getY2(ownerLayer) > AllBinary.getYP(unitLayer)
            diff = AllBinary.getHeight(ownerLayer) + Int32(1)
            AllBinary.getAllDXY(this.layerPartialCellPositionsUtil, basicGeographicMap, ownerLayer, Int32(0), -diff, partialPositionList)
            if !AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, partialPositionList)
                x = AllBinary.getXP(ownerLayer)
                y = AllBinary.getYP(unitLayer) - diff
                x = AllBinary.keepOnMapX(tiledLayerUtil, tiledLayer, x, AllBinary.getWidth(ownerLayer))
                y = AllBinary.keepOnMapY(tiledLayerUtil, tiledLayer, y, AllBinary.getHeight(ownerLayer))
                AllBinary.setPosition(ownerLayer, x, y, AllBinary.getZP(ownerLayer))
            end
            AllBinary.getAllDXY(this.layerPartialCellPositionsUtil, basicGeographicMap, unitLayer, Int32(0), diff, partialPositionList)
            if !AllBinary.anyCellPositionWithDrop(dropCellPositionHistory, partialPositionList)
                x = AllBinary.getXP(unitLayer)
                y = AllBinary.getYP(unitLayer) + diff
                x = AllBinary.keepOnMapX(tiledLayerUtil, tiledLayer, x, AllBinary.getWidth(unitLayer))
                y = AllBinary.keepOnMapY(tiledLayerUtil, tiledLayer, y, AllBinary.getHeight(unitLayer))
                AllBinary.setPosition(unitLayer, x, y, AllBinary.getZP(unitLayer))
            end
        end
        nothing
end

# extends SteeringVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SimpleSteeringVisitor <: JObject
    SimpleSteeringVisitor() = new()
end


function initFieldsSimpleSteeringVisitor(this::SimpleSteeringVisitor)
    nothing
end

function initSimpleSteeringVisitor(this::SimpleSteeringVisitor)
    initSteeringVisitor(this)
    initFieldsSimpleSteeringVisitor(this)
end

function newSimpleSteeringVisitor()
    this = SimpleSteeringVisitor()
    initSimpleSteeringVisitor(this)
    this
end
    

function visit(this::SimpleSteeringVisitor, anyType)
            local logUtil = AllBinary.getInstance(LogUtil)
            try
                local ownerLayer = (anyType)
                if AllBinary.size(AllBinary.getList(this)) > Int32(0)
                    local allbinaryLayer = (AllBinary.get(AllBinary.getList(this), Int32(0)))
                    local clear::Bool = AllBinary.steer(this, ownerLayer, allbinaryLayer)
                    if clear
                        AllBinary.clear(AllBinary.getList(this))
                        return AllBinary.getInstance(NullUtil).NULL_OBJECT
                    end
                    return AllBinary.getInstance(BooleanFactory).TRUE
                end
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            catch e
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, "visit", e)
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            end
end

