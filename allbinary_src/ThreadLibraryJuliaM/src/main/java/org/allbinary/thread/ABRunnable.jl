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
# package org.allbinary.thread
# java-interfaces ABRunnable RunnableInterface

mutable struct ABRunnable <: JObject
    running::Bool
    ABRunnable() = new(false)
end


function initFieldsABRunnable(this::ABRunnable)
    this.running = false
    nothing
end

function initABRunnable(this::ABRunnable)
    initFieldsABRunnable(this)
end

function newABRunnable()
    this = ABRunnable()
    initABRunnable(this)
    this
end


function setThread(this::ABRunnable, thread::jOverloadType(:Thread))
        nothing
        nothing
end


function isRunning(this::ABRunnable)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return this.running
        finally
            Base.unlock(jLock)
        end
    end
end


function setRunning(this::ABRunnable, running)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        this.running = running
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function run(this::ABRunnable)
        nothing
        nothing
end


function getType(this::ABRunnable)
        return -(1 % Int32)
end

