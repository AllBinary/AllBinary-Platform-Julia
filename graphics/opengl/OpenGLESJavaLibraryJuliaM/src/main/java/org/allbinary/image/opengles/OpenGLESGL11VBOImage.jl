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

#This is not actually VBO impl
# extends OpenGLESImage: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL11VBOImage <: JObject
    glUtil::Any
    textureVertexFloatBuffer::Any
    regionRectangleFloatArray::Any
    regionRectangleVertexFloatBuffer::Any
    regionTextureRectangleFloatArray::Any
    regionTextureVertexFloatBuffer::Any
    OpenGLESGL11VBOImage() = new()
end


function initFieldsOpenGLESGL11VBOImage(this::OpenGLESGL11VBOImage)
    this.glUtil = nothing
    this.textureVertexFloatBuffer = nothing
    this.regionRectangleFloatArray = nothing
    this.regionRectangleVertexFloatBuffer = nothing
    this.regionTextureRectangleFloatArray = nothing
    this.regionTextureVertexFloatBuffer = nothing
    this.glUtil = AllBinary.getInstance(GLUtil)
    this.textureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(2)), AllBinary.nativeOrder(ByteOrder)))
    this.regionRectangleFloatArray = Float32[0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0]
    this.regionRectangleVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(3)), AllBinary.nativeOrder(ByteOrder)))
    this.regionTextureRectangleFloatArray = jNewArray(Float32, Int32(8), 0.0f0)
    this.regionTextureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(2)), AllBinary.nativeOrder(ByteOrder)))
    nothing
end


function initOpenGLESGL11VBOImage(this::OpenGLESGL11VBOImage, image, bitmapFactory, textureFactory)
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        initFieldsOpenGLESGL11VBOImage(this)
        AllBinary.initVertices(this)
        AllBinary.put(this.regionRectangleVertexFloatBuffer, AllBinary.wrap(FloatBuffer, this.regionRectangleFloatArray))
        AllBinary.put(this.regionTextureVertexFloatBuffer, AllBinary.wrap(FloatBuffer, this.regionTextureRectangleFloatArray))
        nothing
end

function newOpenGLESGL11VBOImage(image, bitmapFactory, textureFactory)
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


function set(this::OpenGLESGL11VBOImage, gl)
        local gl10 = (gl)
        if AllBinary.initTexture(this, gl10)
            AllBinary.load(this.textureFactory, gl10, staticGet_GL_TEXTURE_2D(GL10), Int32(0), this, Int32(0), true)
            AllBinary.glDisable(gl10, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl10, this)
        end
        nothing
end


function drawRegion(this::OpenGLESGL11VBOImage, gl, viewHeight, x_src, y_src, width, height, x, y, z)
        this.regionRectangleFloatArray[Int32(0) + 1] = Float32(x)
        this.regionRectangleFloatArray[Int32(7) + 1] = Float32(viewHeight - y)
        this.regionRectangleFloatArray[Int32(1) + 1] = this.regionRectangleFloatArray[Int32(7) + 1] - height
        this.regionRectangleFloatArray[Int32(3) + 1] = Float32(x) + width
        this.regionRectangleFloatArray[Int32(4) + 1] = this.regionRectangleFloatArray[Int32(1) + 1]
        this.regionRectangleFloatArray[Int32(6) + 1] = Float32(x)
        this.regionRectangleFloatArray[Int32(9) + 1] = this.regionRectangleFloatArray[Int32(3) + 1]
        this.regionRectangleFloatArray[Int32(10) + 1] = this.regionRectangleFloatArray[Int32(7) + 1]
        this.regionTextureRectangleFloatArray[Int32(0) + 1] = x_src / AllBinary.getWidth(this)
        this.regionTextureRectangleFloatArray[Int32(1) + 1] = (y_src + height) / AllBinary.getHeight(this)
        this.regionTextureRectangleFloatArray[Int32(2) + 1] = (x_src + width) / AllBinary.getWidth(this)
        this.regionTextureRectangleFloatArray[Int32(3) + 1] = this.regionTextureRectangleFloatArray[Int32(1) + 1]
        this.regionTextureRectangleFloatArray[Int32(4) + 1] = this.regionTextureRectangleFloatArray[Int32(0) + 1]
        this.regionTextureRectangleFloatArray[Int32(5) + 1] = y_src / AllBinary.getHeight(this)
        this.regionTextureRectangleFloatArray[Int32(6) + 1] = this.regionTextureRectangleFloatArray[Int32(2) + 1]
        this.regionTextureRectangleFloatArray[Int32(7) + 1] = this.regionTextureRectangleFloatArray[Int32(5) + 1]
        AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, Int32(0))
        AllBinary.glVertexPointer(gl, Int32(3), staticGet_GL_FLOAT(GL10), Int32(0), this.regionRectangleVertexFloatBuffer)
        AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
        AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
        AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.position(this.glUtil, this.regionTextureVertexFloatBuffer, Int32(0))
        AllBinary.glTexCoordPointer(gl, Int32(2), staticGet_GL_FLOAT(GL10), Int32(0), this.regionTextureVertexFloatBuffer)
        AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), Int32(0), Int32(4))
        AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
        nothing
end


function draw(this::OpenGLESGL11VBOImage, gl, x, y, z)
        this.regionRectangleFloatArray[Int32(0) + 1] = Float32(x)
        this.regionRectangleFloatArray[Int32(7) + 1] = Float32((AllBinary.getLastHeight(AllBinary.getInstance(DisplayInfoSingleton)) - y))
        this.regionRectangleFloatArray[Int32(1) + 1] = this.regionRectangleFloatArray[Int32(7) + 1] - AllBinary.getHeight(this)
        this.regionRectangleFloatArray[Int32(3) + 1] = Float32((x + AllBinary.getWidth(this)))
        this.regionRectangleFloatArray[Int32(4) + 1] = this.regionRectangleFloatArray[Int32(1) + 1]
        this.regionRectangleFloatArray[Int32(6) + 1] = Float32(x)
        this.regionRectangleFloatArray[Int32(9) + 1] = this.regionRectangleFloatArray[Int32(3) + 1]
        this.regionRectangleFloatArray[Int32(10) + 1] = this.regionRectangleFloatArray[Int32(7) + 1]
        AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, Int32(0))
        AllBinary.glVertexPointer(gl, Int32(3), staticGet_GL_FLOAT(GL10), Int32(0), this.regionRectangleVertexFloatBuffer)
        AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
        AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
        AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.position(this.glUtil, this.textureVertexFloatBuffer, Int32(0))
        AllBinary.glTexCoordPointer(gl, Int32(2), staticGet_GL_FLOAT(GL10), Int32(0), this.textureVertexFloatBuffer)
        AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), Int32(0), Int32(4))
        AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
        AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
        AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
        nothing
end

