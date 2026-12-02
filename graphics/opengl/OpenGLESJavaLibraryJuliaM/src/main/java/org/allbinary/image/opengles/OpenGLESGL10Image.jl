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
# package org.allbinary.image.opengles
# java-import java.nio.ByteBuffer
# java-import java.nio.ByteOrder
# java-import java.nio.FloatBuffer
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.opengles.OpenGLLogUtil
# java-import org.allbinary.opengles.GLUtil
# java-import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
# java-import org.allbinary.platform.opengles.PlatformTextureBaseFactory

# extends OpenGLESImage: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL10Image <: JObject
    textureVertexFloatBuffer::Any
    realOpenGLESImageDraw::Any
    openGLESImageDraw::Any
    OpenGLESGL10Image() = new(nothing, nothing, nothing)
end


function initFieldsOpenGLESGL10Image(this::OpenGLESGL10Image)
    this.textureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (2 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    this.realOpenGLESImageDraw = (let jObject = JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1()
    jObject.jmethod1 = function (jAnonThis, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
            local imageWidth::Int32 = AllBinary.getWidth(jEnclosing(this, OpenGLESGL10Image))
            local imageHeight::Int32 = AllBinary.getHeight(jEnclosing(this, OpenGLESGL10Image))
            jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1] = Float32(viewHeight)
            jAnonThis.regionRectangleFloatArray[(1 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1] - height
            jAnonThis.regionRectangleFloatArray[(3 % Int32) + 1] = width
            jAnonThis.regionRectangleFloatArray[(4 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(1 % Int32) + 1]
            jAnonThis.regionRectangleFloatArray[(9 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(3 % Int32) + 1]
            jAnonThis.regionRectangleFloatArray[(10 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1]
            jAnonThis.regionTextureRectangleFloatArray[(0 % Int32) + 1] = jDivide(x_src, imageWidth)
            jAnonThis.regionTextureRectangleFloatArray[(1 % Int32) + 1] = jDivide((jAdd(y_src, height)), imageHeight)
            jAnonThis.regionTextureRectangleFloatArray[(2 % Int32) + 1] = jDivide((jAdd(x_src, width)), imageWidth)
            jAnonThis.regionTextureRectangleFloatArray[(3 % Int32) + 1] = jAnonThis.regionTextureRectangleFloatArray[(1 % Int32) + 1]
            jAnonThis.regionTextureRectangleFloatArray[(4 % Int32) + 1] = jAnonThis.regionTextureRectangleFloatArray[(0 % Int32) + 1]
            jAnonThis.regionTextureRectangleFloatArray[(5 % Int32) + 1] = jDivide(y_src, imageHeight)
            jAnonThis.regionTextureRectangleFloatArray[(6 % Int32) + 1] = jAnonThis.regionTextureRectangleFloatArray[(2 % Int32) + 1]
            jAnonThis.regionTextureRectangleFloatArray[(7 % Int32) + 1] = jAnonThis.regionTextureRectangleFloatArray[(5 % Int32) + 1]
            local u_center::Float32 = jDivide((jAdd(jAnonThis.regionTextureRectangleFloatArray[(0 % Int32) + 1], jAnonThis.regionTextureRectangleFloatArray[(2 % Int32) + 1])), 2.0f0)
            local v_center::Float32 = jDivide((jAdd(jAnonThis.regionTextureRectangleFloatArray[(5 % Int32) + 1], jAnonThis.regionTextureRectangleFloatArray[(1 % Int32) + 1])), 2.0f0)
            AllBinary.rotateUVs(jAnonThis.glUtil, jAnonThis.regionTextureRectangleFloatArray, Float32(-jAnonThis.openGLESImageProperties.angle), u_center, v_center)
            AllBinary.glPushMatrix(gl)
            local imageProcessor = jEnclosing(this, OpenGLESGL10Image).imageProcessor
            AllBinary.translate(jEnclosing(this, OpenGLESGL10Image).openGLESImageTranslate, gl, jEnclosing(this, OpenGLESGL10Image), Float32(x), Float32(-y))
            AllBinary.scale(imageProcessor, gl, jAnonThis.openGLESImageProperties.scaleX, jAnonThis.openGLESImageProperties.scaleY)
            AllBinary.colorMask(imageProcessor, gl, jAnonThis.openGLESImageProperties.redf, jAnonThis.openGLESImageProperties.greenf, jAnonThis.openGLESImageProperties.bluef, jAnonThis.openGLESImageProperties.alphaf)
            AllBinary.translate2(jEnclosing(this, OpenGLESGL10Image).openGLESImageTranslate, gl, jEnclosing(this, OpenGLESGL10Image))
            AllBinary.put(jAnonThis.regionRectangleVertexFloatBuffer, jAnonThis.regionRectangleFloatArray)
            AllBinary.position(jAnonThis.glUtil, jAnonThis.regionRectangleVertexFloatBuffer, (0 % Int32))
            AllBinary.glVertexPointer(gl, (3 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), jAnonThis.regionRectangleVertexFloatBuffer)
            AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), jAnonThis.openGLESImageProperties.textureID)
            AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.put(jAnonThis.regionTextureVertexFloatBuffer, jAnonThis.regionTextureRectangleFloatArray)
            AllBinary.position(jAnonThis.glUtil, jAnonThis.regionTextureVertexFloatBuffer, (0 % Int32))
            AllBinary.glTexCoordPointer(gl, (2 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), jAnonThis.regionTextureVertexFloatBuffer)
            AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), (0 % Int32), (4 % Int32))
            AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glPopMatrix(gl)
        nothing
    end
    jObject.jmethod2 = function (jAnonThis, gl::jOverloadType(:GL10), x, y, z)
            local width::Int32 = AllBinary.getWidth(jEnclosing(this, OpenGLESGL10Image))
            local height::Int32 = AllBinary.getHeight(jEnclosing(this, OpenGLESGL10Image))
            jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1] = Float32(AllBinary.getLastHeight(jAnonThis.displayInfoSingleton))
            jAnonThis.regionRectangleFloatArray[(1 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1] - height
            jAnonThis.regionRectangleFloatArray[(3 % Int32) + 1] = Float32(width)
            jAnonThis.regionRectangleFloatArray[(4 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(1 % Int32) + 1]
            jAnonThis.regionRectangleFloatArray[(9 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(3 % Int32) + 1]
            jAnonThis.regionRectangleFloatArray[(10 % Int32) + 1] = jAnonThis.regionRectangleFloatArray[(7 % Int32) + 1]
            jAnonThis.regionTextureRectangleFloatArray[(0 % Int32) + 1] = 0.0f0
            jAnonThis.regionTextureRectangleFloatArray[(1 % Int32) + 1] = 1.0f0
            jAnonThis.regionTextureRectangleFloatArray[(2 % Int32) + 1] = 1.0f0
            jAnonThis.regionTextureRectangleFloatArray[(3 % Int32) + 1] = 1.0f0
            jAnonThis.regionTextureRectangleFloatArray[(4 % Int32) + 1] = 0.0f0
            jAnonThis.regionTextureRectangleFloatArray[(5 % Int32) + 1] = 0.0f0
            jAnonThis.regionTextureRectangleFloatArray[(6 % Int32) + 1] = 1.0f0
            jAnonThis.regionTextureRectangleFloatArray[(7 % Int32) + 1] = 0.0f0
            AllBinary.glPushMatrix(gl)
            AllBinary.translate(jEnclosing(this, OpenGLESGL10Image).openGLESImageTranslate, gl, jEnclosing(this, OpenGLESGL10Image), Float32(x), Float32(-y))
            imageProcessor = jEnclosing(this, OpenGLESGL10Image).imageProcessor
            AllBinary.scale(imageProcessor, gl, jAnonThis.openGLESImageProperties.scaleX, jAnonThis.openGLESImageProperties.scaleY)
            AllBinary.colorMask(imageProcessor, gl, jAnonThis.openGLESImageProperties.redf, jAnonThis.openGLESImageProperties.greenf, jAnonThis.openGLESImageProperties.bluef, jAnonThis.openGLESImageProperties.alphaf)
            AllBinary.translate2(jEnclosing(this, OpenGLESGL10Image).openGLESImageTranslate, gl, jEnclosing(this, OpenGLESGL10Image))
            AllBinary.put(jAnonThis.regionRectangleVertexFloatBuffer, jAnonThis.regionRectangleFloatArray)
            AllBinary.position(jAnonThis.glUtil, jAnonThis.regionRectangleVertexFloatBuffer, (0 % Int32))
            AllBinary.glVertexPointer(gl, (3 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), jAnonThis.regionRectangleVertexFloatBuffer)
            AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), jAnonThis.openGLESImageProperties.textureID)
            AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.rotateUVs(jAnonThis.glUtil, jAnonThis.regionTextureRectangleFloatArray, Float32(-jAnonThis.openGLESImageProperties.angle), 0.5f0, 0.5f0)
            AllBinary.position(jAnonThis.glUtil, jAnonThis.textureVertexFloatBuffer, (0 % Int32))
            AllBinary.put(jAnonThis.textureVertexFloatBuffer, jAnonThis.regionTextureRectangleFloatArray)
            AllBinary.position(jAnonThis.glUtil, jAnonThis.textureVertexFloatBuffer, (0 % Int32))
            AllBinary.glTexCoordPointer(gl, (2 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), jAnonThis.textureVertexFloatBuffer)
            AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), (0 % Int32), (4 % Int32))
            AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glPopMatrix(gl)
        nothing
    end
    jAnonymousInit(jObject, :OpenGLESImageDraw)
    jObject.glUtil = AllBinary.getInstance(GLUtil)
    jObject.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    jObject.textureVertexFloatBuffer = jEnclosing(this, OpenGLESGL10Image).textureVertexFloatBuffer
    jObject.regionTextureRectangleFloatArray = jNewArray(Float32, (8 % Int32), 0.0f0)
    jObject.regionTextureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (2 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    jObject.regionRectangleFloatArray = Float32[0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0]
    jObject.regionRectangleVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (3 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    jObject.openGLESImageProperties = jEnclosing(this, OpenGLESGL10Image).openGLESImageProperties
    jObject
end)
    this.openGLESImageDraw = AllBinary.getInstance(OpenGLESImageDraw)
    nothing
end


function initOpenGLESGL10Image(this::OpenGLESGL10Image, image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
        jInitBase(:OpenGLESImage, this, image, bitmapFactory, textureFactory)
        initFieldsOpenGLESGL10Image(this)
        AllBinary.initVertices(this)
        nothing
end

function newOpenGLESGL10Image(image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
    initializeJavaClass(OpenGLESGL10Image)
    this = OpenGLESGL10Image()
    initOpenGLESGL10Image(this, image, bitmapFactory, textureFactory)
    this
end


function initVertices(this::OpenGLESGL10Image)
        AllBinary.put(this.textureVertexFloatBuffer, 0.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 1.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 1.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 1.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 0.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 0.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 1.0f0)
        AllBinary.put(this.textureVertexFloatBuffer, 0.0f0)
        AllBinary.rewind(this.textureVertexFloatBuffer)
        nothing
end


function set(this::OpenGLESGL10Image, gl::jOverloadType(:GL))
        local gl10 = (gl)
        if jSuperInvoke(AllBinary.initTexture, OpenGLESImage, this, gl10)
            AllBinary.load(this.textureFactory, gl10, staticGet_GL_TEXTURE_2D(GL10), (0 % Int32), this, (0 % Int32), true)
            AllBinary.glDisable(gl10, staticGet_GL_TEXTURE_2D(GL10))
            this.openGLESImageDraw = this.realOpenGLESImageDraw
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl10, this)
        end
        nothing
end


function drawRegion(this::OpenGLESGL10Image, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
        AllBinary.drawRegion(this.openGLESImageDraw, gl, viewHeight, x_src, y_src, width, height, x, y, z)
        nothing
end


function draw(this::OpenGLESGL10Image, gl::jOverloadType(:GL10), x, y, z)
        AllBinary.draw(this.openGLESImageDraw, gl, x, y, z)
        nothing
end

# extends OpenGLESImageDraw: Java anonymous class
mutable struct JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1 <: JObject
    jmethod1::Any
    jmethod2::Any
    glUtil::Any
    displayInfoSingleton::Any
    textureVertexFloatBuffer::Any
    regionTextureRectangleFloatArray::Any
    regionTextureVertexFloatBuffer::Any
    regionRectangleFloatArray::Any
    regionRectangleVertexFloatBuffer::Any
    openGLESImageProperties::Any
    JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1() = new()
end
function drawRegion(this::JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
    this.jmethod1(this, gl, viewHeight, x_src, y_src, width, height, x, y, z)
end
function draw(this::JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1, gl::jOverloadType(:GL10), x, y, z)
    this.jmethod2(this, gl, x, y, z)
end

