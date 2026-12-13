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
# java-import org.allbinary.logic.NullUtil

# extends GeographicMapCellHistoryProgressBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellHistoryProgress <: JObject
    totalVisitedArray_pGeographicMapCellHistoryProgress::Any
    geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress::Any
    GeographicMapCellHistoryProgress() = new(nothing, nothing)
end


function initFieldsGeographicMapCellHistoryProgress(this::GeographicMapCellHistoryProgress)
    this.totalVisitedArray_pGeographicMapCellHistoryProgress = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY
    this.geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress = staticGet_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(GeographicMapCellHistory)
    nothing
end


function initGeographicMapCellHistoryProgress(this::GeographicMapCellHistoryProgress, geographicMapCellHistoryArray)
        jInitBase(:GeographicMapCellHistoryProgressBase, this)
        initFieldsGeographicMapCellHistoryProgress(this)
        this.geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress = geographicMapCellHistoryArray
        AllBinary.init(this)
        nothing
end

function newGeographicMapCellHistoryProgress(geographicMapCellHistoryArray)
    initializeJavaClass(GeographicMapCellHistoryProgress)
    this = GeographicMapCellHistoryProgress()
    initGeographicMapCellHistoryProgress(this, geographicMapCellHistoryArray)
    this
end


function init(this::GeographicMapCellHistoryProgress)
        this.totalVisitedArray_pGeographicMapCellHistoryProgress = jNewArray(Int32, jArrayLength(this.geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress), Int32(0))
        nothing
end


function isAnyProgress(this::GeographicMapCellHistoryProgress)
        local isProgressing::Bool = false
        local size::Int32 = jArrayLength(this.geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress)
        local currentTotalVisited::Int32 = Int32(0)
        local totalVisited::Int32 = Int32(0)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            totalVisited = AllBinary.getTotalVisited(this.geographicMapCellHistoryArray_pGeographicMapCellHistoryProgress[index + 1])
            currentTotalVisited = this.totalVisitedArray_pGeographicMapCellHistoryProgress[index + 1]
            if currentTotalVisited < totalVisited
                isProgressing = true
                this.totalVisitedArray_pGeographicMapCellHistoryProgress[index + 1] = totalVisited
            end
            finally
                index += Int32(1)
            end
            end
        end
        return isProgressing
end

