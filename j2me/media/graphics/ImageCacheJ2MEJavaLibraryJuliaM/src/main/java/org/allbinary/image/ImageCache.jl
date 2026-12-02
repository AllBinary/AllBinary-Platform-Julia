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
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.TsUtil
# java-import org.allbinary.data.resource.ResourceUtil
# java-import org.allbinary.game.gd.resource.GDResources
# java-import org.allbinary.logic.ABSystemWrapper
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.system.Memory

# extends ImageCacheBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageCache <: JObject
    commonStrings::Any
    tsUtil::Any
    ImageCache() = new(nothing, nothing)
end

const ImageCache_NULL_IMAGE_CACHEValue = Ref{Any}(nothing)
const ImageCache_NULL_IMAGE_CACHESet = Ref(false)
function staticGet_NULL_IMAGE_CACHE(::Type{ImageCache})
    if !ImageCache_NULL_IMAGE_CACHESet[]
        ImageCache_NULL_IMAGE_CACHESet[] = true
        ImageCache_NULL_IMAGE_CACHEValue[] = AllBinary.newImageCache()
    end
    ImageCache_NULL_IMAGE_CACHEValue[]
end
function staticSet_NULL_IMAGE_CACHE(::Type{ImageCache}, value)
    ImageCache_NULL_IMAGE_CACHESet[] = true
    ImageCache_NULL_IMAGE_CACHEValue[] = value
end

function initFieldsImageCache(this::ImageCache)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    nothing
end


function initImageCache(this::ImageCache)
        jInitBase(:ImageCacheBase, this)
        initFieldsImageCache(this)
        nothing
        nothing
end

function newImageCache()
    initializeJavaClass(ImageCache)
    this = ImageCache()
    initImageCache(this)
    this
end


function addListener(this::ImageCache, renderer)
        nothing
        nothing
end


function getIndex(this::ImageCache, key)
        local gdResources = AllBinary.getInstance(GDResources)
        local resourceStringArray = gdResources.resourceStringArray
        local size::Int32 = jArrayLength(resourceStringArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            if resourceStringArray[index + 1] == key
                return index
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "unable to find key: "), AllBinary.toString(AllBinary.getInstance(StringUtil), key))), this, this.commonStrings.RUN)
        throw(jNewException("RuntimeException", ""))
end


function get(this::ImageCache, caller, width, height)
        local foundIndex::Int32 = AllBinary.getIndexWH(this, width, height)
        local image = AllBinary.getFromAvailable(this, foundIndex, width, height)
        if image === staticGet_NULL_IMAGE(NullImage)
            this.volume += width * height
            if this.volume > (32000 % Int32)
                AllBinary.gc(this.tsUtil)
                this.volume = (0 % Int32)
            end
            image = AllBinary.createImage(this, caller, width, height)
            local widths = this.widths
            if this.nextIndex > jArrayLength(widths) - (1 % Int32)
                if foundIndex == -(1 % Int32)
                    foundIndex = this.nextIndex
                    widths[this.nextIndex + 1] = width
                    this.heights[this.nextIndex + 1] = height
                    this.nextIndex += 1
                end
                AllBinary.add(this.listOfList[foundIndex + 1], image)
            end
        end
        return image
end


function getWithKey(this::ImageCache, key)
        local image = AllBinary.getImage(this, key)
        if image === staticGet_NULL_IMAGE(NullImage)
            local resourceUtil = AllBinary.getInstance(ResourceUtil)
            local resourceInputStream = AllBinary.getResourceAsStream(resourceUtil, (key))
            if resourceInputStream === nothing
                throw(jNewException("RuntimeException", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Image resource is not available for key: "), AllBinary.toString(AllBinary.getInstance(StringUtil), key)))))
            end
            try
                image = AllBinary.createImageFromInputStream(this, key, resourceInputStream)
            catch e
                AllBinary.put(this.logUtil, "Exception: Trying Again After GC", this, this.commonStrings.GET, e)
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "InputStream: "), AllBinary.toString(AllBinary.getInstance(StringUtil), resourceInputStream))), this, this.commonStrings.GET)
                AllBinary.gc(this.tsUtil)
                AllBinary.gc(this.tsUtil)
                AllBinary.putF(this.logUtil, AllBinary.getInfo(Memory), this, this.commonStrings.GET)
                AllBinary.sleep(Thread, (100 % Int32))
                image = AllBinary.createImageFromInputStream(this, key, resourceInputStream)
            end
            if AllBinary.isHTML(J2MEUtil)
                nothing
            else
                AllBinary.close(resourceInputStream)
            end
            AllBinary.put(this.hashtable, key, image)
        end
        return image
end


function loadImageForAnimation(this::ImageCache)
        nothing
        nothing
end


function progressEnded(this::ImageCache)
        nothing
        nothing
end


function runTask(this::ImageCache)
        nothing
        nothing
end


function isLazy(this::ImageCache)
        return false
end

