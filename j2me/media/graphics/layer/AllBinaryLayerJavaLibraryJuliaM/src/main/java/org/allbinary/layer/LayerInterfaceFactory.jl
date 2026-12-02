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
# package org.allbinary.layer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil

mutable struct LayerInterfaceFactory <: JObject
    logUtil::Any
    list::Any
    HASHTABLE_LABEL::Any
    LayerInterfaceFactory() = new(nothing, nothing, nothing)
end

const LayerInterfaceFactory_SINGLETONValue = Ref{Any}(nothing)
const LayerInterfaceFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{LayerInterfaceFactory})
    if !LayerInterfaceFactory_SINGLETONSet[]
        LayerInterfaceFactory_SINGLETONSet[] = true
        LayerInterfaceFactory_SINGLETONValue[] = AllBinary.newLayerInterfaceFactory()
    end
    LayerInterfaceFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{LayerInterfaceFactory}, value)
    LayerInterfaceFactory_SINGLETONSet[] = true
    LayerInterfaceFactory_SINGLETONValue[] = value
end

function initFieldsLayerInterfaceFactory(this::LayerInterfaceFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.list = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    this.HASHTABLE_LABEL = "Hashtable: "
    nothing
end

function initLayerInterfaceFactory(this::LayerInterfaceFactory)
    initFieldsLayerInterfaceFactory(this)
end

function newLayerInterfaceFactory()
    this = LayerInterfaceFactory()
    initLayerInterfaceFactory(this)
    this
end


function getInstance(::Type{LayerInterfaceFactory})
        return staticGet_SINGLETON(LayerInterfaceFactory)
end


function init(this::LayerInterfaceFactory)
        this.list = AllBinary.newBasicArrayListD()
        nothing
end


function getNexInstance(this::LayerInterfaceFactory, hashtable::jOverloadType(:ABHashtable), x, y, z)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.HASHTABLE_LABEL), AllBinary.toString(AllBinary.getInstance(StringUtil), hashtable))), this, commonStrings.GET_INSTANCE)
        local typeInteger = (AllBinary.get(hashtable, (staticGet_ID(Layer))))
        local layerInterfaceFactoryInterface = (this.list.objectArray[AllBinary.intValue(typeInteger) - (1 % Int32) + 1])
        return AllBinary.getNextInstance(layerInterfaceFactoryInterface, hashtable, x, y, z)
end


function add(this::LayerInterfaceFactory, layerInterfaceFactoryInterface::jOverloadType(:LayerInterfaceFactoryInterface))
        AllBinary.add(this.list, layerInterfaceFactoryInterface)
        nothing
end

