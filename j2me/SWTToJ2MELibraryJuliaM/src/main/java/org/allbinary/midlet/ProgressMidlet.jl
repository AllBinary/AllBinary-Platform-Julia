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
# package org.allbinary.midlet
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.logic.system.security.licensing.ClientInformationFactory
# java-import org.allbinary.thread.PrimaryThreadPool
# java-import org.allbinary.thread.ThreadPool

#SWTForJ2ME
# extends AllBinaryMidlet: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ProgressMidlet <: JObject
    logUtil::Any
    abeClientInformation::Any
    ProgressMidlet() = new(nothing, nothing)
end


function initFieldsProgressMidlet(this::ProgressMidlet)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initProgressMidlet(this::ProgressMidlet, clientInformationFactory::jOverloadType(:ClientInformationFactory))
        jInitBase(:AllBinaryMidlet, this)
        initFieldsProgressMidlet(this)
        AllBinary.preInit(this)
        this.abeClientInformation = AllBinary.getInstance(clientInformationFactory)
        nothing
end

function newProgressMidlet(clientInformationFactory::jOverloadType(:ClientInformationFactory))
    initializeJavaClass(ProgressMidlet)
    this = ProgressMidlet()
    initProgressMidlet(this, clientInformationFactory)
    this
end


function preInit(this::ProgressMidlet)
        nothing
        nothing
end


function exitProgress(this::ProgressMidlet, isProgress)
        local processor = AllBinary.getExitInstance(AllBinary.getInstance(MidletExitProcessorFactory), this)
        try
            local primaryThreadPool = AllBinary.getInstance(PrimaryThreadPool)
            local runnable = AllBinary.newExitRunnable(this, processor, isProgress)
            AllBinary.runTask(primaryThreadPool, runnable)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "exit", e)
            try
                AllBinary.process(processor)
            catch e2
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "exit", e)
            end
        end
        nothing
end

