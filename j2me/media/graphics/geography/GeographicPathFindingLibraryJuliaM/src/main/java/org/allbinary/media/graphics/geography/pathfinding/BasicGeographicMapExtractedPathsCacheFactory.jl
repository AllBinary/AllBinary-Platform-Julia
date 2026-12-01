# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

# extends BaseBasicArrayListCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMapExtractedPathsCacheFactory <: JObject
    maxConcurrentPaths::Int32
    maxPaths::Int32
    BasicGeographicMapExtractedPathsCacheFactory() = new()
end

const BasicGeographicMapExtractedPathsCacheFactory_instanceValue = Ref{Any}(nothing)
const BasicGeographicMapExtractedPathsCacheFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicGeographicMapExtractedPathsCacheFactory})
    if !BasicGeographicMapExtractedPathsCacheFactory_instanceSet[]
        BasicGeographicMapExtractedPathsCacheFactory_instanceSet[] = true
        BasicGeographicMapExtractedPathsCacheFactory_instanceValue[] = newBasicGeographicMapExtractedPathsCacheFactory()
    end
    BasicGeographicMapExtractedPathsCacheFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicGeographicMapExtractedPathsCacheFactory}, value)
    BasicGeographicMapExtractedPathsCacheFactory_instanceSet[] = true
    BasicGeographicMapExtractedPathsCacheFactory_instanceValue[] = value
end

function initFieldsBasicGeographicMapExtractedPathsCacheFactory(this::BasicGeographicMapExtractedPathsCacheFactory)
    this.maxConcurrentPaths = Int32(0)
    this.maxPaths = Int32(0)
    this.maxConcurrentPaths = Int32(0)
    this.maxPaths = Int32(0)
    nothing
end


function getInstance(::Type{BasicGeographicMapExtractedPathsCacheFactory})
        return staticGet_instance(BasicGeographicMapExtractedPathsCacheFactory)
end


function initBasicGeographicMapExtractedPathsCacheFactory(this::BasicGeographicMapExtractedPathsCacheFactory)
        initBaseBasicArrayListCache(this)
        initFieldsBasicGeographicMapExtractedPathsCacheFactory(this)
        nothing
        nothing
end

function newBasicGeographicMapExtractedPathsCacheFactory()
    this = BasicGeographicMapExtractedPathsCacheFactory()
    initBasicGeographicMapExtractedPathsCacheFactory(this)
    this
end


function init(this::BasicGeographicMapExtractedPathsCacheFactory, maxConcurrentPaths, maxPaths)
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


function getPaths(this::BasicGeographicMapExtractedPathsCacheFactory)
        if AllBinary.size(this.list) > Int32(0)
            return (AllBinary.removeAt(this.list, Int32(0)))
        else
            return newBasicArrayListS(this.maxPaths)
        end
end


function release(this::BasicGeographicMapExtractedPathsCacheFactory, list)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.release(AllBinary.getInstance(BasicGeographicMapExtractedPathCacheFactory), (AllBinary.get(list, index)))
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.clear(list)
        AllBinary.add(this.list, list)
        nothing
end

