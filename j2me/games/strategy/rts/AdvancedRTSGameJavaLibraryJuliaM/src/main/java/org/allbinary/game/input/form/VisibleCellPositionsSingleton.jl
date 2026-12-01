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
# package org.allbinary.game.input.form

mutable struct VisibleCellPositionsSingleton <: JObject
    stationaryVisibleCellPositions::Any
    visibleCellPositions::Any
    currentlyVisibleCellPositions::Any
    ALL_VISIBLE_TILEDLAYER::Any
    simpleTiledLayer::Any
    paintSimpleTiledLayer::Any
    currentIndex::Int32
    VisibleCellPositionsSingleton() = new()
end

const VisibleCellPositionsSingleton_instanceValue = Ref{Any}(nothing)
const VisibleCellPositionsSingleton_instanceSet = Ref(false)
function staticGet_instance(::Type{VisibleCellPositionsSingleton})
    if !VisibleCellPositionsSingleton_instanceSet[]
        VisibleCellPositionsSingleton_instanceSet[] = true
        VisibleCellPositionsSingleton_instanceValue[] = newVisibleCellPositionsSingleton()
    end
    VisibleCellPositionsSingleton_instanceValue[]
end
function staticSet_instance(::Type{VisibleCellPositionsSingleton}, value)
    VisibleCellPositionsSingleton_instanceSet[] = true
    VisibleCellPositionsSingleton_instanceValue[] = value
end

function initFieldsVisibleCellPositionsSingleton(this::VisibleCellPositionsSingleton)
    this.stationaryVisibleCellPositions = nothing
    this.visibleCellPositions = nothing
    this.currentlyVisibleCellPositions = nothing
    this.ALL_VISIBLE_TILEDLAYER = nothing
    this.simpleTiledLayer = nothing
    this.paintSimpleTiledLayer = nothing
    this.currentIndex = Int32(0)
    this.stationaryVisibleCellPositions = AllBinary.getInstance(NullUtil).NULL_SHORT_ARRAY_ARRAY
    this.visibleCellPositions = AllBinary.getInstance(NullUtil).NULL_SHORT_ARRAY_ARRAY
    this.currentlyVisibleCellPositions = AllBinary.getInstance(NullUtil).NULL_SHORT_ARRAY_ARRAY
    this.ALL_VISIBLE_TILEDLAYER = newSimpleTiledLayer(Int32(0), Int32(0), Int32(0), Int32(0))
    this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
    this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
    this.currentIndex = Int32(0)
    nothing
end


function getInstance(::Type{VisibleCellPositionsSingleton})
        return staticGet_instance(VisibleCellPositionsSingleton)
end


function initVisibleCellPositionsSingleton(this::VisibleCellPositionsSingleton)
        initFieldsVisibleCellPositionsSingleton(this)
        AllBinary.addListenerInterface(AllBinary.getInstance(LocalPlayerBuildingEventHandler), this)
        AllBinary.addListenerInterface(AllBinary.getInstance(ScrollMapEventHandler), this)
        nothing
end

function newVisibleCellPositionsSingleton()
    this = VisibleCellPositionsSingleton()
    initVisibleCellPositionsSingleton(this)
    this
end


function init(this::VisibleCellPositionsSingleton, simpleTiledLayer)
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER
        this.currentIndex = Int32(0)
        local rows::Int32 = AllBinary.getRows(simpleTiledLayer)
        local columns::Int32 = AllBinary.getColumns(simpleTiledLayer)
        this.stationaryVisibleCellPositions = jNewArrayOf(Vector{Int16}, rows, () -> jNewArray(Int16, columns, Int16(0)))
        this.visibleCellPositions = jNewArrayOf(Vector{Int16}, rows, () -> jNewArray(Int16, columns, Int16(0)))
        this.currentlyVisibleCellPositions = jNewArrayOf(Vector{Int16}, rows, () -> jNewArray(Int16, columns, Int16(0)))
        AllBinary.setSimpleTiledLayer(this, simpleTiledLayer)
        nothing
end


function onEvent(this::VisibleCellPositionsSingleton, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onBuildingEvent(this::VisibleCellPositionsSingleton, event)
        this.paintSimpleTiledLayer = this.simpleTiledLayer
        nothing
end


function onMoveEvent(this::VisibleCellPositionsSingleton, scrollMapEvent)
        AllBinary.move(this, AllBinary.getDx(scrollMapEvent), AllBinary.getDy(scrollMapEvent))
        nothing
end


function addStationaryCellPositions(this::VisibleCellPositionsSingleton, list)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            local cellPosition = (AllBinary.get(list, index))
            this.stationaryVisibleCellPositions[AllBinary.getRow(cellPosition) + 1][AllBinary.getColumn(cellPosition) + 1] += 1
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function removeStationaryCellPositions(this::VisibleCellPositionsSingleton, list)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            local cellPosition = (AllBinary.get(list, index))
            this.stationaryVisibleCellPositions[AllBinary.getRow(cellPosition) + 1][AllBinary.getColumn(cellPosition) + 1] -= 1
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function update(this::VisibleCellPositionsSingleton)
        if this.currentIndex == Int32(0)
            local temp = this.currentlyVisibleCellPositions
            this.currentlyVisibleCellPositions = this.visibleCellPositions
            this.visibleCellPositions = temp
            let
                local index::Int32 = jArrayLength(this.visibleCellPositions) - Int32(1)
                while index >= Int32(0)
                try
                let
                    local index2::Int32 = jArrayLength(this.visibleCellPositions[Int32(0) + 1]) - Int32(1)
                    while index2 >= Int32(0)
                    try
                    this.visibleCellPositions[index + 1][index2 + 1] = this.stationaryVisibleCellPositions[index + 1][index2 + 1]
                    finally
                        index2 -= Int32(1)
                    end
                    end
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        this.currentIndex += Int32(1)
        if this.currentIndex > Int32(10)
            this.currentIndex = Int32(0)
        end
        nothing
end


function shouldProcess(this::VisibleCellPositionsSingleton)
        if this.currentIndex == Int32(0)
            return true
        else
            return false
        end
end


function addCellPositions(this::VisibleCellPositionsSingleton, list)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            local cellPosition = (AllBinary.get(list, index))
            this.visibleCellPositions[AllBinary.getRow(cellPosition) + 1][AllBinary.getColumn(cellPosition) + 1] += 1
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function isVisible(this::VisibleCellPositionsSingleton, cellPosition)
        if this.visibleCellPositions[AllBinary.getRow(cellPosition) + 1][AllBinary.getColumn(cellPosition) + 1] > Int32(0)
            return true
        else
            return false
        end
end


function move(this::VisibleCellPositionsSingleton, dx, dy)
        AllBinary.moveDXY(AllBinary.getSimpleTiledLayer(this), dx, dy)
        nothing
end


function paint(this::VisibleCellPositionsSingleton, graphics)
        AllBinary.paint(this.paintSimpleTiledLayer, graphics, this.currentlyVisibleCellPositions)
        nothing
end


function setSimpleTiledLayer(this::VisibleCellPositionsSingleton, simpleTiledLayer)
        this.simpleTiledLayer = simpleTiledLayer
        nothing
end


function getSimpleTiledLayer(this::VisibleCellPositionsSingleton)
        return this.simpleTiledLayer
end

