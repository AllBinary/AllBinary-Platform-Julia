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

# extends GeographicMapCellPositionAreaBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionArea <: JObject
    cellPositionsUtil::Any
    layerCoveringCellPositionsUtil::Any
    reusableOccupyingGeographicMapCellPositionList::Any
    reusableSurroundingGeographicMapCellPositionList::Any
    surroundingCircularIndexUtil::Any
    layerInterface::Any
    LIST::Any
    occupyingGeographicMapCellPositionList::Any
    surroundingGeographicMapCellPositionList::Any
    GeographicMapCellPositionArea() = new()
end


function initFieldsGeographicMapCellPositionArea(this::GeographicMapCellPositionArea)
    this.cellPositionsUtil = nothing
    this.layerCoveringCellPositionsUtil = nothing
    this.reusableOccupyingGeographicMapCellPositionList = nothing
    this.reusableSurroundingGeographicMapCellPositionList = nothing
    this.surroundingCircularIndexUtil = nothing
    this.layerInterface = nothing
    this.LIST = nothing
    this.occupyingGeographicMapCellPositionList = nothing
    this.surroundingGeographicMapCellPositionList = nothing
    this.cellPositionsUtil = AllBinary.getInstance(CellPositionsUtil)
    this.layerCoveringCellPositionsUtil = AllBinary.getInstance(LayerCoveringCellPositionsUtil)
    this.reusableOccupyingGeographicMapCellPositionList = newBasicArrayListS(Int32(4))
    this.reusableSurroundingGeographicMapCellPositionList = newBasicArrayListS(Int32(12))
    this.surroundingCircularIndexUtil = AllBinary.createInstance(CircularIndexUtil, Int32(0))
    
    this.LIST = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    this.occupyingGeographicMapCellPositionList = this.LIST
    this.surroundingGeographicMapCellPositionList = this.LIST
    nothing
end


function initGeographicMapCellPositionArea(this::GeographicMapCellPositionArea, layerInterface)
        initGeographicMapCellPositionAreaBase(this)
        initFieldsGeographicMapCellPositionArea(this)
        this.layerInterface = layerInterface
        nothing
end

function newGeographicMapCellPositionArea(layerInterface)
    this = GeographicMapCellPositionArea()
    initGeographicMapCellPositionArea(this, layerInterface)
    this
end


function update(this::GeographicMapCellPositionArea, geographicMapInterface)
        this.occupyingGeographicMapCellPositionList = AllBinary.getAllXY(this.layerCoveringCellPositionsUtil, geographicMapInterface, this.layerInterface, AllBinary.getXP(this.layerInterface), AllBinary.getYP(this.layerInterface), this.reusableOccupyingGeographicMapCellPositionList)
        this.surroundingGeographicMapCellPositionList = AllBinary.getAllSurrounding(this.cellPositionsUtil, geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList)
        AllBinary.setSize(this.surroundingCircularIndexUtil, AllBinary.size(this.surroundingGeographicMapCellPositionList))
        nothing
end


function getOccupyingGeographicMapCellPositionList(this::GeographicMapCellPositionArea)
        return this.occupyingGeographicMapCellPositionList
end


function getSurroundingGeographicMapCellPositionList(this::GeographicMapCellPositionArea)
        return this.surroundingGeographicMapCellPositionList
end


function getNextSurroundingGeographicMapCellPosition(this::GeographicMapCellPositionArea)
        local geographicMapCellPosition = (AllBinary.get(this.surroundingGeographicMapCellPositionList, AllBinary.getIndex(this.surroundingCircularIndexUtil)))
        AllBinary.next(this.surroundingCircularIndexUtil)
        return geographicMapCellPosition
end

