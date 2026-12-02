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
# package org.allbinary.game.midlet
# java-import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.system.security.licensing.ClientInformationFactory
# java-import org.allbinary.thread.PrimaryThreadPool
# java-import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable
# java-import org.allbinary.util.ABHashtable

# extends GameMidlet: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DemoGameMidlet <: JObject
    DemoGameMidlet() = new()
end


function initFieldsDemoGameMidlet(this::DemoGameMidlet)
    nothing
end


function initDemoGameMidlet(this::DemoGameMidlet, clientInformationFactory::jOverloadType(:ClientInformationFactory))
        jInitBase(:GameMidlet, this, clientInformationFactory)
        nothing
end

function newDemoGameMidlet(clientInformationFactory::jOverloadType(:ClientInformationFactory))
    initializeJavaClass(DemoGameMidlet)
    this = DemoGameMidlet()
    initDemoGameMidlet(this, clientInformationFactory)
    this
end


function isContinue(this::DemoGameMidlet)
        local hashtable = AllBinary.getStartStateHashtable(this)
        if hashtable !== nothing && AllBinary.size(hashtable) > (0 % Int32)
            return true
        else
            return false
        end
end


function getHighestLevel(this::DemoGameMidlet)
        return (1 % Int32)
end


function createDemoGameCanvasRunnableInterface(this::DemoGameMidlet)
        AllBinary.putF(this.logUtil, this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.CREATE)
        return staticGet_NULL_GAME_CANVAS_RUNNABLE(NullGameCanvasRunnable)
end


function createGameCanvasRunnable(this::DemoGameMidlet, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function createGameCanvasRunnableInterface(this::DemoGameMidlet)
        return AllBinary.createGameCanvasRunnable(this, AllBinary.createGameLayerManager(this))
end


function demoSetup(this::DemoGameMidlet)
        nothing
        nothing
end


function postDemoSetup(this::DemoGameMidlet)
        nothing
        nothing
end


function setDemo(this::DemoGameMidlet)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "setDemo")
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.start(progressCanvas)
        AllBinary.runTask(AllBinary.getInstance(PrimaryThreadPool), AllBinary.newDemoRunnable(this))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function createGame(this::DemoGameMidlet)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local CREATE_GAME = "createGame"
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, CREATE_GAME)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.start(progressCanvas)
        local hashtable = AllBinary.getStartStateHashtable(this)
        AllBinary.setStartStateHashtable(this, AllBinary.getInstance(StdUtil).NULL_TABLE)
        AllBinary.runTask(AllBinary.getInstance(PrimaryThreadPool), AllBinary.newCreateGameRunnable(this, hashtable))
        AllBinary.putF(this.logUtil, this.commonStrings.END, this, CREATE_GAME)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function isReady(this::DemoGameMidlet)
        return true
end

