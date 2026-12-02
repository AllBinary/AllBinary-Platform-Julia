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
# java-import org.allbinary.graphics.opengles.OpenGLLogUtil
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.opengles.GLUtil
# java-import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
# java-import org.allbinary.platform.opengles.PlatformTextureBaseFactory

#This is not actually VBO impl
# extends OpenGLESImage: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL11VBOImage <: JObject
    glUtil::Any
    textureVertexFloatBuffer::Any
    regionRectangleFloatArray::Any
    regionRectangleVertexFloatBuffer::Any
    regionTextureRectangleFloatArray::Any
    regionTextureVertexFloatBuffer::Any
    OpenGLESGL11VBOImage() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsOpenGLESGL11VBOImage(this::OpenGLESGL11VBOImage)
    this.glUtil = AllBinary.getInstance(GLUtil)
    this.textureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (2 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    this.regionRectangleFloatArray = Float32[0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0]
    this.regionRectangleVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (3 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    this.regionTextureRectangleFloatArray = jNewArray(Float32, (8 % Int32), 0.0f0)
    this.regionTextureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, (4 % Int32) * (4 % Int32) * (2 % Int32)), AllBinary.nativeOrder(ByteOrder)))
    nothing
end


function initOpenGLESGL11VBOImage(this::OpenGLESGL11VBOImage, image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
        jInitBase(:OpenGLESImage, this, image, bitmapFactory, textureFactory)
        initFieldsOpenGLESGL11VBOImage(this)
        AllBinary.initVertices(this)
        AllBinary.put(this.regionRectangleVertexFloatBuffer, AllBinary.wrap(FloatBuffer, this.regionRectangleFloatArray))
        AllBinary.put(this.regionTextureVertexFloatBuffer, AllBinary.wrap(FloatBuffer, this.regionTextureRectangleFloatArray))
        nothing
end

function newOpenGLESGL11VBOImage(image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
    initializeJavaClass(OpenGLESGL11VBOImage)
    this = OpenGLESGL11VBOImage()
    initOpenGLESGL11VBOImage(this, image, bitmapFactory, textureFactory)
    this
end


function initVertices(this::OpenGLESGL11VBOImage)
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


function set(this::OpenGLESGL11VBOImage, gl::jOverloadType(:GL))
        local gl10 = (gl)
        if jSuperInvoke(AllBinary.initTexture, OpenGLESImage, this, gl10)
            AllBinary.load(this.textureFactory, gl10, staticGet_GL_TEXTURE_2D(GL10), (0 % Int32), this, (0 % Int32), true)
            AllBinary.glDisable(gl10, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl10, this)
        end
        nothing
end


function drawRegion(this::OpenGLESGL11VBOImage, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
        this.regionRectangleFloatArray[(0 % Int32) + 1] = Float32(x)
        this.regionRectangleFloatArray[(7 % Int32) + 1] = Float32(viewHeight - y)
        this.regionRectangleFloatArray[(1 % Int32) + 1] = this.regionRectangleFloatArray[(7 % Int32) + 1] - height
        this.regionRectangleFloatArray[(3 % Int32) + 1] = jAdd(Float32(x), width)
        this.regionRectangleFloatArray[(4 % Int32) + 1] = this.regionRectangleFloatArray[(1 % Int32) + 1]
        this.regionRectangleFloatArray[(6 % Int32) + 1] = Float32(x)
        this.regionRectangleFloatArray[(9 % Int32) + 1] = this.regionRectangleFloatArray[(3 % Int32) + 1]
        this.regionRectangleFloatArray[(10 % Int32) + 1] = this.regionRectangleFloatArray[(7 % Int32) + 1]
        this.regionTextureRectangleFloatArray[(0 % Int32) + 1] = jDivide(x_src, AllBinary.getWidth(this))
        this.regionTextureRectangleFloatArray[(1 % Int32) + 1] = jDivide((jAdd(y_src, height)), AllBinary.getHeight(this))
        this.regionTextureRectangleFloatArray[(2 % Int32) + 1] = jDivide((jAdd(x_src, width)), AllBinary.getWidth(this))
        this.regionTextureRectangleFloatArray[(3 % Int32) + 1] = this.regionTextureRectangleFloatArray[(1 % Int32) + 1]
        this.regionTextureRectangleFloatArray[(4 % Int32) + 1] = this.regionTextureRectangleFloatArray[(0 % Int32) + 1]
        this.regionTextureRectangleFloatArray[(5 % Int32) + 1] = jDivide(y_src, AllBinary.getHeight(this))
        this.regionTextureRectangleFloatArray[(6 % Int32) + 1] = this.regionTextureRectangleFloatArray[(2 % Int32) + 1]
        this.regionTextureRectangleFloatArray[(7 % Int32) + 1] = this.regionTextureRectangleFloatArray[(5 % Int32) + 1]
        AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, (0 % Int32))
        AllBinary.glVertexPointer(gl, (3 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), this.regionRectangleVertexFloatBuffer)
        AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
        AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
        AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.position(this.glUtil, this.regionTextureVertexFloatBuffer, (0 % Int32))
        AllBinary.glTexCoordPointer(gl, (2 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), this.regionTextureVertexFloatBuffer)
        AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), (0 % Int32), (4 % Int32))
        AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
        nothing
end


function draw(this::OpenGLESGL11VBOImage, gl::jOverloadType(:GL10), x, y, z)
        this.regionRectangleFloatArray[(0 % Int32) + 1] = Float32(x)
        this.regionRectangleFloatArray[(7 % Int32) + 1] = Float32((AllBinary.getLastHeight(AllBinary.getInstance(DisplayInfoSingleton)) - y))
        this.regionRectangleFloatArray[(1 % Int32) + 1] = this.regionRectangleFloatArray[(7 % Int32) + 1] - AllBinary.getHeight(this)
        this.regionRectangleFloatArray[(3 % Int32) + 1] = Float32((jAdd(x, AllBinary.getWidth(this))))
        this.regionRectangleFloatArray[(4 % Int32) + 1] = this.regionRectangleFloatArray[(1 % Int32) + 1]
        this.regionRectangleFloatArray[(6 % Int32) + 1] = Float32(x)
        this.regionRectangleFloatArray[(9 % Int32) + 1] = this.regionRectangleFloatArray[(3 % Int32) + 1]
        this.regionRectangleFloatArray[(10 % Int32) + 1] = this.regionRectangleFloatArray[(7 % Int32) + 1]
        AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, (0 % Int32))
        AllBinary.glVertexPointer(gl, (3 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), this.regionRectangleVertexFloatBuffer)
        AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
        AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
        AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.position(this.glUtil, this.textureVertexFloatBuffer, (0 % Int32))
        AllBinary.glTexCoordPointer(gl, (2 % Int32), staticGet_GL_FLOAT(GL10), (0 % Int32), this.textureVertexFloatBuffer)
        AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), (0 % Int32), (4 % Int32))
        AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
        nothing
end

