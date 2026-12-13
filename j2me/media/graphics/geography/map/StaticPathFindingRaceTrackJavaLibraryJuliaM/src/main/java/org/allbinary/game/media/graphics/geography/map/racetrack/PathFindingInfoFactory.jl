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
# package org.allbinary.game.media.graphics.geography.map.racetrack
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase
# java-import org.allbinary.util.BasicArrayListS

# extends BasePathFindingInfoFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingInfoFactory <: JObject
    PathFindingInfoFactory() = new()
end

const PathFindingInfoFactory_instanceValue = Ref{Any}(nothing)
const PathFindingInfoFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{PathFindingInfoFactory})
    if !PathFindingInfoFactory_instanceSet[]
        PathFindingInfoFactory_instanceSet[] = true
        PathFindingInfoFactory_instanceValue[] = AllBinary.newPathFindingInfoFactory()
    end
    PathFindingInfoFactory_instanceValue[]
end
function staticSet_instance(::Type{PathFindingInfoFactory}, value)
    PathFindingInfoFactory_instanceSet[] = true
    PathFindingInfoFactory_instanceValue[] = value
end

function initFieldsPathFindingInfoFactory(this::PathFindingInfoFactory)
    nothing
end


function getInstance(::Type{PathFindingInfoFactory})
        return staticGet_instance(PathFindingInfoFactory)
end


function initPathFindingInfoFactory(this::PathFindingInfoFactory)
        jInitBase(:BasePathFindingInfoFactory, this)
        initFieldsPathFindingInfoFactory(this)
        nothing
        nothing
end

function newPathFindingInfoFactory()
    initializeJavaClass(PathFindingInfoFactory)
    this = PathFindingInfoFactory()
    initPathFindingInfoFactory(this)
    this
end


function getInstancePathFindingInfo(this::PathFindingInfoFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap), graphArray)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.put(PreLogUtil, commonStrings.START, this, commonStrings.GET_INSTANCE)
        local pathFindingInfo = AllBinary.newPathFindingInfo(AllBinary.newPathFindingNodeCostInfoFactoryBase(), AllBinary.newBasicArrayListS((1 % Int32)), AllBinary.newBasicArrayListS((1 % Int32)))
        AllBinary.init(AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory))
        AllBinary.init(this, geographicMapInterface, pathFindingInfo, graphArray)
        return pathFindingInfo
end

