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
# package org.allbinary.game.init
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.configuration.GameConfigurationCentral
# java-import org.allbinary.game.configuration.event.ChangedGameFeatureListener
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.configuration.feature.MainFeatureFactory
# java-import org.allbinary.game.input.PlatformInputMappingFactory
# java-import org.allbinary.game.input.event.GameKeyEventFactory
# java-import org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory
# java-import org.allbinary.game.resource.ResourceInitialization
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.image.GameFeatureImageCacheFactory
# java-import org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput
# java-import org.allbinary.input.motion.button.BasicTouchInputFactory
# java-import org.allbinary.input.motion.button.CancelTouchButtonInputFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-interfaces BaseGameInitialization GameInitializationInterface

mutable struct BaseGameInitialization <: JObject
    resourceInitializationArray::Any
    portion::Int32
    initialized::Bool
    EARLY_RESOURCES::Int32
    GAME_RESOURCES::Int32
    EARLY_CHANGABLE_RESOURCES::Int32
    GAME_CHANGABLE_RESOURCES::Int32
    gameInitialized::Bool
    allLoaded::Bool
    BaseGameInitialization() = new(nothing, Int32(0), false, Int32(0), Int32(0), Int32(0), Int32(0), false, false)
end

const BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONValue = Ref{Any}(nothing)
const BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONSet = Ref(false)
function staticGet_NULL_BASE_GAME_INITIALIZATION(::Type{BaseGameInitialization})
    if !BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONSet[]
        BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONSet[] = true
        BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONValue[] = AllBinary.newBaseGameInitialization(jNewArray(Any, (0 % Int32), nothing), (0 % Int32))
    end
    BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONValue[]
end
function staticSet_NULL_BASE_GAME_INITIALIZATION(::Type{BaseGameInitialization}, value)
    BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONSet[] = true
    BaseGameInitialization_NULL_BASE_GAME_INITIALIZATIONValue[] = value
end

function initFieldsBaseGameInitialization(this::BaseGameInitialization)
    
    
    
    this.EARLY_RESOURCES = (0 % Int32)
    this.GAME_RESOURCES = (1 % Int32)
    this.EARLY_CHANGABLE_RESOURCES = (2 % Int32)
    this.GAME_CHANGABLE_RESOURCES = (3 % Int32)
    
    
    nothing
end


function initBaseGameInitialization(this::BaseGameInitialization, resourceInitializationArray, portion)
        initFieldsBaseGameInitialization(this)
        this.resourceInitializationArray = resourceInitializationArray
        this.portion = portion
        nothing
end

function newBaseGameInitialization(resourceInitializationArray, portion)
    initializeJavaClass(BaseGameInitialization)
    this = BaseGameInitialization()
    initBaseGameInitialization(this, resourceInitializationArray, portion)
    this
end


function initKey(this::BaseGameInitialization, portion)
        nothing
        nothing
end


function initKeyMapping(this::BaseGameInitialization, abeClientInformation::jOverloadType(:AbeClientInformationInterface), portion)
        if AllBinary.isChangedFeature(AllBinary.getInstance(ChangedGameFeatureListener), AllBinary.getInstance(InputFeatureFactory).INPUT_MAPPING)
            AllBinary.init(AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory)), abeClientInformation)
            AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), (50 % Int32), "Game Keys")
            AllBinary.remove(AllBinary.getInstance(ChangedGameFeatureListener), AllBinary.getInstance(InputFeatureFactory).INPUT_MAPPING)
        end
        nothing
end


function init(this::BaseGameInitialization, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), level)
        local resourceLoadingLevelFactory = AllBinary.getInstance(ResourceLoadingLevelFactory)
        if !AllBinary.isInitialized(this) && (level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_ALL) || level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_EARLY))
            local localPortion::Int32 = (40 % Int32)
            if level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_EARLY)
                localPortion = (8 % Int32)
            end
            AllBinary.setInitialized(this, true)
            AllBinary.initKey(this, AllBinary.getPortion(this))
            AllBinary.initKeyMapping(this, abeClientInformation, AllBinary.getPortion(this))
            AllBinary.init(AllBinary.getInstance(GameKeyEventFactory))
            local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
            AllBinary.addNormalPortion(progressCanvas, localPortion, "Game Key Events")
            AllBinary.init(AllBinary.getInstance(BasicTouchInputFactory), AllBinary.getInputMapping(AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory))))
            AllBinary.getInstance(CancelTouchButtonInputFactory)
            AllBinary.addNormalPortion(progressCanvas, localPortion, "Touch Input")
            AllBinary.init(AllBinary.getInstance(CompleteMotionGestureInputToGameMotionGestureInput))
            AllBinary.addNormalPortion(progressCanvas, localPortion, "Motion Input")
            AllBinary.init(GameFeatureImageCacheFactory)
            AllBinary.addNormalPortion(progressCanvas, localPortion, "Image Cache")
            AllBinary.init(this.resourceInitializationArray[this.EARLY_RESOURCES + 1])
        end
        nothing
end


function resourceInitialization(this::BaseGameInitialization, level)
        local resourceLoadingLevelFactory = AllBinary.getInstance(ResourceLoadingLevelFactory)
        if AllBinary.resourceAnimationChange(this) && level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_EARLY)
            AllBinary.clearResources(this)
            AllBinary.init(this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES + 1])
        end
        if AllBinary.resourceAnimationChange(this) && level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_ALL)
            if this.allLoaded
                AllBinary.clearResources(this)
            end
            if AllBinary.size(AllBinary.getList(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory))) == (0 % Int32)
                AllBinary.init(this.resourceInitializationArray[this.EARLY_CHANGABLE_RESOURCES + 1])
            end
            AllBinary.init(this.resourceInitializationArray[this.GAME_CHANGABLE_RESOURCES + 1])
            this.allLoaded = true
        end
        nothing
end


function resourceAnimationChange(this::BaseGameInitialization)
        local changedGameFeatureListener = AllBinary.getInstance(ChangedGameFeatureListener)
        local gameConfigurationCentral = AllBinary.getInstance(GameConfigurationCentral)
        if AllBinary.isChangedGameConfiguration(changedGameFeatureListener, gameConfigurationCentral.SCALE)
            return true
        end
        if AllBinary.isChangedFeature(AllBinary.getInstance(ChangedGameFeatureListener), AllBinary.getInstance(MainFeatureFactory).STATIC)
            return true
        end
        return false
end


function clearResources(this::BaseGameInitialization)
        this.allLoaded = false
        AllBinary.releaseAll(GameFeatureImageCacheFactory)
        local featuredAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory)
        AllBinary.clear(featuredAnimationInterfaceFactoryInterfaceFactory)
        AllBinary.clear(AllBinary.getInstance(FeaturedResourceRelativeRelationshipFactory))
        nothing
end


function setGameInitialized(this::BaseGameInitialization, gameInitialized)
        this.gameInitialized = gameInitialized
        nothing
end


function isGameInitialized(this::BaseGameInitialization)
        return this.gameInitialized
end


function getPortion(this::BaseGameInitialization)
        return this.portion
end


function setInitialized(this::BaseGameInitialization, initialized)
        this.initialized = initialized
        nothing
end


function isInitialized(this::BaseGameInitialization)
        return this.initialized
end

