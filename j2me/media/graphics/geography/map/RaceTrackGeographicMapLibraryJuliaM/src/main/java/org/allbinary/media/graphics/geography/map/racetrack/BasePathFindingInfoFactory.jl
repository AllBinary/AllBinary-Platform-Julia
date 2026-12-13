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
# package org.allbinary.media.graphics.geography.map.racetrack
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface
# java-import org.allbinary.string.CommonSeps
# java-interfaces RaceTrackGeographicMapCellPositionFactoryInitVisitor GeographicMapCellPositionFactoryInitVisitorInterface

mutable struct BasePathFindingInfoFactory <: JObject
    logUtil::Any
    BasePathFindingInfoFactory() = new(nothing)
end


function initFieldsBasePathFindingInfoFactory(this::BasePathFindingInfoFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initBasePathFindingInfoFactory(this::BasePathFindingInfoFactory)
    initFieldsBasePathFindingInfoFactory(this)
end

function newBasePathFindingInfoFactory()
    this = BasePathFindingInfoFactory()
    initBasePathFindingInfoFactory(this)
    this
end


function init(this::BasePathFindingInfoFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap), pathFindingInfo::jOverloadType(:PathFindingInfo), mapArray)
        # Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor: defined at the top level of this file
        AllBinary.visit(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface), AllBinary.newRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray))
        nothing
end


function addStartPathFindingNode(this::BasePathFindingInfoFactory, pathFindingInfo::jOverloadType(:PathFindingInfo), startGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.addStartPathFindingNode(pathFindingInfo, AllBinary.newPathFindingNode(AllBinary.getInstance(NullUtil).NULL_OBJECT, startGeographicMapCellPosition))
        nothing
end


function addEndPathFindingNode(this::BasePathFindingInfoFactory, pathFindingInfo::jOverloadType(:PathFindingInfo), endGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.addEndPathFindingNode(pathFindingInfo, AllBinary.newPathFindingNode(AllBinary.getInstance(NullUtil).NULL_OBJECT, endGeographicMapCellPosition))
        nothing
end


function getInstancePathFindingInfo(this::BasePathFindingInfoFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap), graphArray)
        throw(jNewException("RuntimeException", ""))
end

mutable struct RaceTrackGeographicMapCellPositionFactoryInitVisitor <: JObject
    startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Int32
    finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Int32
    pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Any
    geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Any
    pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Any
    mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor::Any
    RaceTrackGeographicMapCellPositionFactoryInitVisitor() = new(Int32(0), Int32(0), nothing, nothing, nothing, nothing)
end


function initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor)
            
            
            
            
            
            
    nothing
end
        

function initRaceTrackGeographicMapCellPositionFactoryInitVisitor(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor, pathFindingInfoFactory::jOverloadType(:BasePathFindingInfoFactory), geographicMapInterface::jOverloadType(:BasicGeographicMap), pathFindingInfo::jOverloadType(:PathFindingInfo), mapArray)
        initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this)
                this.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfoFactory
                this.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = geographicMapInterface
                this.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfo
                this.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = mapArray
                local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface)
                this.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = AllBinary.getStartType(raceTrackGeographicMapCellTypeFactory)
                this.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor = AllBinary.getEndType(raceTrackGeographicMapCellTypeFactory)
        nothing
end

function newRaceTrackGeographicMapCellPositionFactoryInitVisitor(pathFindingInfoFactory::jOverloadType(:BasePathFindingInfoFactory), geographicMapInterface::jOverloadType(:BasicGeographicMap), pathFindingInfo::jOverloadType(:PathFindingInfo), mapArray)
    initializeJavaClass(RaceTrackGeographicMapCellPositionFactoryInitVisitor)
    this = RaceTrackGeographicMapCellPositionFactoryInitVisitor()
    initRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
    this
end
        

function visit(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor, tiledLayer::jOverloadType(:AllBinaryTiledLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
                local row::Int32 = AllBinary.getRow(cellPosition)
                local column::Int32 = AllBinary.getColumn(cellPosition)
                try
                    local cellTypeId::Int32 = this.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor[row + 1][column + 1]
                    local geographicCellType::Int32 = AllBinary.getCellTypeFromMapCellTypeInt(this.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellTypeId)
                    if geographicCellType == this.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor
                        AllBinary.addStartPathFindingNode(this.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, this.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition)
                    end
                    if geographicCellType == this.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor
                        if geographicCellType == this.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor
                            AllBinary.addEndPathFindingNode(this.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, this.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, AllBinary.getInstance(AllBinary.getGeographicMapCellPositionFactoryInterface(this.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor), this.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, AllBinary.getColumn(cellPosition), AllBinary.getRow(cellPosition), AllBinary.getColumns(tiledLayer), AllBinary.getRows(tiledLayer), AllBinary.getCellWidth(tiledLayer), AllBinary.getCellHeight(tiledLayer)))
                        else
                            AllBinary.addEndPathFindingNode(this.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, this.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition)
                        end
                    end
                    local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(this.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
                    local geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
                    if AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, AllBinary.get(geographicMapCellTypeFactory, geographicCellType))
                        AllBinary.track(AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory), cellPosition)
                    else
                        nothing
                    end
                catch e
                    local commonSeps = AllBinary.getInstance(CommonSeps)
                    AllBinary.put(this.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor.logUtil, AllBinary.toString(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), commonSeps.BRACKET_OPEN), row), commonSeps.BRACKET_CLOSE), commonSeps.BRACKET_OPEN), column), "] in ["), jArrayLength(this.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)), commonSeps.BRACKET_CLOSE), commonSeps.BRACKET_OPEN), jArrayLength(this.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor[(0 % Int32) + 1])), commonSeps.BRACKET_CLOSE)), this, "visit", e)
                    throw(e)
                end
        nothing
end

