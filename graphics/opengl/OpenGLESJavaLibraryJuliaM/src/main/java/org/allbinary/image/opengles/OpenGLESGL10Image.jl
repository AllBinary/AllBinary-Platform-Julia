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

# extends OpenGLESImage: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL10Image <: JObject
    textureVertexFloatBuffer::Any
    realOpenGLESImageDraw::Any
    openGLESImageDraw::Any
    OpenGLESGL10Image() = new()
end


function initFieldsOpenGLESGL10Image(this::OpenGLESGL10Image)
    this.textureVertexFloatBuffer = nothing
    this.realOpenGLESImageDraw = nothing
    this.openGLESImageDraw = nothing
    this.textureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(2)), AllBinary.nativeOrder(ByteOrder)))
    this.realOpenGLESImageDraw = newOpenGLESImageDraw() #= Java anonymous class body: implement it as a named type
        this.glUtil = AllBinary.getInstance(GLUtil)
        this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        this.textureVertexFloatBuffer = this.textureVertexFloatBuffer
        this.regionTextureRectangleFloatArray = jNewArray(Float32, Int32(8), 0.0f0)
        this.regionTextureVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(2)), AllBinary.nativeOrder(ByteOrder)))
        this.regionRectangleFloatArray = Float32[0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0]
        this.regionRectangleVertexFloatBuffer = AllBinary.asFloatBuffer(AllBinary.order(AllBinary.allocateDirect(ByteBuffer, Int32(4) * Int32(4) * Int32(3)), AllBinary.nativeOrder(ByteOrder)))
        this.openGLESImageProperties = this.openGLESImageProperties
        

function drawRegion(this::OpenGLESGL10Image, gl, viewHeight, x_src, y_src, width, height, x, y, z)
            local imageWidth::Int32 = AllBinary.getWidth(this)
            local imageHeight::Int32 = AllBinary.getHeight(this)
            this.regionRectangleFloatArray[Int32(7) + 1] = Float32(viewHeight)
            this.regionRectangleFloatArray[Int32(1) + 1] = this.regionRectangleFloatArray[Int32(7) + 1] - height
            this.regionRectangleFloatArray[Int32(3) + 1] = width
            this.regionRectangleFloatArray[Int32(4) + 1] = this.regionRectangleFloatArray[Int32(1) + 1]
            this.regionRectangleFloatArray[Int32(9) + 1] = this.regionRectangleFloatArray[Int32(3) + 1]
            this.regionRectangleFloatArray[Int32(10) + 1] = this.regionRectangleFloatArray[Int32(7) + 1]
            this.regionTextureRectangleFloatArray[Int32(0) + 1] = x_src ÷ imageWidth
            this.regionTextureRectangleFloatArray[Int32(1) + 1] = (y_src + height) ÷ imageHeight
            this.regionTextureRectangleFloatArray[Int32(2) + 1] = (x_src + width) ÷ imageWidth
            this.regionTextureRectangleFloatArray[Int32(3) + 1] = this.regionTextureRectangleFloatArray[Int32(1) + 1]
            this.regionTextureRectangleFloatArray[Int32(4) + 1] = this.regionTextureRectangleFloatArray[Int32(0) + 1]
            this.regionTextureRectangleFloatArray[Int32(5) + 1] = y_src ÷ imageHeight
            this.regionTextureRectangleFloatArray[Int32(6) + 1] = this.regionTextureRectangleFloatArray[Int32(2) + 1]
            this.regionTextureRectangleFloatArray[Int32(7) + 1] = this.regionTextureRectangleFloatArray[Int32(5) + 1]
            local u_center::Float32 = (this.regionTextureRectangleFloatArray[Int32(0) + 1] + this.regionTextureRectangleFloatArray[Int32(2) + 1]) / 2.0f0
            local v_center::Float32 = (this.regionTextureRectangleFloatArray[Int32(5) + 1] + this.regionTextureRectangleFloatArray[Int32(1) + 1]) / 2.0f0
            AllBinary.rotateUVs(this.glUtil, this.regionTextureRectangleFloatArray, Float32(-this.openGLESImageProperties.angle), u_center, v_center)
            AllBinary.glPushMatrix(gl)
            local imageProcessor = this.imageProcessor
            AllBinary.translate(this.openGLESImageTranslate, gl, this, Float32(x), Float32(-y))
            AllBinary.scale(imageProcessor, gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
            AllBinary.colorMask(imageProcessor, gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
            AllBinary.translate2(this.openGLESImageTranslate, gl, this)
            AllBinary.put(this.regionRectangleVertexFloatBuffer, this.regionRectangleFloatArray)
            AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, Int32(0))
            AllBinary.glVertexPointer(gl, Int32(3), staticGet_GL_FLOAT(GL10), Int32(0), this.regionRectangleVertexFloatBuffer)
            AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
            AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.put(this.regionTextureVertexFloatBuffer, this.regionTextureRectangleFloatArray)
            AllBinary.position(this.glUtil, this.regionTextureVertexFloatBuffer, Int32(0))
            AllBinary.glTexCoordPointer(gl, Int32(2), staticGet_GL_FLOAT(GL10), Int32(0), this.regionTextureVertexFloatBuffer)
            AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), Int32(0), Int32(4))
            AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glPopMatrix(gl)
        nothing
