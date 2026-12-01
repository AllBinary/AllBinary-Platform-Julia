# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
mutable struct SwtOpenGLESImageBridge <: JObject
    SwtOpenGLESImageBridge() = new()
end


function initFieldsSwtOpenGLESImageBridge(this::SwtOpenGLESImageBridge)
    nothing
end


function initSwtOpenGLESImageBridge(this::SwtOpenGLESImageBridge)
        initFieldsSwtOpenGLESImageBridge(this)
        nothing
        nothing
end

function newSwtOpenGLESImageBridge()
    this = SwtOpenGLESImageBridge()
    initSwtOpenGLESImageBridge(this)
    this
end


function addImage(::Type{SwtOpenGLESImageBridge}, util, image)
        return AllBinary.addImage(util, image)
end


function isCustomScaling(::Type{SwtOpenGLESImageBridge}, util, image)
        return AllBinary.isCustomScaling(util, image)
end


function getOpenGLESImage(::Type{SwtOpenGLESImageBridge}, image)
        return (image)
end


function getBitmapImage(::Type{SwtOpenGLESImageBridge}, image)
        return AllBinary.getImage(image.openGLBitmap)
end


function asImage(::Type{SwtOpenGLESImageBridge}, image)
        return image
end

