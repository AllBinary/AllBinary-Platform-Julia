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
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.image.AnimationFactoryImageScaleUtil
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-interfaces BaseImageAnimationFactory AnimationInterfaceFactoryInterface

mutable struct BaseImageAnimationFactory <: JObject
    animationFactoryImageScaleUtil::Any
    image::Any
    animationBehaviorFactory::Any
    sequenceArray::Any
    animationFactoryInitializationVisitor::Any
    scaleProperties::Any
    BaseImageAnimationFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBaseImageAnimationFactory(this::BaseImageAnimationFactory)
    this.animationFactoryImageScaleUtil = AllBinary.getInstance(AnimationFactoryImageScaleUtil)
    
    
    
    
    this.scaleProperties = staticGet_instance(ScaleProperties)
    nothing
end


function createFactoryBase(::Type{BaseImageAnimationFactory}, image::jOverloadType(:Image), sequenceArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newBaseImageAnimationFactory(image, sequenceArray, width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function initBaseImageAnimationFactory(this::BaseImageAnimationFactory, image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        initFieldsBaseImageAnimationFactory(this)
        this.animationFactoryInitializationVisitor = AllBinary.newAnimationFactoryInitializationVisitor()
        this.image = image
        this.animationFactoryInitializationVisitor.width = width
        this.animationFactoryInitializationVisitor.height = height
        this.animationBehaviorFactory = animationBehaviorFactory
        this.sequenceArray = sequenceArray
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        nothing
end

function newBaseImageAnimationFactory(image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(BaseImageAnimationFactory)
    this = BaseImageAnimationFactory()
    initBaseImageAnimationFactory(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
    this
end


function getInstance(this::BaseImageAnimationFactory, instanceId)
        return AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), instanceId)
end


function getImage(this::BaseImageAnimationFactory)
        return this.image
end


function getSequenceArray(this::BaseImageAnimationFactory)
        return this.sequenceArray
end


function setInitialScale(this::BaseImageAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        this.scaleProperties = scaleProperties
        if this.scaleProperties.shouldScale
            this.scaleProperties.scaleWidth = jNarrow(Int32, (this.animationFactoryInitializationVisitor.width * this.scaleProperties.scaleX))
            this.scaleProperties.scaleHeight = jNarrow(Int32, (this.animationFactoryInitializationVisitor.height * this.scaleProperties.scaleY))
        else
            nothing
        end
        nothing
end


function getAnimationFactoryInitializationVisitorP(this::BaseImageAnimationFactory)
        return this.animationFactoryInitializationVisitor
end


function getScalePropertiesP(this::BaseImageAnimationFactory)
        return this.scaleProperties
end


function toString(this::BaseImageAnimationFactory)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.toString(this))
        AllBinary.append(stringBuffer, commonLabels.HEIGHT_LABEL)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getHeight(this.image)))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.toString(this.animationFactoryInitializationVisitor))
        return AllBinary.toString(stringBuffer)
end

