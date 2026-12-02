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
# package org.allbinary.animation.transition
# java-interfaces RunAtEndAnimationListener AnimationListenerInterface

mutable struct RunAtEndAnimationListener <: JObject
    runnable::Any
    RunAtEndAnimationListener() = new(nothing)
end


function initFieldsRunAtEndAnimationListener(this::RunAtEndAnimationListener)
    
    nothing
end


function initRunAtEndAnimationListener(this::RunAtEndAnimationListener, runnable::jOverloadType(:Runnable))
        initFieldsRunAtEndAnimationListener(this)
        this.runnable = runnable
        nothing
end

function newRunAtEndAnimationListener(runnable::jOverloadType(:Runnable))
    initializeJavaClass(RunAtEndAnimationListener)
    this = RunAtEndAnimationListener()
    initRunAtEndAnimationListener(this, runnable)
    this
end


function onPlatformAnimationStart(this::RunAtEndAnimationListener)
        nothing
        nothing
end


function onPlatformAnimationEnd(this::RunAtEndAnimationListener)
        nothing
        nothing
end


function onPlatformAnimationRepeat(this::RunAtEndAnimationListener)
        nothing
        nothing
end

