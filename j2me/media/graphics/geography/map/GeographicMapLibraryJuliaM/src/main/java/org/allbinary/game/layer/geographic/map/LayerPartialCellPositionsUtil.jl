#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

mutable struct LayerPartialCellPositionsUtil <: JObject
    LayerPartialCellPositionsUtil() = new()
end

const LayerPartialCellPositionsUtil_instanceValue = Ref{Any}(nothing)
const LayerPartialCellPositionsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{LayerPartialCellPositionsUtil})
    if !LayerPartialCellPositionsUtil_instanceSet[]
        LayerPartialCellPositionsUtil_instanceSet[] = true
        LayerPartialCellPositionsUtil_instanceValue[] = AllBinary.newLayerPartialCellPositionsUtil()
    end
    LayerPartialCellPositionsUtil_instanceValue[]
end
function staticSet_instance(::Type{LayerPartialCellPositionsUtil}, value)
    LayerPartialCellPositionsUtil_instanceSet[] = true
    LayerPartialCellPositionsUtil_instanceValue[] = value
end

function initFieldsLayerPartialCellPositionsUtil(this::LayerPartialCellPositionsUtil)
    nothing
end

function initLayerPartialCellPositionsUtil(this::LayerPartialCellPositionsUtil)
    initFieldsLayerPartialCellPositionsUtil(this)
end

function newLayerPartialCellPositionsUtil()
    this = LayerPartialCellPositionsUtil()
    initLayerPartialCellPositionsUtil(this)
    this
end


function getAll(this::LayerPartialCellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), layerInterface::jOverloadType(:AllBinaryLayer), reusableList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableList)
        local topLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, AllBinary.getXP(layerInterface), AllBinary.getYP(layerInterface))
        local topRightGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(AllBinary.getXP(layerInterface), AllBinary.getWidth(layerInterface)), AllBinary.getYP(layerInterface))
        local bottomLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, AllBinary.getXP(layerInterface), jAdd(AllBinary.getYP(layerInterface), AllBinary.getHeight(layerInterface)))
        local bottomRightGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(AllBinary.getXP(layerInterface), AllBinary.getWidth(layerInterface)), jAdd(AllBinary.getYP(layerInterface), AllBinary.getHeight(layerInterface)))
        if topLeftGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.add(reusableList, topLeftGeographicMapCellPosition)
        end
        if topRightGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && topLeftGeographicMapCellPosition !== topRightGeographicMapCellPosition
            AllBinary.add(reusableList, topRightGeographicMapCellPosition)
        end
        if bottomLeftGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && !AllBinary.contains(reusableList, bottomLeftGeographicMapCellPosition)
            AllBinary.add(reusableList, bottomLeftGeographicMapCellPosition)
        end
        if bottomRightGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && !AllBinary.contains(reusableList, bottomRightGeographicMapCellPosition)
            AllBinary.add(reusableList, bottomRightGeographicMapCellPosition)
        end
        return reusableList
end


function getAllDXY(this::LayerPartialCellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), layerInterface::jOverloadType(:AllBinaryLayer), dx, dy, reusableList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableList)
        local topLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(AllBinary.getXP(layerInterface), dx), jAdd(AllBinary.getYP(layerInterface), dy))
        local topRightGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(jAdd(AllBinary.getXP(layerInterface), AllBinary.getWidth(layerInterface)), dx), jAdd(AllBinary.getYP(layerInterface), dy))
        local bottomLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(AllBinary.getXP(layerInterface), dx), jAdd(jAdd(AllBinary.getYP(layerInterface), AllBinary.getHeight(layerInterface)), dy))
        local bottomRightGeographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, jAdd(jAdd(AllBinary.getXP(layerInterface), AllBinary.getWidth(layerInterface)), dx), jAdd(jAdd(AllBinary.getYP(layerInterface), AllBinary.getHeight(layerInterface)), dy))
        if topLeftGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.add(reusableList, topLeftGeographicMapCellPosition)
        end
        if topRightGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && topLeftGeographicMapCellPosition !== topRightGeographicMapCellPosition
            AllBinary.add(reusableList, topRightGeographicMapCellPosition)
        end
        if bottomLeftGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && !AllBinary.contains(reusableList, bottomLeftGeographicMapCellPosition)
            AllBinary.add(reusableList, bottomLeftGeographicMapCellPosition)
        end
        if bottomRightGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && !AllBinary.contains(reusableList, bottomRightGeographicMapCellPosition)
            AllBinary.add(reusableList, bottomRightGeographicMapCellPosition)
        end
        return reusableList
end


function getInstance(::Type{LayerPartialCellPositionsUtil})
        return staticGet_instance(LayerPartialCellPositionsUtil)
end

