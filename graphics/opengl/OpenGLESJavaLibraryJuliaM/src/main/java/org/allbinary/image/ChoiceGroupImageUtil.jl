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
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.ChoiceGroupImageFactory
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.game.configuration.feature.Features

mutable struct ChoiceGroupImageUtil <: JObject
    ChoiceGroupImageUtil() = new()
end

const ChoiceGroupImageUtil_instanceValue = Ref{Any}(nothing)
const ChoiceGroupImageUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ChoiceGroupImageUtil})
    if !ChoiceGroupImageUtil_instanceSet[]
        ChoiceGroupImageUtil_instanceSet[] = true
        ChoiceGroupImageUtil_instanceValue[] = AllBinary.newChoiceGroupImageUtil()
    end
    ChoiceGroupImageUtil_instanceValue[]
end
function staticSet_instance(::Type{ChoiceGroupImageUtil}, value)
    ChoiceGroupImageUtil_instanceSet[] = true
    ChoiceGroupImageUtil_instanceValue[] = value
end

function initFieldsChoiceGroupImageUtil(this::ChoiceGroupImageUtil)
    nothing
end

function initChoiceGroupImageUtil(this::ChoiceGroupImageUtil)
    initFieldsChoiceGroupImageUtil(this)
end

function newChoiceGroupImageUtil()
    this = ChoiceGroupImageUtil()
    initChoiceGroupImageUtil(this)
    this
end


function getInstance(::Type{ChoiceGroupImageUtil})
        return staticGet_instance(ChoiceGroupImageUtil)
end


function init(this::ChoiceGroupImageUtil)
        local features = AllBinary.getInstance(Features)
        local choiceGroupFactory = AllBinary.getInstance(ChoiceGroupImageFactory)
        local imageArray = AllBinary.getImageArray(choiceGroupFactory)
        if AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            local preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
            local size::Int32 = jArrayLength(imageArray)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                imageArray[index + 1] = AllBinary.encapsulate(preResourceImageUtil, imageArray[index + 1])
                finally
                    index += Int32(1)
                end
                end
            end
            AllBinary.init(choiceGroupFactory, imageArray)
        end
        nothing
end


function update(this::ChoiceGroupImageUtil, gl::jOverloadType(:GL))
        local features = AllBinary.getInstance(Features)
        local choiceGroupFactory = AllBinary.getInstance(ChoiceGroupImageFactory)
        local imageArray = AllBinary.getImageArray(choiceGroupFactory)
        if AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            local preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
            local size::Int32 = jArrayLength(imageArray)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                AllBinary.updateGL(preResourceImageUtil, gl, imageArray[index + 1])
                finally
                    index += Int32(1)
                end
                end
            end
        end
        AllBinary.init(choiceGroupFactory, imageArray)
        nothing
end


function update(this::ChoiceGroupImageUtil, graphics::jOverloadType(:Graphics))
        local features = AllBinary.getInstance(Features)
        local choiceGroupFactory = AllBinary.getInstance(ChoiceGroupImageFactory)
        local imageArray = AllBinary.getImageArray(choiceGroupFactory)
        if AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            local preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
            local size::Int32 = jArrayLength(imageArray)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                AllBinary.update(preResourceImageUtil, graphics, imageArray[index + 1])
                finally
                    index += Int32(1)
                end
                end
            end
        end
        AllBinary.init(choiceGroupFactory, imageArray)
        nothing
end

