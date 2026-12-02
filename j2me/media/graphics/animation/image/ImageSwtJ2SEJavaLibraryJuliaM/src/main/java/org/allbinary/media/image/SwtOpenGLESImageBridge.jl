# Generated Code Do Not Modify
# package org.allbinary.media.image
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.graphics.opengles.OpenGLUtil
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.image.opengles.OpenGLESImageExclusionUtil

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
    initializeJavaClass(SwtOpenGLESImageBridge)
    this = SwtOpenGLESImageBridge()
    initSwtOpenGLESImageBridge(this)
    this
end


function addImage(::Type{SwtOpenGLESImageBridge}, util::jOverloadType(:OpenGLUtil), image::jOverloadType(:Image))
        return AllBinary.addImage(util, image)
end


function isCustomScaling(::Type{SwtOpenGLESImageBridge}, util::jOverloadType(:OpenGLESImageExclusionUtil), image::jOverloadType(:Image))
        return AllBinary.isCustomScaling(util, image)
end


function getOpenGLESImage(::Type{SwtOpenGLESImageBridge}, image::jOverloadType(:Image))
        return (image)
end


function getBitmapImage(::Type{SwtOpenGLESImageBridge}, image::jOverloadType(:OpenGLESImage))
        return AllBinary.getImage(image.openGLBitmap)
end


function asImage(::Type{SwtOpenGLESImageBridge}, image::jOverloadType(:OpenGLESImage))
        return image
end

