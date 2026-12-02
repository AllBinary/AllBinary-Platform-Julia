# Generated Code Do Not Modify
# package org.platform
# java-import java.io.InputStream

mutable struct OpenGLResources <: JObject
    OpenGLResources() = new()
end

const OpenGLResources_instanceValue = Ref{Any}(nothing)
const OpenGLResources_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLResources})
    if !OpenGLResources_instanceSet[]
        OpenGLResources_instanceSet[] = true
        OpenGLResources_instanceValue[] = AllBinary.newOpenGLResources()
    end
    OpenGLResources_instanceValue[]
end
function staticSet_instance(::Type{OpenGLResources}, value)
    OpenGLResources_instanceSet[] = true
    OpenGLResources_instanceValue[] = value
end

function initFieldsOpenGLResources(this::OpenGLResources)
    nothing
end

function initOpenGLResources(this::OpenGLResources)
    initFieldsOpenGLResources(this)
end

function newOpenGLResources()
    this = OpenGLResources()
    initOpenGLResources(this)
    this
end


function getInstance(::Type{OpenGLResources})
        return staticGet_instance(OpenGLResources)
end


function init(this::OpenGLResources)
        nothing
        nothing
end


function isExcluded(this::OpenGLResources, name)
        throw(jNewException("RuntimeException", ""))
end


function getIdentifier(this::OpenGLResources, name, defType, defPackage)
        throw(jNewException("RuntimeException", ""))
end


function openRawResource(this::OpenGLResources, id)
        throw(jNewException("RuntimeException", ""))
end


function openRawResourceFromName(this::OpenGLResources, resourceName)
        throw(jNewException("RuntimeException", ""))
end


function getResourceAsStream(this::OpenGLResources, resourceName)
        throw(jNewException("RuntimeException", ""))
end


function getPackageName(this::OpenGLResources)
        throw(jNewException("RuntimeException", ""))
end

