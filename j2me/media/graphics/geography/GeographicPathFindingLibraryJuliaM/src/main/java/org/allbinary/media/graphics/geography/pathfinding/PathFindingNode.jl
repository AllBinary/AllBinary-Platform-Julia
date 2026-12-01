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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathFindingNode <: JObject
    parent::Any
    geographicMapCellPosition::Any
    PathFindingNode() = new()
end


function initFieldsPathFindingNode(this::PathFindingNode)
    this.parent = nothing
    this.geographicMapCellPosition = nothing
    this.parent = AllBinary.getInstance(NullUtil).NULL_OBJECT
    this.geographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    nothing
end


function initPathFindingNode(this::PathFindingNode, parent, geographicMapCellPosition)
        initFieldsPathFindingNode(this)
        this.parent = parent
        AllBinary.setGeographicMapCellPositionP(this, geographicMapCellPosition)
        if this.geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            throw(jNewException("Exception", "No GeographicMapCellPosition"))
        end
        nothing
end

function newPathFindingNode(parent, geographicMapCellPosition)
    this = PathFindingNode()
    initPathFindingNode(this, parent, geographicMapCellPosition)
    this
end


function getParentP(this::PathFindingNode)
        return (this.parent)
end


function setGeographicMapCellPositionP(this::PathFindingNode, geographicMapCellPosition)
        this.geographicMapCellPosition = geographicMapCellPosition
        nothing
end


function toString(this::PathFindingNode)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, jClassName(this))
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).COLON_SEP)
        AllBinary.append(stringBuffer, " Path: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.geographicMapCellPosition))
        local pathFindingNode = AllBinary.getParentP(this)
        while pathFindingNode !== nothing
            AllBinary.append(stringBuffer, AllBinary.toString(pathFindingNode.geographicMapCellPosition))
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
            pathFindingNode = AllBinary.getParentP(pathFindingNode)
        end
        return AllBinary.toString(stringBuffer)
end

