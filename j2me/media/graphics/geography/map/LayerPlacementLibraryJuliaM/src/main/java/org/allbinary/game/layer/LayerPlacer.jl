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
# package org.allbinary.game.layer
# java-import java.util.Enumeration
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.LayerInterfaceFactory
# java-import org.allbinary.layer.LayerInterfaceVisitor
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.EnumerationUtil

mutable struct LayerPlacer <: JObject
    enumerationUtil::Any
    layerInterfaceVisitor::Any
    dimension::Any
    LayerPlacer() = new(nothing, nothing, nothing)
end


function initFieldsLayerPlacer(this::LayerPlacer)
    this.enumerationUtil = AllBinary.getInstance(EnumerationUtil)
    
    
    nothing
end


function initLayerPlacer(this::LayerPlacer, layerInterfaceVisitor::jOverloadType(:LayerInterfaceVisitor), dimension::jOverloadType(:GPoint))
        initFieldsLayerPlacer(this)
        this.layerInterfaceVisitor = layerInterfaceVisitor
        this.dimension = dimension
        nothing
end

function newLayerPlacer(layerInterfaceVisitor::jOverloadType(:LayerInterfaceVisitor), dimension::jOverloadType(:GPoint))
    initializeJavaClass(LayerPlacer)
    this = LayerPlacer()
    initLayerPlacer(this, layerInterfaceVisitor, dimension)
    this
end


function processList(this::LayerPlacer, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        local layerPlacementInterface = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            layerPlacementInterface = (list.objectArray[index + 1])
            AllBinary.process(this, layerPlacementInterface)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function process(this::LayerPlacer, layerPlacementInterface::jOverloadType(:LayerPlacementInterface))
        local relativePoint = AllBinary.getPoint(this, layerPlacementInterface)
        local layerInterfaceFactory = AllBinary.getInstance(LayerInterfaceFactory)
        local hashtable = AllBinary.getInstance(layerPlacementInterface)
        local enumeration = AllBinary.keys(hashtable)
        local point = nothing
        local layerHashtable = nothing
        local x::Int32 = Int32(0)
        local y::Int32 = Int32(0)
        local z::Int32 = Int32(0)
        local layerInterface = nothing
        while AllBinary.hasMoreElements(this.enumerationUtil, enumeration)
            point = (AllBinary.nextElement(this.enumerationUtil, enumeration))
            layerHashtable = (AllBinary.get(hashtable, point))
            x = jAdd(AllBinary.getX(point), AllBinary.getX(relativePoint))
            y = jAdd(AllBinary.getY(point), AllBinary.getY(relativePoint))
            z = jAdd(AllBinary.getZ(point), AllBinary.getZ(relativePoint))
            layerInterface = AllBinary.getNexInstance(layerInterfaceFactory, layerHashtable, x, y, z)
            AllBinary.visit(this.layerInterfaceVisitor, layerInterface)
        end
        nothing
end


function getPoint(this::LayerPlacer, layerPlacementInterface::jOverloadType(:LayerPlacementInterface))
        local pointFactory = AllBinary.getInstance(PointFactory)
        local layerPlacementType = AllBinary.getLayerType(layerPlacementInterface)
        if layerPlacementType === AllBinary.getInstance(LayerPlacementTypeFactory).MAP
            width = AllBinary.getWidth(layerPlacementInterface)
            height = AllBinary.getHeight(layerPlacementInterface)
            x = (jDivide((AllBinary.getX(this.dimension) - width), (2 % Int32)))
            y = (jDivide((AllBinary.getY(this.dimension) - height), (2 % Int32)))
            return AllBinary.createXY(pointFactory, x, y)
        elseif layerPlacementType === AllBinary.getInstance(LayerPlacementTypeFactory).UP
            local width::Int32 = AllBinary.getWidth(layerPlacementInterface)
            local height::Int32 = AllBinary.getHeight(layerPlacementInterface)
            local x::Int32 = (jDivide((AllBinary.getX(this.dimension) - width), (2 % Int32)))
            local y::Int32 = -height
            return AllBinary.createXY(pointFactory, x, y)
        else
            throw(jNewException("Exception", "PlacementType Not Recognized"))
        end
end

