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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.CircularIndexUtil
# java-import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.CellPositionsUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayListS
# java-import org.allbinary.util.BasicArrayListUtil

# extends GeographicMapCellPositionAreaBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionArea <: JObject
    cellPositionsUtil_pGeographicMapCellPositionArea::Any
    layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea::Any
    reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea::Any
    reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea::Any
    surroundingCircularIndexUtil_pGeographicMapCellPositionArea::Any
    layerInterface_pGeographicMapCellPositionArea::Any
    LIST_pGeographicMapCellPositionArea::Any
    occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea::Any
    surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea::Any
    GeographicMapCellPositionArea() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGeographicMapCellPositionArea(this::GeographicMapCellPositionArea)
    this.cellPositionsUtil_pGeographicMapCellPositionArea = AllBinary.getInstance(CellPositionsUtil)
    this.layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea = AllBinary.getInstance(LayerCoveringCellPositionsUtil)
    this.reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = AllBinary.newBasicArrayListS((4 % Int32))
    this.reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = AllBinary.newBasicArrayListS((12 % Int32))
    this.surroundingCircularIndexUtil_pGeographicMapCellPositionArea = AllBinary.createInstance(CircularIndexUtil, (0 % Int32))
    
    this.LIST_pGeographicMapCellPositionArea = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    this.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = this.LIST_pGeographicMapCellPositionArea
    this.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = this.LIST_pGeographicMapCellPositionArea
    nothing
end


function initGeographicMapCellPositionArea(this::GeographicMapCellPositionArea, layerInterface::jOverloadType(:AllBinaryLayer))
        jInitBase(:GeographicMapCellPositionAreaBase, this)
        initFieldsGeographicMapCellPositionArea(this)
        this.layerInterface_pGeographicMapCellPositionArea = layerInterface
        nothing
end

function newGeographicMapCellPositionArea(layerInterface::jOverloadType(:AllBinaryLayer))
    initializeJavaClass(GeographicMapCellPositionArea)
    this = GeographicMapCellPositionArea()
    initGeographicMapCellPositionArea(this, layerInterface)
    this
end


function update(this::GeographicMapCellPositionArea, geographicMapInterface::jOverloadType(:BasicGeographicMap))
        this.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = AllBinary.getAllXY(this.layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea, geographicMapInterface, this.layerInterface_pGeographicMapCellPositionArea, AllBinary.getXP(this.layerInterface_pGeographicMapCellPositionArea), AllBinary.getYP(this.layerInterface_pGeographicMapCellPositionArea), this.reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea)
        this.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = AllBinary.getAllSurrounding(this.cellPositionsUtil_pGeographicMapCellPositionArea, geographicMapInterface, this.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea, this.reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea)
        AllBinary.setSize(this.surroundingCircularIndexUtil_pGeographicMapCellPositionArea, AllBinary.size(this.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea))
        nothing
end


function getOccupyingGeographicMapCellPositionList(this::GeographicMapCellPositionArea)
        return this.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea
end


function getSurroundingGeographicMapCellPositionList(this::GeographicMapCellPositionArea)
        return this.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea
end


function getNextSurroundingGeographicMapCellPosition(this::GeographicMapCellPositionArea)
        local geographicMapCellPosition = (AllBinary.get(this.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea, AllBinary.getIndex(this.surroundingCircularIndexUtil_pGeographicMapCellPositionArea)))
        AllBinary.next(this.surroundingCircularIndexUtil_pGeographicMapCellPositionArea)
        return geographicMapCellPosition
end

