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
# package org.allbinary.media.graphics.geography.map

mutable struct GeographicMapCellHistory <: JObject
    logUtil::Any
    booleanFactory::Any
    list::Any
    visitedList::Any
    MISSED_INFO::Any
    animation::Any
    myFontProcessor::Any
    totalVisited::Int32
    halfWidth::Int32
    fontHeight::Int32
    RED::Int32
    GeographicMapCellHistory() = new()
end

const GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue = Ref{Any}(nothing)
const GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet = Ref(false)
function staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(::Type{GeographicMapCellHistory})
    if !GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[]
        GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[] = true
        GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[] = jNewArray(Any, Int32(0), nothing)
    end
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[]
end
function staticSet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(::Type{GeographicMapCellHistory}, value)
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[] = true
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[] = value
end

function initFieldsGeographicMapCellHistory(this::GeographicMapCellHistory)
    this.logUtil = nothing
    this.booleanFactory = nothing
    this.list = nothing
    this.visitedList = nothing
    this.MISSED_INFO = nothing
    this.animation = nothing
    this.myFontProcessor = nothing
    this.totalVisited = Int32(0)
    this.halfWidth = Int32(0)
    this.fontHeight = Int32(0)
    this.RED = Int32(0)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.booleanFactory = AllBinary.getInstance(BooleanFactory)
    
    
    this.MISSED_INFO = "Missed"
    this.animation = newTextAnimation(this.MISSED_INFO, AllBinary.getInstance(AnimationBehavior))
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.totalVisited = Int32(0)
    this.halfWidth = Int32(0)
    this.fontHeight = Int32(0)
    this.RED = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED)
    nothing
end


function initGeographicMapCellHistory(this::GeographicMapCellHistory)
        initFieldsGeographicMapCellHistory(this)
        this.list = newBasicArrayListD()
        this.visitedList = newBasicArrayListD()
        AllBinary.init(this)
        nothing
end

function newGeographicMapCellHistory()
    this = GeographicMapCellHistory()
    initGeographicMapCellHistory(this)
    this
end


