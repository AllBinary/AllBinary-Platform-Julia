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
# package org.allbinary.logic.io.path
# java-import org.allbinary.logic.io.file.FilePathData
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonSeps

mutable struct AbPathData <: JObject
    EXTENSION_SEP::Any
    SEPARATORCHAR::UInt16
    SEPARATOR::Any
    AbPathData() = new(nothing, UInt16(0), nothing)
end

const AbPathData_instanceValue = Ref{Any}(nothing)
const AbPathData_instanceSet = Ref(false)
function staticGet_instance(::Type{AbPathData})
    if !AbPathData_instanceSet[]
        AbPathData_instanceSet[] = true
        AbPathData_instanceValue[] = AllBinary.newAbPathData()
    end
    AbPathData_instanceValue[]
end
function staticSet_instance(::Type{AbPathData}, value)
    AbPathData_instanceSet[] = true
    AbPathData_instanceValue[] = value
end

function initFieldsAbPathData(this::AbPathData)
    this.EXTENSION_SEP = AllBinary.getInstance(CommonSeps).PERIOD
    this.SEPARATORCHAR = UInt16('/')
    this.SEPARATOR = AllBinary.getInstance(CommonSeps).FORWARD_SLASH
    nothing
end


function getInstance(::Type{AbPathData})
        return staticGet_instance(AbPathData)
end


function initAbPathData(this::AbPathData)
        initFieldsAbPathData(this)
        nothing
        nothing
end

function newAbPathData()
    initializeJavaClass(AbPathData)
    this = AbPathData()
    initAbPathData(this)
    this
end


function getExtensionIndex(this::AbPathData, filePath)
        local indexOfFileExtensionDelmiter::Int32 = jLastIndexOf(filePath, this.EXTENSION_SEP)
        local indexOfLatDelimiter::Int32 = jLastIndexOf(filePath, this.SEPARATORCHAR)
        if indexOfFileExtensionDelmiter < (0 % Int32)
            return -(1 % Int32)
        end
        if indexOfFileExtensionDelmiter < indexOfLatDelimiter
            return -(1 % Int32)
        end
        return indexOfFileExtensionDelmiter
end


function getExtensionWithDot(this::AbPathData, filePath)
        local indexOfFileExtensionDelmiter::Int32 = AllBinary.getExtensionIndex(this, filePath)
        local extension = AllBinary.getInstance(StringUtil).EMPTY_STRING
        if indexOfFileExtensionDelmiter >= (0 % Int32)
            extension = jSubstring(filePath, indexOfFileExtensionDelmiter)
        end
        return extension
end


function getExtension(this::AbPathData, filePath)
        local indexOfFileExtensionDelmiter::Int32 = AllBinary.getExtensionIndex(this, filePath)
        local extension = AllBinary.getInstance(StringUtil).EMPTY_STRING
        if indexOfFileExtensionDelmiter >= (0 % Int32)
            extension = jSubstring(filePath, indexOfFileExtensionDelmiter + (1 % Int32))
        end
        return extension
end


function getNameFromPath(this::AbPathData, path)
        local endIndex::Int32 = jLastIndexOf(path, this.SEPARATORCHAR)
        if endIndex < (0 % Int32)
            endIndex = jLastIndexOf(path, AllBinary.getInstance(FilePathData).SEPARATORCHAR)
        end
        if endIndex < (0 % Int32)
            return path
        end
        if jLength(path) == endIndex + (1 % Int32)
            categoryName = jSubstring(path, (0 % Int32), endIndex)
            return AllBinary.getNameFromPath(this, categoryName)
        else
            local categoryName = jSubstring(path, endIndex + (1 % Int32))
            return categoryName
        end
end


function removeNameFromPath(this::AbPathData, path)
        local endIndex::Int32 = jLastIndexOf(path, this.SEPARATORCHAR)
        if endIndex < (0 % Int32)
            endIndex = jLastIndexOf(path, AllBinary.getInstance(FilePathData).SEPARATORCHAR)
        end
        if endIndex < (0 % Int32)
            return AllBinary.getInstance(StringUtil).EMPTY_STRING
        end
        if jLength(path) == endIndex + (1 % Int32)
            return AllBinary.removeNameFromPath(this, jSubstring(path, (0 % Int32), endIndex - (1 % Int32)))
        else
            local pathWithoutName = jSubstring(path, (0 % Int32), endIndex)
            return pathWithoutName
        end
end

