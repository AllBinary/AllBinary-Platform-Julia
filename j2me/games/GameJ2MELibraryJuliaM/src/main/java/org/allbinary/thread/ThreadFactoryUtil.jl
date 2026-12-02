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
# package org.allbinary.thread
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.canvas.RunnableCanvas
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.displayable.canvas.DemoCanvas
# java-import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
# java-import org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings

mutable struct ThreadFactoryUtil <: JObject
    logUtil::Any
    ThreadFactoryUtil() = new(nothing)
end

const ThreadFactoryUtil_instanceValue = Ref{Any}(nothing)
const ThreadFactoryUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ThreadFactoryUtil})
    if !ThreadFactoryUtil_instanceSet[]
        ThreadFactoryUtil_instanceSet[] = true
        ThreadFactoryUtil_instanceValue[] = AllBinary.newThreadFactoryUtil()
    end
    ThreadFactoryUtil_instanceValue[]
end
function staticSet_instance(::Type{ThreadFactoryUtil}, value)
    ThreadFactoryUtil_instanceSet[] = true
    ThreadFactoryUtil_instanceValue[] = value
end

function initFieldsThreadFactoryUtil(this::ThreadFactoryUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initThreadFactoryUtil(this::ThreadFactoryUtil)
    initFieldsThreadFactoryUtil(this)
end

function newThreadFactoryUtil()
    this = ThreadFactoryUtil()
    initThreadFactoryUtil(this)
    this
end


function getInstance(::Type{ThreadFactoryUtil})
        return staticGet_instance(ThreadFactoryUtil)
end


function getInstanceGameCanvasRunnable(this::ThreadFactoryUtil, runnable::jOverloadType(:GameCanvasRunnableInterface))
        return AllBinary.getInstanceType(this, runnable, AllBinary.getType(runnable))
end


function getInstanceForRunnable(this::ThreadFactoryUtil, runnable::jOverloadType(:ABRunnable))
        return AllBinary.getInstanceType(this, runnable, AllBinary.getType(runnable))
end


function getInstanceType(this::ThreadFactoryUtil, runnable::jOverloadType(:Runnable), type_)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        if AllBinary.isHTML(J2MEUtil)
            if type_ == staticGet_TYPE(DemoCanvas) || type_ == staticGet_TYPE(AllBinaryGameCanvas)
                local demoGameSingleThreadStartRunnable = AllBinary.newRunnableCanvasSingleThreadStartRunnable((runnable))
                AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: "), AllBinary.toString(AllBinary.getInstance(StringUtil), runnable))), this, commonStrings.CONSTRUCTOR)
                primaryThreadPool = AllBinary.getInstance(PrimaryThreadPool)
                AllBinary.runTask(primaryThreadPool, demoGameSingleThreadStartRunnable)
            else
                AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Using Pseudo Thread for Runnable under PlayN/HTML5: "), AllBinary.toString(AllBinary.getInstance(StringUtil), runnable))), this, commonStrings.CONSTRUCTOR)
                local primaryThreadPool = AllBinary.getInstance(PrimaryThreadPool)
                AllBinary.runTask(primaryThreadPool, runnable)
            end
        end
        local thread = AllBinary.newThread(runnable, AllBinary.toString(runnable))
        AllBinary.putF(this.logUtil, AllBinary.toString(thread), this, commonStrings.CONSTRUCTOR)
        return thread
end


function start(this::ThreadFactoryUtil, thread::jOverloadType(:Thread))
        AllBinary.start(thread)
        nothing
end

