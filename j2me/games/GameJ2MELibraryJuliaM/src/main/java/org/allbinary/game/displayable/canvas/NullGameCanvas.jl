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
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.game.init.BasicBuildGameInitializerFactory
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.score.NoHighScoresFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

# extends AllBinaryGameCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullGameCanvas <: JObject
    runningNull::Bool
    NullGameCanvas() = new(false)
end

const NullGameCanvas_instanceValue = Ref{Any}(nothing)
const NullGameCanvas_instanceSet = Ref(false)
function staticGet_instance(::Type{NullGameCanvas})
    if !NullGameCanvas_instanceSet[]
        NullGameCanvas_instanceSet[] = true
        NullGameCanvas_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    NullGameCanvas_instanceValue[]
end
function staticSet_instance(::Type{NullGameCanvas}, value)
    NullGameCanvas_instanceSet[] = true
    NullGameCanvas_instanceValue[] = value
end
const NullGameCanvas_NO_GAMEValue = Ref{Any}(nothing)
const NullGameCanvas_NO_GAMESet = Ref(false)
function staticGet_NO_GAME(::Type{NullGameCanvas})
    if !NullGameCanvas_NO_GAMESet[]
        NullGameCanvas_NO_GAMESet[] = true
        NullGameCanvas_NO_GAMEValue[] = "No Background Game"
    end
    NullGameCanvas_NO_GAMEValue[]
end
function staticSet_NO_GAME(::Type{NullGameCanvas}, value)
    NullGameCanvas_NO_GAMESet[] = true
    NullGameCanvas_NO_GAMEValue[] = value
end
const NullGameCanvas_TYPEValue = Ref{Any}(nothing)
const NullGameCanvas_TYPESet = Ref(false)
function staticGet_TYPE(::Type{NullGameCanvas})
    if !NullGameCanvas_TYPESet[]
        NullGameCanvas_TYPESet[] = true
        NullGameCanvas_TYPEValue[] = (1 % Int32)
    end
    NullGameCanvas_TYPEValue[]
end
function staticSet_TYPE(::Type{NullGameCanvas}, value)
    NullGameCanvas_TYPESet[] = true
    NullGameCanvas_TYPEValue[] = value
end

function initFieldsNullGameCanvas(this::NullGameCanvas)
    this.runningNull = true
    nothing
end


function createNull(::Type{NullGameCanvas})
        try
            return AllBinary.newNullGameCanvas(AllBinary.getNullInstance(AllBinaryGameLayerManager))
        catch e
            AllBinary.put(AllBinary.getInstance(LogUtil), AllBinary.getInstance(CommonStrings).EXCEPTION, "NullGameCanvas", AllBinary.getInstance(CommonStrings).GET_INSTANCE, e)
            throw(jNewException("RuntimeException", ""))
        end
end


function getInstance(::Type{NullGameCanvas})
        if staticGet_instance(NullGameCanvas) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(NullGameCanvas, AllBinary.createNull(NullGameCanvas))
        end
        return (staticGet_instance(NullGameCanvas))
end


function createCanvas(::Type{NullGameCanvas}, gameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        local nullGameCanvas = AllBinary.newNullGameCanvas(gameLayerManager)
        AllBinary.setInitialized(nullGameCanvas, true)
        AllBinary.setTitle(nullGameCanvas, staticGet_NO_GAME(NullGameCanvas))
        return nullGameCanvas
end


function initNullGameCanvas(this::NullGameCanvas, gameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        jInitBase(:AllBinaryGameCanvas, this, staticGet_NULL_COMMAND_LISTENER(NullCommandListener), gameLayerManager, AllBinary.getInstance(NoHighScoresFactory), staticGet_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(BasicBuildGameInitializerFactory), false)
        initFieldsNullGameCanvas(this)
        jSuperInvoke(AllBinary.setWait, AllBinaryGameCanvas, this, (1200 % Int32))
        nothing
end

function newNullGameCanvas(gameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
    initializeJavaClass(NullGameCanvas)
    this = NullGameCanvas()
    initNullGameCanvas(this, gameLayerManager)
    this
end


function isGameOver(this::NullGameCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return false
        finally
            Base.unlock(jLock)
        end
    end
end


function setRunning(this::NullGameCanvas, running)
        this.runningNull = running
        nothing
end


function isRunning(this::NullGameCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return this.runningNull
        finally
            Base.unlock(jLock)
        end
    end
end


function pause(this::NullGameCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.setPaused(this, true)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function unPause(this::NullGameCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.setPaused(this, false)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function initCommands(this::NullGameCanvas, cmdListener::jOverloadType(:CommandListener))
        AllBinary.removeAllCommands(this)
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function buildGameInit(this::NullGameCanvas, isProgress)
        nothing
        nothing
end


function draw(this::NullGameCanvas, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function run(this::NullGameCanvas)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
            AllBinary.putF(this.logUtil, this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
        end
        nothing
end


function getType(this::NullGameCanvas)
        return staticGet_TYPE(NullGameCanvas)
end

