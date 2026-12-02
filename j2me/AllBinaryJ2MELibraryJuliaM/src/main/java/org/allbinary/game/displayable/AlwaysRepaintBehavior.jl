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

# extends RepaintBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AlwaysRepaintBehavior <: JObject
    NAME::Any
    AlwaysRepaintBehavior() = new(nothing)
end

const AlwaysRepaintBehavior_instanceCValue = Ref{Any}(nothing)
const AlwaysRepaintBehavior_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{AlwaysRepaintBehavior})
    if !AlwaysRepaintBehavior_instanceCSet[]
        AlwaysRepaintBehavior_instanceCSet[] = true
        AlwaysRepaintBehavior_instanceCValue[] = AllBinary.newAlwaysRepaintBehavior()
    end
    AlwaysRepaintBehavior_instanceCValue[]
end
function staticSet_instanceC(::Type{AlwaysRepaintBehavior}, value)
    AlwaysRepaintBehavior_instanceCSet[] = true
    AlwaysRepaintBehavior_instanceCValue[] = value
end

function initFieldsAlwaysRepaintBehavior(this::AlwaysRepaintBehavior)
    this.NAME = "AlwaysRepaintBehavior"
    nothing
end

function initAlwaysRepaintBehavior(this::AlwaysRepaintBehavior)
    jInitBase(:RepaintBehavior, this)
    initFieldsAlwaysRepaintBehavior(this)
end

function newAlwaysRepaintBehavior()
    this = AlwaysRepaintBehavior()
    initAlwaysRepaintBehavior(this)
    this
end


function getInstance(::Type{AlwaysRepaintBehavior})
        return staticGet_instanceC(AlwaysRepaintBehavior)
end


function repaint(this::AlwaysRepaintBehavior, canvas::jOverloadType(:Canvas))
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


function onChangeRepaint(this::AlwaysRepaintBehavior, canvas::jOverloadType(:Canvas))
        nothing
        nothing
end

