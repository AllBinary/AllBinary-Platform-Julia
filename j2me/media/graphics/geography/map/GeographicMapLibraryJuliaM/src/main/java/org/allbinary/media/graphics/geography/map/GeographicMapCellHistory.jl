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
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.text.TextAnimation
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.logic.math.BasicDecimal
# java-interfaces GeographicMapCellHistory UpdateMyFontInterface

mutable struct GeographicMapCellHistory <: JObject
    logUtil::Any
    booleanFactory_pGeographicMapCellHistory::Any
    list_pGeographicMapCellHistory::Any
    visitedList_pGeographicMapCellHistory::Any
    MISSED_INFO_pGeographicMapCellHistory::Any
    animation_pGeographicMapCellHistory::Any
    myFontProcessor_pGeographicMapCellHistory::Any
    totalVisited_pGeographicMapCellHistory::Int32
    halfWidth_pGeographicMapCellHistory::Int32
    fontHeight_pGeographicMapCellHistory::Int32
    RED_pGeographicMapCellHistory::Int32
    GeographicMapCellHistory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0))
end

const GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue = Ref{Any}(nothing)
const GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet = Ref(false)
function staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(::Type{GeographicMapCellHistory})
    if !GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[]
        GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[] = true
        GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[]
end
function staticSet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(::Type{GeographicMapCellHistory}, value)
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYSet[] = true
    GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAYValue[] = value
end

function initFieldsGeographicMapCellHistory(this::GeographicMapCellHistory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.booleanFactory_pGeographicMapCellHistory = AllBinary.getInstance(BooleanFactory)
    
    
    this.MISSED_INFO_pGeographicMapCellHistory = "Missed"
    this.animation_pGeographicMapCellHistory = AllBinary.newTextAnimation(this.MISSED_INFO_pGeographicMapCellHistory, AllBinary.getInstance(AnimationBehavior))
    this.myFontProcessor_pGeographicMapCellHistory = AllBinary.newUpdateMyFontProcessor(this)
    
    this.halfWidth_pGeographicMapCellHistory = (0 % Int32)
    this.fontHeight_pGeographicMapCellHistory = (0 % Int32)
    this.RED_pGeographicMapCellHistory = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED)
    nothing
end


function initGeographicMapCellHistory(this::GeographicMapCellHistory)
        initFieldsGeographicMapCellHistory(this)
        this.list_pGeographicMapCellHistory = AllBinary.newBasicArrayListD()
        this.visitedList_pGeographicMapCellHistory = AllBinary.newBasicArrayListD()
        AllBinary.init(this)
        nothing
end

function newGeographicMapCellHistory()
    initializeJavaClass(GeographicMapCellHistory)
    this = GeographicMapCellHistory()
    initGeographicMapCellHistory(this)
    this
end


