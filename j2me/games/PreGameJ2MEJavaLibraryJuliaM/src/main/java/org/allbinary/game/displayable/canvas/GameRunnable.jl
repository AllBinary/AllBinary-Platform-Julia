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
# package org.allbinary.game.displayable.canvas
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-interfaces GameRunnable Runnable

mutable struct GameRunnable <: JObject
    WAIT::Int32
    FAST::Int32
    waitInMillis::Int64
    GameRunnable() = new(Int32(0), Int32(0), Int64(0))
end


function initFieldsGameRunnable(this::GameRunnable)
    this.WAIT = (240 % Int32)
    this.FAST = (60 % Int32)
    this.waitInMillis = jNarrow(Int64, this.WAIT)
    nothing
end


function initGameRunnable(this::GameRunnable)
        initFieldsGameRunnable(this)
        nothing
        nothing
end

function newGameRunnable()
    initializeJavaClass(GameRunnable)
    this = GameRunnable()
    initGameRunnable(this)
    this
end


function run(this::GameRunnable)
        AllBinary.process(AllBinary.getInstance(DisplayInfoSingleton))
        nothing
end


function processLoopSleep(this::GameRunnable)
        AllBinary.sleep(Thread, this.waitInMillis)
        nothing
end

