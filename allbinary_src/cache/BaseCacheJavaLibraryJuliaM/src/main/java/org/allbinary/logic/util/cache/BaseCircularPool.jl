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
# package org.allbinary.logic.util.cache
# java-import jsinterop.annotations.JsType
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.util.CircularIndexUtil
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsProperty

mutable struct BaseCircularPool <: JObject
    circularIndexUtil::Any
    OBJECT_ARRAY::Any
    BaseCircularPool() = new(nothing, nothing)
end


function initFieldsBaseCircularPool(this::BaseCircularPool)
    this.circularIndexUtil = staticGet_NULL_CIRCULAR_INDEX_UTIL(CircularIndexUtil)
    this.OBJECT_ARRAY = AllBinary.getInstance(NullUtil).NULL_OBJECT_ARRAY
    nothing
end

function initBaseCircularPool(this::BaseCircularPool)
    initFieldsBaseCircularPool(this)
end

function newBaseCircularPool()
    this = BaseCircularPool()
    initBaseCircularPool(this)
    this
end


function getNextInstance(this::BaseCircularPool)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local anyType = this.OBJECT_ARRAY[AllBinary.getIndex(this.circularIndexUtil) + 1]
        AllBinary.next(this.circularIndexUtil)
        return anyType
        finally
            Base.unlock(jLock)
        end
    end
end


function init(this::BaseCircularPool, allBinaryObjectFactoryInterface::jOverloadType(:AllBinaryObjectFactoryInterface))
        AllBinary.setIndex(this.circularIndexUtil, (0 % Int32))
        local size::Int32 = AllBinary.getSize(this.circularIndexUtil)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            this.OBJECT_ARRAY[index + 1] = AllBinary.getInstance(allBinaryObjectFactoryInterface)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getInstance(this::BaseCircularPool, index)
        return this.OBJECT_ARRAY[index + 1]
end

