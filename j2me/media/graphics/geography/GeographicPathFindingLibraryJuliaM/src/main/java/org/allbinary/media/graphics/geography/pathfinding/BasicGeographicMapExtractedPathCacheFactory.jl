# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

# extends BaseBasicArrayListCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMapExtractedPathCacheFactory <: JObject
    maxConcurrentPaths::Int32
    maxPaths::Int32
    BasicGeographicMapExtractedPathCacheFactory() = new()
end

const BasicGeographicMapExtractedPathCacheFactory_instanceValue = Ref{Any}(nothing)
const BasicGeographicMapExtractedPathCacheFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicGeographicMapExtractedPathCacheFactory})
    if !BasicGeographicMapExtractedPathCacheFactory_instanceSet[]
        BasicGeographicMapExtractedPathCacheFactory_instanceSet[] = true
        BasicGeographicMapExtractedPathCacheFactory_instanceValue[] = newBasicGeographicMapExtractedPathCacheFactory()
    end
    BasicGeographicMapExtractedPathCacheFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicGeographicMapExtractedPathCacheFactory}, value)
    BasicGeographicMapExtractedPathCacheFactory_instanceSet[] = true
    BasicGeographicMapExtractedPathCacheFactory_instanceValue[] = value
end

function initFieldsBasicGeographicMapExtractedPathCacheFactory(this::BasicGeographicMapExtractedPathCacheFactory)
    this.maxConcurrentPaths = Int32(0)
    this.maxPaths = Int32(0)
    this.maxConcurrentPaths = Int32(0)
    this.maxPaths = Int32(0)
    nothing
end


function getInstance(::Type{BasicGeographicMapExtractedPathCacheFactory})
        return staticGet_instance(BasicGeographicMapExtractedPathCacheFactory)
end


function initBasicGeographicMapExtractedPathCacheFactory(this::BasicGeographicMapExtractedPathCacheFactory)
        initBaseBasicArrayListCache(this)
        initFieldsBasicGeographicMapExtractedPathCacheFactory(this)
        nothing
        nothing
end

function newBasicGeographicMapExtractedPathCacheFactory()
    this = BasicGeographicMapExtractedPathCacheFactory()
    initBasicGeographicMapExtractedPathCacheFactory(this)
    this
end


function init(this::BasicGeographicMapExtractedPathCacheFactory, maxConcurrentPaths, maxPaths)
        if maxConcurrentPaths != this.maxConcurrentPaths
            let
                local index::Int32 = maxConcurrentPaths
                while index >= this.maxConcurrentPaths
                try
                AllBinary.add(this.list, newBasicArrayListS(maxPaths))
                finally
                    index -= Int32(1)
                end
                end
            end
            this.maxConcurrentPaths = maxConcurrentPaths
        end
        this.maxPaths = maxPaths
        nothing
end


function getPath(this::BasicGeographicMapExtractedPathCacheFactory)
        if AllBinary.size(this.list) > Int32(0)
            return (AllBinary.removeAt(this.list, Int32(0)))
        else
            return newBasicArrayListS(this.maxPaths)
        end
end


function release(this::BasicGeographicMapExtractedPathCacheFactory, list)
        AllBinary.clear(list)
        AllBinary.add(this.list, list)
        nothing
end

