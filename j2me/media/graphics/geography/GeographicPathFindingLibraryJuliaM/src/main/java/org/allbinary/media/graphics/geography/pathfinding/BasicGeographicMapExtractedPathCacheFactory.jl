# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
# java-import org.allbinary.logic.util.cache.BaseBasicArrayListCache
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListS

# extends BaseBasicArrayListCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMapExtractedPathCacheFactory <: JObject
    maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory::Int32
    maxPaths_pBasicGeographicMapExtractedPathCacheFactory::Int32
    BasicGeographicMapExtractedPathCacheFactory() = new(Int32(0), Int32(0))
end

const BasicGeographicMapExtractedPathCacheFactory_instanceValue = Ref{Any}(nothing)
const BasicGeographicMapExtractedPathCacheFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicGeographicMapExtractedPathCacheFactory})
    if !BasicGeographicMapExtractedPathCacheFactory_instanceSet[]
        BasicGeographicMapExtractedPathCacheFactory_instanceSet[] = true
        BasicGeographicMapExtractedPathCacheFactory_instanceValue[] = AllBinary.newBasicGeographicMapExtractedPathCacheFactory()
    end
    BasicGeographicMapExtractedPathCacheFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicGeographicMapExtractedPathCacheFactory}, value)
    BasicGeographicMapExtractedPathCacheFactory_instanceSet[] = true
    BasicGeographicMapExtractedPathCacheFactory_instanceValue[] = value
end

function initFieldsBasicGeographicMapExtractedPathCacheFactory(this::BasicGeographicMapExtractedPathCacheFactory)
    
    
    nothing
end


function getInstance(::Type{BasicGeographicMapExtractedPathCacheFactory})
        return staticGet_instance(BasicGeographicMapExtractedPathCacheFactory)
end


function initBasicGeographicMapExtractedPathCacheFactory(this::BasicGeographicMapExtractedPathCacheFactory)
        jInitBase(:BaseBasicArrayListCache, this)
        initFieldsBasicGeographicMapExtractedPathCacheFactory(this)
        nothing
        nothing
end

function newBasicGeographicMapExtractedPathCacheFactory()
    initializeJavaClass(BasicGeographicMapExtractedPathCacheFactory)
    this = BasicGeographicMapExtractedPathCacheFactory()
    initBasicGeographicMapExtractedPathCacheFactory(this)
    this
end


function init(this::BasicGeographicMapExtractedPathCacheFactory, maxConcurrentPaths, maxPaths)
        if maxConcurrentPaths != this.maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory
            let
                local index::Int32 = maxConcurrentPaths
                while index >= this.maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory
                try
                AllBinary.add(this.list, AllBinary.newBasicArrayListS(maxPaths))
                finally
                    index -= Int32(1)
                end
                end
            end
            this.maxConcurrentPaths_pBasicGeographicMapExtractedPathCacheFactory = maxConcurrentPaths
        end
        this.maxPaths_pBasicGeographicMapExtractedPathCacheFactory = maxPaths
        nothing
end


function getPath(this::BasicGeographicMapExtractedPathCacheFactory)
        if AllBinary.size(this.list) > (0 % Int32)
            return (AllBinary.removeAt(this.list, (0 % Int32)))
        else
            return AllBinary.newBasicArrayListS(this.maxPaths_pBasicGeographicMapExtractedPathCacheFactory)
        end
end


function release(this::BasicGeographicMapExtractedPathCacheFactory, list::jOverloadType(:BasicArrayList))
        AllBinary.clear(list)
        AllBinary.add(this.list, list)
        nothing
end

