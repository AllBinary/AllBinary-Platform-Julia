# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.logic.util.cache.BaseBasicArrayListCache
# java-import org.allbinary.util.BasicArrayListS

# extends BaseBasicArrayListCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMapExtractedPathsCacheFactory <: JObject
    maxConcurrentPaths_pBasicGeographicMapExtractedPathsCacheFactory::Int32
    maxPaths_pBasicGeographicMapExtractedPathsCacheFactory::Int32
    BasicGeographicMapExtractedPathsCacheFactory() = new(Int32(0), Int32(0))
end

const BasicGeographicMapExtractedPathsCacheFactory_instanceValue = Ref{Any}(nothing)
const BasicGeographicMapExtractedPathsCacheFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicGeographicMapExtractedPathsCacheFactory})
    if !BasicGeographicMapExtractedPathsCacheFactory_instanceSet[]
        BasicGeographicMapExtractedPathsCacheFactory_instanceSet[] = true
        BasicGeographicMapExtractedPathsCacheFactory_instanceValue[] = AllBinary.newBasicGeographicMapExtractedPathsCacheFactory()
    end
    BasicGeographicMapExtractedPathsCacheFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicGeographicMapExtractedPathsCacheFactory}, value)
    BasicGeographicMapExtractedPathsCacheFactory_instanceSet[] = true
    BasicGeographicMapExtractedPathsCacheFactory_instanceValue[] = value
end

function initFieldsBasicGeographicMapExtractedPathsCacheFactory(this::BasicGeographicMapExtractedPathsCacheFactory)
    
    
    nothing
end


function getInstance(::Type{BasicGeographicMapExtractedPathsCacheFactory})
        return staticGet_instance(BasicGeographicMapExtractedPathsCacheFactory)
end


function initBasicGeographicMapExtractedPathsCacheFactory(this::BasicGeographicMapExtractedPathsCacheFactory)
        jInitBase(:BaseBasicArrayListCache, this)
        initFieldsBasicGeographicMapExtractedPathsCacheFactory(this)
        nothing
        nothing
end

function newBasicGeographicMapExtractedPathsCacheFactory()
    initializeJavaClass(BasicGeographicMapExtractedPathsCacheFactory)
    this = BasicGeographicMapExtractedPathsCacheFactory()
    initBasicGeographicMapExtractedPathsCacheFactory(this)
    this
end


function init(this::BasicGeographicMapExtractedPathsCacheFactory, maxConcurrentPaths, maxPaths)
        if maxConcurrentPaths != this.maxConcurrentPaths_pBasicGeographicMapExtractedPathsCacheFactory
            let
                local index::Int32 = maxConcurrentPaths
                while index >= this.maxConcurrentPaths_pBasicGeographicMapExtractedPathsCacheFactory
                try
                AllBinary.add(this.list, AllBinary.newBasicArrayListS(maxPaths))
                finally
                    index -= Int32(1)
                end
                end
            end
            this.maxConcurrentPaths_pBasicGeographicMapExtractedPathsCacheFactory = maxConcurrentPaths
        end
        this.maxPaths_pBasicGeographicMapExtractedPathsCacheFactory = maxPaths
        nothing
end


function getPaths(this::BasicGeographicMapExtractedPathsCacheFactory)
        if AllBinary.size(this.list) > (0 % Int32)
            return (AllBinary.removeAt(this.list, (0 % Int32)))
        else
            return AllBinary.newBasicArrayListS(this.maxPaths_pBasicGeographicMapExtractedPathsCacheFactory)
        end
end


function release(this::BasicGeographicMapExtractedPathsCacheFactory, list::jOverloadType(:BasicArrayList))
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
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

