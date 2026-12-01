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
# package org.allbinary.graphics.opengles.renderer

mutable struct EmulatorCustomRenderer <: JObject
    logUtil::Any
    commonStrings::Any
    renderStrings::Any
    EmulatorCustomRenderer() = new()
end


function initFieldsEmulatorCustomRenderer(this::EmulatorCustomRenderer)
    this.logUtil = nothing
    this.commonStrings = nothing
    this.renderStrings = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.renderStrings = AllBinary.getInstance(RendererStrings)
    nothing
end

function initEmulatorCustomRenderer(this::EmulatorCustomRenderer)
    initFieldsEmulatorCustomRenderer(this)
end

function newEmulatorCustomRenderer()
    this = EmulatorCustomRenderer()
    initEmulatorCustomRenderer(this)
    this
end


function onSurfaceCreated(this::EmulatorCustomRenderer, gl, eglConfig)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED)
        local initEmulatorFactory = AllBinary.getInstance(InitEmulatorFactory)
        if !AllBinary.isInitEmulator(initEmulatorFactory)
            try
                local WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization"
                while !AllBinary.isInitEmulator(initEmulatorFactory)
                    AllBinary.put(PreLogUtil, WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED)
                    AllBinary.sleep(Thread, Int32(180))
                end
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)
            end
        end
        nothing
end

