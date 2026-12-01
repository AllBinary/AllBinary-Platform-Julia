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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathFindingNodeCostInfo <: JObject
    pathFindingNodeCostInfoData::Any
    costFromStartP::Int64
    costToEndP::Int64
    totalCostP::Int64
    PathFindingNodeCostInfo() = new()
end


function initFieldsPathFindingNodeCostInfo(this::PathFindingNodeCostInfo)
    this.pathFindingNodeCostInfoData = nothing
    this.costFromStartP = Int64(0)
    this.costToEndP = Int64(0)
    this.totalCostP = Int64(0)
    this.pathFindingNodeCostInfoData = AllBinary.getInstance(PathFindingNodeCostInfoData)
    
    
    this.totalCostP = Int64(0)
    nothing
end


function initPathFindingNodeCostInfo(this::PathFindingNodeCostInfo, costFromStart, costToGoal)
        initFieldsPathFindingNodeCostInfo(this)
        this.costFromStartP = costFromStart
        this.costToEndP = costToGoal
        AllBinary.setCalculatedTotalCost(this)
        nothing
end

function newPathFindingNodeCostInfo(costFromStart, costToGoal)
    this = PathFindingNodeCostInfo()
    initPathFindingNodeCostInfo(this, costFromStart, costToGoal)
    this
end


function setCostToEnd(this::PathFindingNodeCostInfo, costToEnd)
        this.costToEndP = costToEnd
        nothing
end


function setTotalCost(this::PathFindingNodeCostInfo, totalCost)
        this.totalCostP = totalCost
        nothing
end


function setCalculatedTotalCost(this::PathFindingNodeCostInfo)
        this.totalCostP = this.costFromStartP + this.costToEndP
        if this.totalCostP > this.pathFindingNodeCostInfoData.MAX_NODE_COST
            throw(jNewException("Exception", "Max Cost Exceeded"))
        end
        nothing
end


function setCostFromStart(this::PathFindingNodeCostInfo, cost)
        this.costFromStartP = cost
        nothing
end


function addCostFromStart(this::PathFindingNodeCostInfo, cost)
        this.costFromStartP += cost
        nothing
end


function compareTo(this::PathFindingNodeCostInfo, pathFindingNodeCostInfo)
        if this.totalCostP < pathFindingNodeCostInfo.totalCostP
            return -Int32(1)
        elseif this.totalCostP > pathFindingNodeCostInfo.totalCostP
            return Int32(1)
        end
        return Int32(0)
end


function toString(this::PathFindingNodeCostInfo)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, jClassName(this))
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).COLON_SEP)
        AllBinary.append(stringBuffer, "CostFromStart: ")
        AllBinary.appendlong(stringBuffer, this.costFromStartP)
        AllBinary.append(stringBuffer, " CostToEnd: ")
        AllBinary.appendlong(stringBuffer, this.costToEndP)
        AllBinary.append(stringBuffer, " TotalCost: ")
        AllBinary.appendlong(stringBuffer, this.totalCostP)
        return AllBinary.toString(stringBuffer)
end

