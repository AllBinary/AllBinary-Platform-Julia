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
# package org.allbinary.game.resource
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureControlledInterface
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct FeaturedResourceFactory <: JObject
    logUtil::Any
    list::Any
    commonStrings::Any
    ANIMATION_FEATURES::Any
    IMAGE_LABEL::Any
    IMAGE_GRAPHICS_ARRAY::Any
    IMAGE_GRAPHICS_ROTATION::Any
    SPRITE_QUARTER::Any
    SPRITE_FULL::Any
    IS_LOADING_LEVEL_LABEL::Any
    IS_FEATURE::Any
    GAME_FEATURE_CONTROLLED::Any
    FeaturedResourceFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsFeaturedResourceFactory(this::FeaturedResourceFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.list = AllBinary.newBasicArrayListD()
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.ANIMATION_FEATURES = "Animation Features: Vector: "
    this.IMAGE_LABEL = " Image: "
    this.IMAGE_GRAPHICS_ARRAY = "Image Array: "
    this.IMAGE_GRAPHICS_ROTATION = "Image Rotate: "
    this.SPRITE_QUARTER = " Sprite Quarter: "
    this.SPRITE_FULL = " Sprite Full: "
    this.IS_LOADING_LEVEL_LABEL = " isLoadingLevel "
    this.IS_FEATURE = " isFeature: "
    this.GAME_FEATURE_CONTROLLED = "GameFeatureControlledInterface: "
    nothing
end


function initFeaturedResourceFactory(this::FeaturedResourceFactory)
        initFieldsFeaturedResourceFactory(this)
        nothing
        nothing
end

function newFeaturedResourceFactory()
    initializeJavaClass(FeaturedResourceFactory)
    this = FeaturedResourceFactory()
    initFeaturedResourceFactory(this)
    this
end


function init(this::FeaturedResourceFactory, level)
        local size::Int32 = AllBinary.size(this.list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local featureInterface = (this.list.objectArray[index + 1])
            local isLoadingLevel::Bool = AllBinary.isLoadingLevel(featureInterface, level)
            local isFeature::Bool = AllBinary.isFeature(featureInterface)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendboolean(AllBinary.append(AllBinary.appendboolean(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.GAME_FEATURE_CONTROLLED), AllBinary.toString(featureInterface)), this.IS_LOADING_LEVEL_LABEL), AllBinary.getLevelString(AllBinary.getInstance(ResourceLoadingLevelFactory), level)), AllBinary.getInstance(CommonSeps).COLON_SEP), isLoadingLevel), this.IS_FEATURE), isFeature)), this, this.commonStrings.INIT)
            if isLoadingLevel && isFeature
                AllBinary.init(featureInterface, level)
            end
            finally
                index += Int32(1)
            end
            end
        end
        local features = AllBinary.getInstance(Features)
        local graphicsFeatureFactory = AllBinary.getInstance(GraphicsFeatureFactory)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, this.ANIMATION_FEATURES)
        AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.VECTOR_GRAPHICS))
        AllBinary.append(stringBuffer, this.IMAGE_LABEL)
        AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_GRAPHICS))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.INIT)
        if AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_GRAPHICS)
            AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
            AllBinary.append(stringBuffer, this.IMAGE_GRAPHICS_ARRAY)
            AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
            AllBinary.append(stringBuffer, this.IMAGE_GRAPHICS_ROTATION)
            AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
            AllBinary.append(stringBuffer, this.SPRITE_QUARTER)
            AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
            AllBinary.append(stringBuffer, this.SPRITE_FULL)
            AllBinary.appendboolean(stringBuffer, AllBinary.isFeature(features, graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.INIT)
        end
        nothing
end


function clear(this::FeaturedResourceFactory)
        AllBinary.clear(this.list)
        nothing
end


function add(this::FeaturedResourceFactory, featureInterface::jOverloadType(:GameFeatureControlledInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).START_LABEL), AllBinary.toString(AllBinary.getInstance(StringUtil), featureInterface))), this, this.commonStrings.ADD)
        AllBinary.add(this.list, featureInterface)
        nothing
end


function getList(this::FeaturedResourceFactory)
        return this.list
end

