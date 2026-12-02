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
# package org.allbinary.game.part
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-import org.allbinary.util.ABHashtable
# java-interfaces CountedLayerInterfaceFactoryPart PartInterface UpdateMyFontInterface

mutable struct CountedLayerInterfaceFactoryPart <: JObject
    updateMyFontProcessor::Any
    myFontProcessor::Any
    animationInterface::Any
    total::Int32
    totalString::Any
    xOffset::Int32
    countedPickedUpLayerInterfaceFactory::Any
    primitiveLongUtil::Any
    CountedLayerInterfaceFactoryPart() = new(nothing, nothing, nothing, Int32(0), nothing, Int32(0), nothing, nothing)
end

const CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYValue = Ref{Any}(nothing)
const CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYSet = Ref(false)
function staticGet_NULL_COUNTED_LAYER_INTERFACE_FACTORY(::Type{CountedLayerInterfaceFactoryPart})
    if !CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYSet[]
        CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYSet[] = true
        CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYValue[] = AllBinary.newCountedLayerInterfaceFactoryPart((0 % Int32), staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory))
    end
    CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYValue[]
end
function staticSet_NULL_COUNTED_LAYER_INTERFACE_FACTORY(::Type{CountedLayerInterfaceFactoryPart}, value)
    CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYSet[] = true
    CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORYValue[] = value
end

function initFieldsCountedLayerInterfaceFactoryPart(this::CountedLayerInterfaceFactoryPart)
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
    
    this.totalString = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    
    this.countedPickedUpLayerInterfaceFactory = staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory)
    
    nothing
end


function initCountedLayerInterfaceFactoryPart(this::CountedLayerInterfaceFactoryPart, total, countedPickedUpLayerInterfaceFactory::jOverloadType(:CountedPickedUpLayerInterfaceFactory))
        initFieldsCountedLayerInterfaceFactoryPart(this)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, (1000 % Int32))
        AllBinary.init(this, total, countedPickedUpLayerInterfaceFactory)
        nothing
end

function newCountedLayerInterfaceFactoryPart(total, countedPickedUpLayerInterfaceFactory::jOverloadType(:CountedPickedUpLayerInterfaceFactory))
    initializeJavaClass(CountedLayerInterfaceFactoryPart)
    this = CountedLayerInterfaceFactoryPart()
    initCountedLayerInterfaceFactoryPart(this, total, countedPickedUpLayerInterfaceFactory)
    this
end


function updateMeasurement(this::CountedLayerInterfaceFactoryPart, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        AllBinary.setXOffset(this, jAdd(AllBinary.charsWidth(font, this.totalString, (0 % Int32), AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)), (AllBinary.getSize(font) >> (1 % Int32))))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function init(this::CountedLayerInterfaceFactoryPart, total, countedPickedUpLayerInterfaceFactory::jOverloadType(:CountedPickedUpLayerInterfaceFactory))
        AllBinary.setCountedPickedUpLayerInterfaceFactory(this, countedPickedUpLayerInterfaceFactory)
        this.total = total
        nothing
end


function getInstance(this::CountedLayerInterfaceFactoryPart, hashtable::jOverloadType(:ABHashtable), x, y, z)
        if this.total > (0 % Int32)
            AllBinary.setTotal(this, this.total - (1 % Int32))
            return AllBinary.getNextInstance(AllBinary.getCountedPickedUpLayerInterfaceFactory(this), hashtable, x, y, z)
        else
            throw(jNewException("Exception", "No more left. Could use a listener to automatically remove"))
        end
end


function getTotal(this::CountedLayerInterfaceFactoryPart)
        return this.total
end


function setTotal(this::CountedLayerInterfaceFactoryPart, total)
        this.total = total
        this.totalString = AllBinary.getCharArray(this.primitiveLongUtil, total)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function paint(this::CountedLayerInterfaceFactoryPart, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        nothing
end


function paintThreed(this::CountedLayerInterfaceFactoryPart, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getAnimationInterface(this::CountedLayerInterfaceFactoryPart)
        return this.animationInterface
end


function setAnimationInterface(this::CountedLayerInterfaceFactoryPart, animationInterface::jOverloadType(:Animation))
        this.animationInterface = animationInterface
        nothing
end


function getXOffset(this::CountedLayerInterfaceFactoryPart)
        return this.xOffset
end


function setXOffset(this::CountedLayerInterfaceFactoryPart, totalStringWidth)
        this.xOffset = totalStringWidth
        nothing
end


function getTotalString(this::CountedLayerInterfaceFactoryPart)
        return this.totalString
end


function getCountedPickedUpLayerInterfaceFactory(this::CountedLayerInterfaceFactoryPart)
        return this.countedPickedUpLayerInterfaceFactory
end


function setCountedPickedUpLayerInterfaceFactory(this::CountedLayerInterfaceFactoryPart, countedPickedUpLayerInterfaceFactory::jOverloadType(:CountedPickedUpLayerInterfaceFactory))
        this.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory
        nothing
end

