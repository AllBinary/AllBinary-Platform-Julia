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
# package org.allbinary.logic.system.loader
# java-import org.allbinary.logic.NullUtil

mutable struct WebappClassLoaderInfo <: JObject
    WebappClassLoaderInfo() = new()
end

const WebappClassLoaderInfo_classLoaderValue = Ref{Any}(nothing)
const WebappClassLoaderInfo_classLoaderSet = Ref(false)
function staticGet_classLoader(::Type{WebappClassLoaderInfo})
    if !WebappClassLoaderInfo_classLoaderSet[]
        WebappClassLoaderInfo_classLoaderSet[] = true
        WebappClassLoaderInfo_classLoaderValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    WebappClassLoaderInfo_classLoaderValue[]
end
function staticSet_classLoader(::Type{WebappClassLoaderInfo}, value)
    WebappClassLoaderInfo_classLoaderSet[] = true
    WebappClassLoaderInfo_classLoaderValue[] = value
end

function initFieldsWebappClassLoaderInfo(this::WebappClassLoaderInfo)
    nothing
end


function initWebappClassLoaderInfo(this::WebappClassLoaderInfo)
        initFieldsWebappClassLoaderInfo(this)
        nothing
        nothing
end

function newWebappClassLoaderInfo()
    initializeJavaClass(WebappClassLoaderInfo)
    this = WebappClassLoaderInfo()
    initWebappClassLoaderInfo(this)
    this
end


function setLoader(::Type{WebappClassLoaderInfo}, classLoader::jOverloadType(:ClassLoader))
    let jLock = jMonitor(WebappClassLoaderInfo).lock
        Base.lock(jLock)
        try
        staticSet_classLoader(WebappClassLoaderInfo, classLoader)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function getLoader(::Type{WebappClassLoaderInfo})
    let jLock = jMonitor(WebappClassLoaderInfo).lock
        Base.lock(jLock)
        try
        return (staticGet_classLoader(WebappClassLoaderInfo))
        finally
            Base.unlock(jLock)
        end
    end
end

