#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary
# java-import javax.microedition.lcdui.Displayable
# java-import javax.microedition.lcdui.Form
# java-import javax.microedition.rms.InvalidRecordIDException
# java-import javax.microedition.rms.RecordStore
# java-import javax.microedition.rms.RecordStoreException
# java-import javax.microedition.rms.RecordStoreNotOpenException
# java-import org.allbinary.logic.NullUtil

#SWT
mutable struct TsUtil <: JObject
    TsUtil() = new()
end

const TsUtil_instanceValue = Ref{Any}(nothing)
const TsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{TsUtil})
    if !TsUtil_instanceSet[]
        TsUtil_instanceSet[] = true
        TsUtil_instanceValue[] = AllBinary.newTsUtil()
    end
    TsUtil_instanceValue[]
end
function staticSet_instance(::Type{TsUtil}, value)
    TsUtil_instanceSet[] = true
    TsUtil_instanceValue[] = value
end

function initFieldsTsUtil(this::TsUtil)
    nothing
end

function initTsUtil(this::TsUtil)
    initFieldsTsUtil(this)
end

function newTsUtil()
    this = TsUtil()
    initTsUtil(this)
    this
end


function getInstance(::Type{TsUtil})
        return staticGet_instance(TsUtil)
end


function longBitsToDouble(this::TsUtil, bits)
        return AllBinary.longBitsToDouble(Double, bits)
end


function intBitsToFloat(this::TsUtil, bits)
        return AllBinary.intBitsToFloat(Float, bits)
end


function hashCode(this::TsUtil, anyType)
        return AllBinary.hashCode(anyType)
end


function waitFor(this::TsUtil, any, timeoutMillis)
        local anyType = (any)
        AllBinary.wait(anyType, timeoutMillis)
        nothing
end


function getRecord(this::TsUtil, anyType, recordId)
        local recordStore = (anyType)
        local data = jArrayLocal(Int8, nothing)
        let jMonitorLock = jMonitor(this).lock
        Base.lock(jMonitorLock)
        try
            data = jNewArray(Int8, AllBinary.getRecordSize(recordStore, recordId), Int8(0))
            AllBinary.getRecord(recordStore, recordId, data, (0 % Int32))
        finally
            Base.unlock(jMonitorLock)
        end
    end
        return (jArrayLength(data) < (1 % Int32) ? AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY : data)
end


function compareTo(this::TsUtil, a, b)
        return jCompareTo(a, b)
end


function equalIgnoreCase(this::TsUtil, a, b)
        return jEqualsIgnoreCase(a, b)
end


function equalsNotstring(this::TsUtil, anyType, object2)
        return AllBinary.equals(anyType, object2)
end


function getClassClassLoader(this::TsUtil, anyType)
        return AllBinary.getClassLoader(getClass(anyType))
end


function toNumberFromChar(this::TsUtil, value)
        return jNarrow(Int32, value)
end


function toNumber(this::TsUtil, value)
        return value
end


function getByteArray(this::TsUtil, string)
        return jGetBytes(string)
end


function isItemListener(this::TsUtil, owner::jOverloadType(:Displayable))
        if Base.isa(owner, Form)
            return true
        else
            return false
        end
end


function gc(this::TsUtil)
        AllBinary.gc(System)
        nothing
end

