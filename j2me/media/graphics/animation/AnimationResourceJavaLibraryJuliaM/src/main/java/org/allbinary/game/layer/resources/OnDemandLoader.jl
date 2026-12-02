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
# package org.allbinary.game.layer.resources
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.MainFeatureFactory
# java-import org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
# java-import org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings

mutable struct OnDemandLoader <: JObject
    onDemandResourcesFactory::Any
    gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory::Any
    resourceAnimationInterfaceFactoryInterfaceFactory::Any
    OnDemandLoader() = new(nothing, nothing, nothing)
end


function initFieldsOnDemandLoader(this::OnDemandLoader)
    
    
    
    nothing
end


function initOnDemandLoader(this::OnDemandLoader, onDemandResourcesFactory::jOverloadType(:OnDemandResourcesFactory), gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory::jOverloadType(:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory), resourceAnimationInterfaceFactoryInterfaceFactory::jOverloadType(:BaseResourceAnimationInterfaceFactoryInterfaceFactory))
        initFieldsOnDemandLoader(this)
        this.onDemandResourcesFactory = onDemandResourcesFactory
        this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
        this.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory
        nothing
end

function newOnDemandLoader(onDemandResourcesFactory::jOverloadType(:OnDemandResourcesFactory), gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory::jOverloadType(:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory), resourceAnimationInterfaceFactoryInterfaceFactory::jOverloadType(:BaseResourceAnimationInterfaceFactoryInterfaceFactory))
    initializeJavaClass(OnDemandLoader)
    this = OnDemandLoader()
    initOnDemandLoader(this, onDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory)
    this
end


function init(this::OnDemandLoader, imageCache::jOverloadType(:ImageCache), level, loadingString)
        local resourceLoadingLevelFactory = AllBinary.getInstance(ResourceLoadingLevelFactory)
        if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(MainFeatureFactory).LOAD_ALL)
            if AllBinary.isInitialized(this.resourceAnimationInterfaceFactoryInterfaceFactory)
                return
            end
            AllBinary.initAll(this, imageCache, loadingString)
        elseif level != AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_ALL)
            local layerPlacementInterfaceBasicArrayListFactoryInterface = AllBinary.getInstance(this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, level)
            AllBinary.initLevel(this, layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString)
        end
        nothing
end


function initAll(this::OnDemandLoader, imageCache::jOverloadType(:ImageCache), loadingString)
        local index::Int32 = (0 % Int32)
        local portion::Int32 = (120 % Int32)
        local onDemandResources = nothing
        let
            local onDemandIndex::Int32 = AllBinary.size(this.onDemandResourcesFactory)
            while (onDemandIndex -= Int32(1)) >= (0 % Int32)
            try
            onDemandResources = AllBinary.remove(this.onDemandResourcesFactory, onDemandIndex)
            if onDemandResources !== staticGet_NULL_ON_DEMAND_RESOURCES(OnDemandResources)
                index = AllBinary.initAt(onDemandResources, imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
            end
            finally
            end
            end
        end
        nothing
end


function initLevel(this::OnDemandLoader, layerPlacementInterfaceBasicArrayListFactoryInterface::jOverloadType(:LayerPlacementInterfaceBasicArrayListFactoryInterface), imageCache::jOverloadType(:ImageCache), level, loadingString)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local portion::Int32 = (120 % Int32)
        local index::Int32 = (0 % Int32)
        local onDemandArray = AllBinary.getOnDemandResources(layerPlacementInterfaceBasicArrayListFactoryInterface)
        AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), commonStrings.START), jArrayLength(onDemandArray))), this, "initLevel")
        local onDemandResources = nothing
        let
            local onDemandIndex::Int32 = jArrayLength(onDemandArray)
            while (onDemandIndex -= Int32(1)) >= (0 % Int32)
            try
            onDemandResources = AllBinary.remove(this.onDemandResourcesFactory, onDemandArray[onDemandIndex + 1])
            if onDemandResources !== staticGet_NULL_ON_DEMAND_RESOURCES(OnDemandResources)
                index = AllBinary.initAt(onDemandResources, imageCache, this.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
            end
            finally
            end
            end
        end
        nothing
end