end
        

function draw(this::OpenGLESGL10Image, gl, x, y, z)
            local width::Int32 = AllBinary.getWidth(this)
            local height::Int32 = AllBinary.getHeight(this)
            this.regionRectangleFloatArray[Int32(7) + 1] = Float32(AllBinary.getLastHeight(this.displayInfoSingleton))
            this.regionRectangleFloatArray[Int32(1) + 1] = this.regionRectangleFloatArray[Int32(7) + 1] - height
            this.regionRectangleFloatArray[Int32(3) + 1] = Float32(width)
            this.regionRectangleFloatArray[Int32(4) + 1] = this.regionRectangleFloatArray[Int32(1) + 1]
            this.regionRectangleFloatArray[Int32(9) + 1] = this.regionRectangleFloatArray[Int32(3) + 1]
            this.regionRectangleFloatArray[Int32(10) + 1] = this.regionRectangleFloatArray[Int32(7) + 1]
            this.regionTextureRectangleFloatArray[Int32(0) + 1] = 0.0f0
            this.regionTextureRectangleFloatArray[Int32(1) + 1] = 1.0f0
            this.regionTextureRectangleFloatArray[Int32(2) + 1] = 1.0f0
            this.regionTextureRectangleFloatArray[Int32(3) + 1] = 1.0f0
            this.regionTextureRectangleFloatArray[Int32(4) + 1] = 0.0f0
            this.regionTextureRectangleFloatArray[Int32(5) + 1] = 0.0f0
            this.regionTextureRectangleFloatArray[Int32(6) + 1] = 1.0f0
            this.regionTextureRectangleFloatArray[Int32(7) + 1] = 0.0f0
            AllBinary.glPushMatrix(gl)
            AllBinary.translate(this.openGLESImageTranslate, gl, this, Float32(x), Float32(-y))
            imageProcessor = this.imageProcessor
            AllBinary.scale(imageProcessor, gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
            AllBinary.colorMask(imageProcessor, gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
            AllBinary.translate2(this.openGLESImageTranslate, gl, this)
            AllBinary.put(this.regionRectangleVertexFloatBuffer, this.regionRectangleFloatArray)
            AllBinary.position(this.glUtil, this.regionRectangleVertexFloatBuffer, Int32(0))
            AllBinary.glVertexPointer(gl, Int32(3), staticGet_GL_FLOAT(GL10), Int32(0), this.regionRectangleVertexFloatBuffer)
            AllBinary.glEnableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
            AllBinary.glEnableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.rotateUVs(this.glUtil, this.regionTextureRectangleFloatArray, Float32(-this.openGLESImageProperties.angle), 0.5f0, 0.5f0)
            AllBinary.position(this.glUtil, this.textureVertexFloatBuffer, Int32(0))
            AllBinary.put(this.textureVertexFloatBuffer, this.regionTextureRectangleFloatArray)
            AllBinary.position(this.glUtil, this.textureVertexFloatBuffer, Int32(0))
            AllBinary.glTexCoordPointer(gl, Int32(2), staticGet_GL_FLOAT(GL10), Int32(0), this.textureVertexFloatBuffer)
            AllBinary.glDrawArrays(gl, staticGet_GL_TRIANGLE_STRIP(GL10), Int32(0), Int32(4))
            AllBinary.glDisableClientState(gl, staticGet_GL_VERTEX_ARRAY(GL10))
            AllBinary.glDisableClientState(gl, staticGet_GL_TEXTURE_COORD_ARRAY(GL10))
            AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.glPopMatrix(gl)
        nothing
end =#
    this.openGLESImageDraw = AllBinary.getInstance(OpenGLESImageDraw)
    nothing
end


function initOpenGLESGL10Image(this::OpenGLESGL10Image, image, bitmapFactory, textureFactory)
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        initFieldsOpenGLESGL10Image(this)
        AllBinary.initVertices(this)
        nothing
end

function newOpenGLESGL10Image(image, bitmapFactory, textureFactory)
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


function set(this::OpenGLESGL10Image, gl)
        local gl10 = (gl)
        if AllBinary.initTexture(this, gl10)
            AllBinary.load(this.textureFactory, gl10, staticGet_GL_TEXTURE_2D(GL10), Int32(0), this, Int32(0), true)
            AllBinary.glDisable(gl10, staticGet_GL_TEXTURE_2D(GL10))
            this.openGLESImageDraw = this.realOpenGLESImageDraw
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl10, this)
        end
        nothing
end


function drawRegion(this::OpenGLESGL10Image, gl, viewHeight, x_src, y_src, width, height, x, y, z)
        AllBinary.drawRegion(this.openGLESImageDraw, gl, viewHeight, x_src, y_src, width, height, x, y, z)
        nothing
end


function draw(this::OpenGLESGL10Image, gl, x, y, z)
        AllBinary.draw(this.openGLESImageDraw, gl, x, y, z)
        nothing
end

