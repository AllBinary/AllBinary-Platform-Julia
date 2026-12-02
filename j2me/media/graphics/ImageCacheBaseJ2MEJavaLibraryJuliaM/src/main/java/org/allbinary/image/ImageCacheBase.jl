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
# package org.allbinary.image
# java-import java.io.InputStream
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct ImageCacheBase <: JObject
    logUtil::Any
    imageFactory::Any
    hashtable::Any
    SIZE::Int32
    widths::Any
    heights::Any
    listOfList::Any
    availableListOfList::Any
    volume::Int32
    nextIndex::Int32
    ImageCacheBase() = new(nothing, nothing, nothing, Int32(0), nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsImageCacheBase(this::ImageCacheBase)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.imageFactory = AllBinary.getInstance(ImageFactory)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.SIZE = (128 % Int32)
    this.widths = jNewArray(Int32, this.SIZE, Int32(0))
    this.heights = jNewArray(Int32, this.SIZE, Int32(0))
    this.listOfList = jNewArray(Any, this.SIZE, nothing)
    this.availableListOfList = jNewArray(Any, this.SIZE, nothing)
    this.volume = (0 % Int32)
    this.nextIndex = (0 % Int32)
    nothing
end


function initImageCacheBase(this::ImageCacheBase)
        initFieldsImageCacheBase(this)
        let
            local index::Int32 = jArrayLength(this.listOfList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            this.listOfList[index + 1] = AllBinary.newBasicArrayListD()
            finally
                index -= Int32(1)
            end
            end
        end
        let
            index = jArrayLength(this.availableListOfList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            this.availableListOfList[index + 1] = AllBinary.newBasicArrayListD()
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

function newImageCacheBase()
    initializeJavaClass(ImageCacheBase)
    this = ImageCacheBase()
    initImageCacheBase(this)
    this
end


function getImage(this::ImageCacheBase, resourceId)
        local imageCanBeNull = AllBinary.get(this.hashtable, resourceId)
        if imageCanBeNull === nothing
            return staticGet_NULL_IMAGE(NullImage)
        end
        return (imageCanBeNull)
end


function releaseAll(this::ImageCacheBase)
        let
            local index::Int32 = jArrayLength(this.listOfList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.clear(this.availableListOfList[index + 1])
            AllBinary.addAllList(this.availableListOfList[index + 1], this.listOfList[index + 1])
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "ImageCache: "), AllBinary.toString(this))), this, "releaseAll")
        nothing
end


function getIndexWH(this::ImageCacheBase, width, height)
        local foundIndex::Int32 = -(1 % Int32)
        local size::Int32 = jArrayLength(this.widths)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            if this.widths[index + 1] == width && this.heights[index + 1] == height
                foundIndex = index
                return foundIndex
            end
            finally
                index += Int32(1)
            end
            end
        end
        return foundIndex
end


function getFromAvailable(this::ImageCacheBase, foundIndex, width, height)
        if foundIndex != -(1 % Int32)
            if AllBinary.size(this.availableListOfList[foundIndex + 1]) > (0 % Int32)
                local list = this.availableListOfList[foundIndex + 1]
                return (AllBinary.removeAt(list, AllBinary.size(list) - (1 % Int32)))
            end
        end
        return staticGet_NULL_IMAGE(NullImage)
end


function get(this::ImageCacheBase, caller, width, height)
        throw(jNewException("RuntimeException", ""))
end


function getWithKey(this::ImageCacheBase, key)
        throw(jNewException("RuntimeException", ""))
end


function createImage(this::ImageCacheBase, caller, width, height)
        return AllBinary.createImage(this.imageFactory, caller, width, height)
end


function createImageFromInputStream(this::ImageCacheBase, key, inputStream::jOverloadType(:InputStream))
        return AllBinary.createImageFromInputStream(this.imageFactory, key, inputStream)
end


function toString(this::ImageCacheBase)
        local stringBuffer = AllBinary.newStringMaker()
        let
            local index::Int32 = this.nextIndex - (1 % Int32)
            while index >= (0 % Int32)
            try
            local width::Int32 = this.widths[index + 1]
            local height::Int32 = this.heights[index + 1]
            local total::Int32 = AllBinary.size(this.listOfList[index + 1])
            local totalAvailable::Int32 = AllBinary.size(this.availableListOfList[index + 1])
            AllBinary.append(stringBuffer, " w: ")
            AllBinary.appendint(stringBuffer, width)
            AllBinary.append(stringBuffer, " h: ")
            AllBinary.appendint(stringBuffer, height)
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).TOTAL_LABEL)
            AllBinary.appendint(stringBuffer, total)
            AllBinary.append(stringBuffer, " available: ")
            AllBinary.appendint(stringBuffer, totalAvailable)
            finally
                index -= Int32(1)
            end
            end
        end
        return AllBinary.toString(stringBuffer)
end


function getHashtableP(this::ImageCacheBase)
        return this.hashtable
end


function init(this::ImageCacheBase, image::jOverloadType(:Image))
        nothing
        nothing
end


function initProgress(this::ImageCacheBase)
        nothing
        nothing
end