function updateMeasurement(this::GeographicMapCellHistory, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function getTotalVisited(this::GeographicMapCellHistory)
        return this.totalVisited
end


function getTotalNotVisited(this::GeographicMapCellHistory)
        return AllBinary.getSize(this) - this.totalVisited
end


function getSize(this::GeographicMapCellHistory)
        return AllBinary.size(this.list)
end


function trackAll(this::GeographicMapCellHistory, list)
        local size::Int32 = AllBinary.size(list)
        AllBinary.ensureCapacity(this.list, size)
        AllBinary.ensureCapacity(this.visitedList, size)
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            geographicMapCellPosition = (AllBinary.get(list, index))
            AllBinary.track(this, geographicMapCellPosition)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function track(this::GeographicMapCellHistory, geographicMapCellPosition)
        if !AllBinary.contains(this.list, geographicMapCellPosition)
            AllBinary.add(this.list, geographicMapCellPosition)
            AllBinary.add(this.visitedList, this.booleanFactory.FALSE)
        end
        nothing
end


function getTracked(this::GeographicMapCellHistory)
        return this.list
end


function getVisited(this::GeographicMapCellHistory)
        return this.visitedList
end


function getAfterIfNotLast(this::GeographicMapCellHistory, geographicMapCellPosition)
        local localList = this.list
        local index::Int32 = AllBinary.indexOf(localList, geographicMapCellPosition)
        if AllBinary.size(localList) > index + Int32(1)
            return (AllBinary.get(localList, index + Int32(1)))
        end
        return geographicMapCellPosition
end


function getFirstUnvisited(this::GeographicMapCellHistory)
        local localList = this.list
        local localVisitedList = this.visitedList
        local size::Int32 = AllBinary.size(localVisitedList)
        local value = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            value = (AllBinary.get(this.visitedList, index))
            if value === this.booleanFactory.FALSE
                return (AllBinary.get(localList, index))
            end
            finally
                index += Int32(1)
            end
            end
        end
        return (AllBinary.get(localList, Int32(0)))
end


function getFirstUnvisitedIndex(this::GeographicMapCellHistory)
        local localVisitedList = this.visitedList
        local size::Int32 = AllBinary.size(localVisitedList)
        local value = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            value = (AllBinary.get(this.visitedList, index))
            if value === this.booleanFactory.FALSE
                return index
            end
            finally
                index += Int32(1)
            end
            end
        end
        return Int32(0)
end


function getInPathButNotTracked(this::GeographicMapCellHistory, pathList)
        local inPathButNotTrackedList = newBasicArrayListD()
        local localList = this.list
        local size::Int32 = AllBinary.size(pathList)
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            geographicMapCellPosition = (AllBinary.get(pathList, index))
            if !AllBinary.contains(localList, geographicMapCellPosition)
                AllBinary.add(inPathButNotTrackedList, geographicMapCellPosition)
            end
            finally
                index += Int32(1)
            end
            end
        end
        return inPathButNotTrackedList
end


function isVisited(this::GeographicMapCellHistory, geographicMapCellPosition)
        local index::Int32 = AllBinary.indexOf(this.list, geographicMapCellPosition)
        if index != -Int32(1)
            local value = (AllBinary.get(this.visitedList, index))
            if value === this.booleanFactory.TRUE
                return true
            end
        else
            nothing
        end
        return false
end


function visit(this::GeographicMapCellHistory, geographicMapCellPosition)
        local index::Int32 = AllBinary.indexOf(this.list, geographicMapCellPosition)
        local value = nothing
        if index != -Int32(1)
            value = (AllBinary.get(this.visitedList, index))
            local TRUE = this.booleanFactory.TRUE
            if value !== TRUE
                AllBinary.set(this.visitedList, index, TRUE)
                this.totalVisited += Int32(1)
                return true
            end
        else
            nothing
        end
        return false
end


function isAllVisited(this::GeographicMapCellHistory)
        if this.totalVisited == AllBinary.getSize(this) - Int32(1)
            return true
        else
            return false
        end
end


function isAllVisited2(this::GeographicMapCellHistory)
        if this.totalVisited == AllBinary.getSize(this)
            return true
        else
            return false
        end
end


function isPortionVisited(this::GeographicMapCellHistory, basicDecimal)
        local size::Int32 = AllBinary.getSize(this)
        local numberRequired::Int32 = (size << AllBinary.getScaledFactor(basicDecimal)) ÷ ((AllBinary.getUnscaled(basicDecimal)) % Int32)
        local numberNotVisited::Int32 = AllBinary.getSize(this) - Int32(1) - this.totalVisited
        if size - numberNotVisited > numberRequired
            return true
        else
            return false
        end
end


function reset(this::GeographicMapCellHistory)
        local localVisitedList = this.visitedList
        local localFalseBoolean = this.booleanFactory.FALSE
        local size::Int32 = AllBinary.size(localVisitedList)
        let
            local index::Int32 = size - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.set(localVisitedList, index, localFalseBoolean)
            finally
                index -= Int32(1)
            end
            end
        end
        this.totalVisited = Int32(0)
        nothing
end


function paintNotVisitedRelativeToPoint(this::GeographicMapCellHistory, graphics, tiledLayer, point)
        local x::Int32 = AllBinary.getX(point) - AllBinary.getXP(tiledLayer)
        local y::Int32 = AllBinary.getY(point) - AllBinary.getYP(tiledLayer)
        if this.halfWidth == Int32(0)
            this.halfWidth = (AllBinary.stringWidth(AllBinary.getFont(graphics), this.MISSED_INFO) >> Int32(1))
        end
        local height::Int32 = Int32(2) * this.fontHeight
        AllBinary.paintXY(this.animation, graphics, x + this.halfWidth, y + (height))
        nothing
end


function paintNotVisited(this::GeographicMapCellHistory, graphics, geographicMapInterface)
        try
            AllBinary.process(this.myFontProcessor, graphics)
            AllBinary.setColor(graphics, this.RED)
            local localVisitedList = this.visitedList
            local size::Int32 = AllBinary.size(localVisitedList)
            local geographicMapCellPosition = nothing
            local isCellVisitedBoolean = nothing
            let
                local index::Int32 = size
                while (index -= Int32(1)) >= Int32(0)
                try
                geographicMapCellPosition = (AllBinary.get(this.list, index))
                isCellVisitedBoolean = (AllBinary.get(localVisitedList, index))
                if !AllBinary.booleanValue(isCellVisitedBoolean)
                    AllBinary.paintNotVisitedRelativeToPoint(this, graphics, AllBinary.getAllBinaryTiledLayer(geographicMapInterface), AllBinary.getPoint(geographicMapCellPosition))
                end
                finally
                end
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "paintNotVisited", e)
        end
        nothing
end


function init(this::GeographicMapCellHistory)
        AllBinary.clear(this.list)
        AllBinary.clear(this.visitedList)
        this.totalVisited = Int32(0)
        nothing
end

