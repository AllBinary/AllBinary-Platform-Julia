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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

# extends RaceTrackDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackRandomDropCellPositionGenerator <: JObject
    myRandomFactory::Any
    cellsPerRowOrColumn::Int32
    totalCells::Int32
    rowArray::Any
    columnArray::Any
    cellWidth::Int32
    cellHeight::Int32
    RaceTrackRandomDropCellPositionGenerator() = new()
end

const RaceTrackRandomDropCellPositionGenerator_SINGLETONValue = Ref{Any}(nothing)
const RaceTrackRandomDropCellPositionGenerator_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{RaceTrackRandomDropCellPositionGenerator})
    if !RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[]
        RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[] = true
        RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[] = newRaceTrackRandomDropCellPositionGenerator()
    end
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{RaceTrackRandomDropCellPositionGenerator}, value)
    RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[] = true
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[] = value
end

function initFieldsRaceTrackRandomDropCellPositionGenerator(this::RaceTrackRandomDropCellPositionGenerator)
    this.myRandomFactory = nothing
    this.cellsPerRowOrColumn = Int32(0)
    this.totalCells = Int32(0)
    this.rowArray = nothing
    this.columnArray = nothing
    this.cellWidth = Int32(0)
    this.cellHeight = Int32(0)
    this.myRandomFactory = AllBinary.getInstance(MyRandomFactory)
    this.cellsPerRowOrColumn = Int32(3)
    this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn
    this.rowArray = Int32[Int32(0), Int32(1), Int32(2), Int32(0), Int32(1), Int32(2), Int32(0), Int32(1), Int32(2)]
    this.columnArray = Int32[Int32(0), Int32(0), Int32(0), Int32(1), Int32(1), Int32(1), Int32(2), Int32(2), Int32(2)]
    this.cellWidth = Int32(0)
    this.cellHeight = Int32(0)
    nothing
end


function getInstance(::Type{RaceTrackRandomDropCellPositionGenerator})
        return staticGet_SINGLETON(RaceTrackRandomDropCellPositionGenerator)
end


function initRaceTrackRandomDropCellPositionGenerator(this::RaceTrackRandomDropCellPositionGenerator)
        initRaceTrackDropCellPositionGenerator(this)
        initFieldsRaceTrackRandomDropCellPositionGenerator(this)
        nothing
        nothing
end

function newRaceTrackRandomDropCellPositionGenerator()
    this = RaceTrackRandomDropCellPositionGenerator()
    initRaceTrackRandomDropCellPositionGenerator(this)
    this
end


function update(this::RaceTrackRandomDropCellPositionGenerator, allBinaryGameLayerManager, geographicMapInterface)
        AllBinary.update(this, allBinaryGameLayerManager, geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        this.cellWidth = AllBinary.getCellWidth(tiledLayer) ÷ this.cellsPerRowOrColumn
        this.cellHeight = AllBinary.getCellHeight(tiledLayer) ÷ this.cellsPerRowOrColumn
        nothing
end


function drop(this::RaceTrackRandomDropCellPositionGenerator, allBinaryLayerManager, index)
        local geographicMapCellPosition = (AllBinary.get(this.list, index))
        local point = AllBinary.getPoint(geographicMapCellPosition)
        local randomCell::Int32 = AllBinary.getAbsoluteNextInt(this.myRandomFactory, this.totalCells)
        local row::Int32 = this.rowArray[randomCell + 1]
        local column::Int32 = this.columnArray[randomCell + 1]
        local x::Int32 = AllBinary.getX(point) + (row * this.cellWidth)
        local y::Int32 = AllBinary.getY(point) + (column * this.cellHeight)
        local pickedUpLayerInterfaceFactory = AllBinary.getRandomInstance(AllBinary.getInstance(DropLayerFactory))
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(this.raceTrackGeographicMap)
        local pickupLayer = (AllBinary.getInstanceXYZ(AllBinary.getInstance(PickupLayerCircularStaticPool), pickedUpLayerInterfaceFactory, x, y, AllBinary.getZP(tiledLayer) + Int32(3)))
        AllBinary.setTiledLayer(pickupLayer, tiledLayer)
        AllBinary.append(allBinaryLayerManager, pickupLayer)
        nothing
end