function updateMeasurement(this::GeographicMapCellHistory, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight_pGeographicMapCellHistory = AllBinary.getHeight(font)
        this.myFontProcessor_pGeographicMapCellHistory = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function getTotalVisited(this::GeographicMapCellHistory)
        return this.totalVisited_pGeographicMapCellHistory
end


function getTotalNotVisited(this::GeographicMapCellHistory)
        return AllBinary.getSize(this) - this.totalVisited_pGeographicMapCellHistory
end


function getSize(this::GeographicMapCellHistory)
        return AllBinary.size(this.list_pGeographicMapCellHistory)
end


function trackAll(this::GeographicMapCellHistory, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        AllBinary.ensureCapacity(this.list_pGeographicMapCellHistory, size)
        AllBinary.ensureCapacity(this.visitedList_pGeographicMapCellHistory, size)
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = (0 % Int32)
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


function track(this::GeographicMapCellHistory, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        if !AllBinary.contains(this.list_pGeographicMapCellHistory, geographicMapCellPosition)
            AllBinary.add(this.list_pGeographicMapCellHistory, geographicMapCellPosition)
            AllBinary.add(this.visitedList_pGeographicMapCellHistory, this.booleanFactory_pGeographicMapCellHistory.FALSE)
        end
        nothing
end


function getTracked(this::GeographicMapCellHistory)
        return this.list_pGeographicMapCellHistory
end


function getVisited(this::GeographicMapCellHistory)
        return this.visitedList_pGeographicMapCellHistory
end


function getAfterIfNotLast(this::GeographicMapCellHistory, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local localList = this.list_pGeographicMapCellHistory
        local index::Int32 = AllBinary.indexOf(localList, geographicMapCellPosition)
        if AllBinary.size(localList) > index + (1 % Int32)
            return (AllBinary.get(localList, index + (1 % Int32)))
        end
        return geographicMapCellPosition
end


function getFirstUnvisited(this::GeographicMapCellHistory)
        local localList = this.list_pGeographicMapCellHistory
        local localVisitedList = this.visitedList_pGeographicMapCellHistory
        local size::Int32 = AllBinary.size(localVisitedList)
        local value = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            value = (AllBinary.get(this.visitedList_pGeographicMapCellHistory, index))
            if value === this.booleanFactory_pGeographicMapCellHistory.FALSE
                return (AllBinary.get(localList, index))
            end
            finally
                index += Int32(1)
            end
            end
        end
        return (AllBinary.get(localList, (0 % Int32)))
end


function getFirstUnvisitedIndex(this::GeographicMapCellHistory)
        local localVisitedList = this.visitedList_pGeographicMapCellHistory
        local size::Int32 = AllBinary.size(localVisitedList)
        local value = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            value = (AllBinary.get(this.visitedList_pGeographicMapCellHistory, index))
            if value === this.booleanFactory_pGeographicMapCellHistory.FALSE
                return index
            end
            finally
                index += Int32(1)
            end
            end
        end
        return (0 % Int32)
end


function getInPathButNotTracked(this::GeographicMapCellHistory, pathList::jOverloadType(:BasicArrayList))
        local inPathButNotTrackedList = AllBinary.newBasicArrayListD()
        local localList = this.list_pGeographicMapCellHistory
        local size::Int32 = AllBinary.size(pathList)
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = (0 % Int32)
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


function isVisited(this::GeographicMapCellHistory, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local index::Int32 = AllBinary.indexOf(this.list_pGeographicMapCellHistory, geographicMapCellPosition)
        if index != -(1 % Int32)
            local value = (AllBinary.get(this.visitedList_pGeographicMapCellHistory, index))
            if value === this.booleanFactory_pGeographicMapCellHistory.TRUE
                return true
            end
        else
            nothing
        end
        return false
end


function visit(this::GeographicMapCellHistory, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local index::Int32 = AllBinary.indexOf(this.list_pGeographicMapCellHistory, geographicMapCellPosition)
        local value = nothing
        if index != -(1 % Int32)
            value = (AllBinary.get(this.visitedList_pGeographicMapCellHistory, index))
            local TRUE = this.booleanFactory_pGeographicMapCellHistory.TRUE
            if value !== TRUE
                AllBinary.set(this.visitedList_pGeographicMapCellHistory, index, TRUE)
                this.totalVisited_pGeographicMapCellHistory += Int32(1)
                return true
            end
        else
            nothing
        end
        return false
end


function isAllVisited(this::GeographicMapCellHistory)
        if this.totalVisited_pGeographicMapCellHistory == AllBinary.getSize(this) - (1 % Int32)
            return true
        else
            return false
        end
end


function isAllVisited2(this::GeographicMapCellHistory)
        if this.totalVisited_pGeographicMapCellHistory == AllBinary.getSize(this)
            return true
        else
            return false
        end
end


function isPortionVisited(this::GeographicMapCellHistory, basicDecimal::jOverloadType(:BasicDecimal))
        local size::Int32 = AllBinary.getSize(this)
        local numberRequired::Int32 = jDivide((size << AllBinary.getScaledFactor(basicDecimal)), jNarrow(Int32, AllBinary.getUnscaled(basicDecimal)))
        local numberNotVisited::Int32 = AllBinary.getSize(this) - (1 % Int32) - this.totalVisited_pGeographicMapCellHistory
        if size - numberNotVisited > numberRequired
            return true
        else
            return false
        end
end


function reset(this::GeographicMapCellHistory)
        local localVisitedList = this.visitedList_pGeographicMapCellHistory
        local localFalseBoolean = this.booleanFactory_pGeographicMapCellHistory.FALSE
        local size::Int32 = AllBinary.size(localVisitedList)
        let
            local index::Int32 = size - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.set(localVisitedList, index, localFalseBoolean)
            finally
                index -= Int32(1)
            end
            end
        end
        this.totalVisited_pGeographicMapCellHistory = (0 % Int32)
        nothing
end


function paintNotVisitedRelativeToPoint(this::GeographicMapCellHistory, graphics::jOverloadType(:Graphics), tiledLayer::jOverloadType(:AllBinaryTiledLayer), point::jOverloadType(:GPoint))
        local x::Int32 = AllBinary.getX(point) - AllBinary.getXP(tiledLayer)
        local y::Int32 = AllBinary.getY(point) - AllBinary.getYP(tiledLayer)
        if this.halfWidth_pGeographicMapCellHistory == (0 % Int32)
            this.halfWidth_pGeographicMapCellHistory = (AllBinary.stringWidth(AllBinary.getFont(graphics), this.MISSED_INFO_pGeographicMapCellHistory) >> (1 % Int32))
        end
        local height::Int32 = (2 % Int32) * this.fontHeight_pGeographicMapCellHistory
        AllBinary.paintXY(this.animation_pGeographicMapCellHistory, graphics, x + this.halfWidth_pGeographicMapCellHistory, y + (height))
        nothing
end


function paintNotVisited(this::GeographicMapCellHistory, graphics::jOverloadType(:Graphics), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        try
            AllBinary.process(this.myFontProcessor_pGeographicMapCellHistory, graphics)
            AllBinary.setColor(graphics, this.RED_pGeographicMapCellHistory)
            local localVisitedList = this.visitedList_pGeographicMapCellHistory
            local size::Int32 = AllBinary.size(localVisitedList)
            local geographicMapCellPosition = nothing
            local isCellVisitedBoolean = nothing
            let
                local index::Int32 = size
                while (index -= Int32(1)) >= (0 % Int32)
                try
                geographicMapCellPosition = (AllBinary.get(this.list_pGeographicMapCellHistory, index))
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
        AllBinary.clear(this.list_pGeographicMapCellHistory)
        AllBinary.clear(this.visitedList_pGeographicMapCellHistory)
        this.totalVisited_pGeographicMapCellHistory = (0 % Int32)
        nothing
end

