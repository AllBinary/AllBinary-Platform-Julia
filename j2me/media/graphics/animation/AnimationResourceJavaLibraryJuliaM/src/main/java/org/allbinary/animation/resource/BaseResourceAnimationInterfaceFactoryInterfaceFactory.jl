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
# package org.allbinary.animation.resource
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ABHashtable
# java-interfaces BaseResourceAnimationInterfaceFactoryInterfaceFactory FeatureResourceAnimationInterfaceFactoryInterface

mutable struct BaseResourceAnimationInterfaceFactoryInterfaceFactory <: JObject
    logUtil::Any
    commonStrings::Any
    hashtable::Any
    rectangleHashtable::Any
    rectangleArrayOfArraysHashtable::Any
    name::Any
    initialized::Bool
    BaseResourceAnimationInterfaceFactoryInterfaceFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, false)
end


function initFieldsBaseResourceAnimationInterfaceFactoryInterfaceFactory(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    
    nothing
end


function initBaseResourceAnimationInterfaceFactoryInterfaceFactory(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, name, hashtable::jOverloadType(:ABHashtable), rectangleHashtable::jOverloadType(:ABHashtable), rectangleArrayHashtable::jOverloadType(:ABHashtable))
        initFieldsBaseResourceAnimationInterfaceFactoryInterfaceFactory(this)
        this.hashtable = hashtable
        this.rectangleHashtable = rectangleHashtable
        this.rectangleArrayOfArraysHashtable = rectangleArrayHashtable
        this.name = name
        nothing
end

function newBaseResourceAnimationInterfaceFactoryInterfaceFactory(name, hashtable::jOverloadType(:ABHashtable), rectangleHashtable::jOverloadType(:ABHashtable), rectangleArrayHashtable::jOverloadType(:ABHashtable))
    initializeJavaClass(BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    this = BaseResourceAnimationInterfaceFactoryInterfaceFactory()
    initBaseResourceAnimationInterfaceFactoryInterfaceFactory(this, name, hashtable, rectangleHashtable, rectangleArrayHashtable)
    this
end


function getName(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return this.name
end


function init(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, level)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Available List of Animations: "), AllBinary.toString(this.hashtable))), this, commonStrings.INIT)
        AllBinary.setInitialized(this, true)
        nothing
end


function initImageCache(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        nothing
        nothing
end


function add(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource, animationInterfaceFactoryInterface::jOverloadType(:BasicAnimationInterfaceFactoryInterface))
        if AllBinary.containsKey(this.hashtable, (resource))
            throw(jNewException("Exception", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Resource Already Created: "), resource))))
        end
        AllBinary.put(this.hashtable, resource, animationInterfaceFactoryInterface)
        nothing
end


function getBasicAnimationInterfaceFactoryInstance(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource)
        local basicAnimationInterfaceFactoryInterfaceCanBeNull = AllBinary.get(this.hashtable, resource)
        if basicAnimationInterfaceFactoryInterfaceCanBeNull === nothing
            return staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY(NullAnimationFactory)
        end
        return (basicAnimationInterfaceFactoryInterfaceCanBeNull)
end


function getRectangle(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource)
        local rectangleCanBeNull = AllBinary.get(this.rectangleHashtable, resource)
        if rectangleCanBeNull === nothing
            return staticGet_SINGLETON(RectangleFactory)
        end
        return (rectangleCanBeNull)
end


function addRectangle(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource, rectangle::jOverloadType(:Rectangle))
        AllBinary.put(this.rectangleHashtable, resource, rectangle)
        nothing
end


function getRectangleArrayOfArrays(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource)
        local valueCanBeNull = AllBinary.get(this.rectangleArrayOfArraysHashtable, resource)
        if valueCanBeNull !== nothing
            local rectangleArrayOfArrays = (valueCanBeNull)
            return rectangleArrayOfArrays
        else
            return staticGet_ARRAY_OF_ARRAYS(RectangleFactory)
        end
end


function addRectangleArrayOfArrays(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, resource, rectangleArrayOfArrays)
        AllBinary.put(this.rectangleArrayOfArraysHashtable, resource, rectangleArrayOfArrays)
        nothing
end


function isFeature(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return false
end


function isLoadingLevel(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, level)
        local resourceLoadingLevelFactory = AllBinary.getInstance(ResourceLoadingLevelFactory)
        if level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_ALL)
            return true
        else
            return false
        end
end


function toString(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), getName(getClass(this))), AllBinary.getInstance(CommonSeps).SEMICOLON), AllBinary.getInstance(CommonSeps).SPACE), this.name))
end


function getHashtable(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return this.hashtable
end


function getRectangleHashtable(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return this.rectangleHashtable
end


function getRectangleArrayOfArraysHashtable(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return this.rectangleArrayOfArraysHashtable
end


function setInitialized(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory, initialized)
        this.initialized = initialized
        nothing
end


function isInitialized(this::BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        return this.initialized
end

