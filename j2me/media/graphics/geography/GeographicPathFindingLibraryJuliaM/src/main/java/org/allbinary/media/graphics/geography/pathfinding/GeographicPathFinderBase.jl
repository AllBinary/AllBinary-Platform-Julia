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

mutable struct GeographicPathFinderBase <: JObject
    commonStrings::Any
    GeographicPathFinderBase() = new()
end

const GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue = Ref{Any}(nothing)
const GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet = Ref(false)
function staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE(::Type{GeographicPathFinderBase})
    if !GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet[]
        GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet[] = true
        GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue[] = newGeographicPathFinderBase()
    end
    GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue[]
end
function staticSet_NULL_GEOGRAPHIC_PATH_FINDER_BASE(::Type{GeographicPathFinderBase}, value)
    GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet[] = true
    GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue[] = value
end

function initFieldsGeographicPathFinderBase(this::GeographicPathFinderBase)
    this.commonStrings = nothing
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initGeographicPathFinderBase(this::GeographicPathFinderBase)
    initFieldsGeographicPathFinderBase(this)
end

function newGeographicPathFinderBase()
    this = GeographicPathFinderBase()
    initGeographicPathFinderBase(this)
    this
end


function searchTotalPath(this::GeographicPathFinderBase, startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        throw(jNewException("RuntimeException", ""))
end


function searchTotalPathN(this::GeographicPathFinderBase, startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        throw(jNewException("RuntimeException", ""))
end

