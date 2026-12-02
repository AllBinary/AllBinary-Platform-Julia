#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.displayable
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.NullRunnable

mutable struct RepaintBehavior <: JObject
    logUtil::Any
    NAME::Any
    RepaintBehavior() = new(nothing, nothing)
end

const RepaintBehavior_instanceValue = Ref{Any}(nothing)
const RepaintBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{RepaintBehavior})
    if !RepaintBehavior_instanceSet[]
        RepaintBehavior_instanceSet[] = true
        RepaintBehavior_instanceValue[] = AllBinary.newRepaintBehavior()
    end
    RepaintBehavior_instanceValue[]
end
function staticSet_instance(::Type{RepaintBehavior}, value)
    RepaintBehavior_instanceSet[] = true
    RepaintBehavior_instanceValue[] = value
end

function initFieldsRepaintBehavior(this::RepaintBehavior)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.NAME = "RepaintBehavior"
    nothing
end

function initRepaintBehavior(this::RepaintBehavior)
    initFieldsRepaintBehavior(this)
end

function newRepaintBehavior()
    this = RepaintBehavior()
    initRepaintBehavior(this)
    this
end


function getInstance(::Type{RepaintBehavior})
        return staticGet_instance(RepaintBehavior)
end


function repaint(this::RepaintBehavior, canvas::jOverloadType(:Canvas))
        nothing
        nothing
end


function onChangeRepaint(this::RepaintBehavior, canvas::jOverloadType(:Canvas))
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL)
            AllBinary.process(AllBinary.getInstance(DisplayInfoSingleton))
        else
            local thread = AllBinary.newThread(AllBinary.newRepaintRunnable(canvas), this.NAME)
            AllBinary.start(thread)
        end
        nothing
end

