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
# package org.allbinary.emulator.device
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.eclipse.swt.graphics.ImageLoader
# java-import org.eclipse.swt.graphics.PaletteData
# java-import org.allbinary.AvianUtil
# java-import org.allbinary.data.resource.ResourceUtil
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.graphics.opengles.OpenGLCapabilities
# java-import org.allbinary.image.PreResourceImageUtil
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings

#TTF
# extends TrueTypeFontUtilBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TrueTypeFontUtil <: JObject
    preResourceImageUtil_pTrueTypeFontUtil::Any
    widthFloatArray_pTrueTypeFontUtil::Any
    fontImage::Any
    widthScale_pTrueTypeFontUtil::Float32
    TrueTypeFontUtil() = new(nothing, nothing, nothing, 0.0f0)
end

const TrueTypeFontUtil_instanceValue = Ref{Any}(nothing)
const TrueTypeFontUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{TrueTypeFontUtil})
    if !TrueTypeFontUtil_instanceSet[]
        TrueTypeFontUtil_instanceSet[] = true
        TrueTypeFontUtil_instanceValue[] = AllBinary.newTrueTypeFontUtil()
    end
    TrueTypeFontUtil_instanceValue[]
end
function staticSet_instance(::Type{TrueTypeFontUtil}, value)
    TrueTypeFontUtil_instanceSet[] = true
    TrueTypeFontUtil_instanceValue[] = value
end

function initFieldsTrueTypeFontUtil(this::TrueTypeFontUtil)
    this.preResourceImageUtil_pTrueTypeFontUtil = AllBinary.getInstance(PreResourceImageUtil)
    
    this.fontImage = staticGet_NULL_OPENGL_IMAGE(OpenGLESImage)
    
    nothing
end


function getInstance(::Type{TrueTypeFontUtil})
        return staticGet_instance(TrueTypeFontUtil)
end


function initTrueTypeFontUtil(this::TrueTypeFontUtil)
        jInitBase(:TrueTypeFontUtilBase, this, (2 % Int32))
        initFieldsTrueTypeFontUtil(this)
        if AllBinary.isAvian(AvianUtil)
            this.widthFloatArray_pTrueTypeFontUtil = Float32[1504.0f0, 967.0f0, 527.0f0, 961.0f0, 957.0f0, 1087.0f0, 920.0f0, 954.0f0, 973.0f0, 961.0f0, 955.0f0, 1296.0f0, 1013.0f0, 1106.0f0, 1167.0f0, 815.0f0, 815.0f0, 1216.0f0, 1110.0f0, 170.0f0, 520.0f0, 1056.0f0, 815.0f0, 1448.0f0, 1142.0f0, 1345.0f0, 927.0f0, 1345.0f0, 1030.0f0, 920.0f0, 1096.0f0, 1119.0f0, 1219.0f0, 1841.0f0, 1166.0f0, 1147.0f0, 1005.0f0, 879.0f0, 965.0f0, 792.0f0, 964.0f0, 927.0f0, 753.0f0, 1034.0f0, 916.0f0, 196.0f0, 469.0f0, 877.0f0, 166.0f0, 1563.0f0, 916.0f0, 1007.0f0, 965.0f0, 964.0f0, 631.0f0, 777.0f0, 649.0f0, 917.0f0, 1026.0f0, 1548.0f0, 993.0f0, 1028.0f0, 795.0f0, 241.0f0, 798.0f0, 241.0f0, 905.0f0, 1477.0f0, 393.0f0, 961.0f0, 961.0f0, 961.0f0, 961.0f0, 555.0f0, 1029.0f0, 1010.0f0, 1378.0f0, 952.0f0, 952.0f0, 952.0f0, 952.0f0, 463.0f0, 463.0f0, 926.0f0, 961.0f0, 491.0f0, 930.0f0, 457.0f0, 457.0f0, 644.0f0, 643.0f0, 326.0f0, 186.0f0, 1219.0f0, 241.0f0, 1599.0f0, 961.0f0, 302.0f0, 711.0f0, 961.0f0, 961.0f0, 710.0f0, 141.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0]
        else
            this.widthFloatArray_pTrueTypeFontUtil = Float32[1504.0f0, 967.0f0, 527.0f0, 961.0f0, 957.0f0, 1087.0f0, 920.0f0, 954.0f0, 973.0f0, 961.0f0, 955.0f0, 1296.0f0, 1013.0f0, 1106.0f0, 1167.0f0, 815.0f0, 815.0f0, 1216.0f0, 1110.0f0, 170.0f0, 520.0f0, 1056.0f0, 815.0f0, 1448.0f0, 1142.0f0, 1345.0f0, 927.0f0, 1345.0f0, 1030.0f0, 920.0f0, 1096.0f0, 1119.0f0, 1219.0f0, 1841.0f0, 1166.0f0, 1147.0f0, 1005.0f0, 879.0f0, 965.0f0, 792.0f0, 964.0f0, 927.0f0, 753.0f0, 1034.0f0, 916.0f0, 196.0f0, 469.0f0, 877.0f0, 166.0f0, 1563.0f0, 916.0f0, 1007.0f0, 965.0f0, 964.0f0, 631.0f0, 777.0f0, 649.0f0, 917.0f0, 1026.0f0, 1548.0f0, 993.0f0, 1028.0f0, 795.0f0, 241.0f0, 798.0f0, 241.0f0, 905.0f0, 1477.0f0, 393.0f0, 961.0f0, 555.0f0, 1029.0f0, 1010.0f0, 1378.0f0, 952.0f0, 463.0f0, 463.0f0, 926.0f0, 961.0f0, 491.0f0, 930.0f0, 457.0f0, 457.0f0, 644.0f0, 643.0f0, 326.0f0, 186.0f0, 1219.0f0, 241.0f0, 1599.0f0, 961.0f0, 302.0f0, 711.0f0, 961.0f0, 961.0f0, 710.0f0, 141.0f0, 1504.0f0, 1504.0f0]
        end
        this.widthScale_pTrueTypeFontUtil = ((this.scale == (2 % Int32)) ? 1.2f0 : 1.0f0)
        nothing
end

function newTrueTypeFontUtil()
    initializeJavaClass(TrueTypeFontUtil)
    this = TrueTypeFontUtil()
    initTrueTypeFontUtil(this)
    this
end


function getFontBitmapGL(this::TrueTypeFontUtil, gl::jOverloadType(:GL10), filename, cellSize, basicColor::jOverloadType(:BasicColor))
        try
            if this.fontImage === staticGet_NULL_OPENGL_IMAGE(OpenGLESImage)
                local canvasStrings = AllBinary.getInstance(CanvasStrings)
                local openGLCapabilities = AllBinary.getInstance(OpenGLCapabilities)
                if AllBinary.isTextureSizeValid(openGLCapabilities, (1024 % Int32)) && this.scale == (2 % Int32)
                    local FONT_ATLAS_1024 = "/font_1024.png"
                    image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_1024))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil_pTrueTypeFontUtil, image))
                elseif AllBinary.isTextureSizeValid(openGLCapabilities, (512 % Int32))
                    FONT_ATLAS_512 = "/font_512.png"
                    image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_512))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil_pTrueTypeFontUtil, image))
                else
                    local FONT_ATLAS_512 = "/font_512.png"
                    local image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_512))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil_pTrueTypeFontUtil, image))
                end
                return this.fontImage
            else
                return this.fontImage
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putOE(PreLogUtil, commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e)
            throw(jNewException("RuntimeException", ""))
        end
end


function saveFontAtlasAsFile(this::TrueTypeFontUtil)
        local image = AllBinary.getFontBitmap(this, nothing, this.cellSize, AllBinary.getInstance(BasicColorFactory).WHITE)
        local imageLoader = AllBinary.newImageLoader()
        local width::Int32 = AllBinary.getWidth(image)
        local height::Int32 = AllBinary.getHeight(image)
        local pixels = jArrayLocal(Int32, jNewArray(Int32, width * height, Int32(0)))
        AllBinary.getRGB(image, pixels, (0 % Int32), width, (0 % Int32), (0 % Int32), width, height)
        local imageData = AllBinary.newImageData(width, height, (32 % Int32), AllBinary.newPaletteData((0xFF0000 % Int32), (0xFF00 % Int32), (0xFF % Int32)))
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(pixels)
            try
            pixels[index + 1] &= (0xFFFFFF % Int32)
            finally
                index += Int32(1)
            end
            end
        end
        let
            local row::Int32 = (0 % Int32)
            while row < height
            try
            AllBinary.setPixels(imageData, (0 % Int32), row, width, pixels, row * width)
            finally
                row += Int32(1)
            end
            end
        end
        imageData.transparentPixel = AllBinary.getPixel(imageData, (0 % Int32), (0 % Int32))
        imageLoader.data = Any[imageData]
        AllBinary.save(imageLoader, jAdd(AllBinary.getInstance(CommonSeps).PERIOD, AllBinary.getInstance(CanvasStrings).FONT_ATLAS), staticGet_IMAGE_PNG(SWT))
        nothing
end


function getFontBitmap(this::TrueTypeFontUtil, filename, cellSize, basicColor::jOverloadType(:BasicColor))
        local cellsPerRow2::Int32 = this.CELLS_PER_ROW * (2 % Int32)
        local cellsPerRow3::Int32 = this.CELLS_PER_ROW * (3 % Int32)
        local cellsPerRow4::Int32 = this.CELLS_PER_ROW * (4 % Int32)
        local cellsPerRow5::Int32 = this.CELLS_PER_ROW * (5 % Int32)
        local cellsPerRow6::Int32 = this.CELLS_PER_ROW * (6 % Int32)
        local cellsPerRow7::Int32 = this.CELLS_PER_ROW * (7 % Int32)
        local image = AllBinary.createImage(Image, this.textureSize, this.textureSize)
        local graphics = AllBinary.getGraphics(image)
        AllBinary.setColor(graphics, AllBinary.intValue(basicColor))
        local biggestHeight::Int32 = (0 % Int32)
        local bounds = AllBinary.newRectangle(AllBinary.createXY(AllBinary.getInstance(PointFactory), (0 % Int32), (0 % Int32)), cellSize, cellSize)
        local x::Int32 = Int32(0)
        local y::Int32 = Int32(0)
        let
            local index::Int32 = (0 % Int32)
            while index < this.size
            try
            this.characterArray[(0 % Int32) + 1] = AllBinary.charAt(this.pattern, index)
            this._characterWidth[index + 1] = AllBinary.getMaxX(bounds)
            if AllBinary.getMaxY(bounds) - AllBinary.getX(AllBinary.getPoint(bounds)) > biggestHeight
                biggestHeight = AllBinary.getMaxY(bounds) - AllBinary.getX(AllBinary.getPoint(bounds))
            end
            x = (index % this.CELLS_PER_ROW) * cellSize
            x += (cellSize >> (1 % Int32))
            x -= (this._characterWidth[index + 1] >> (1 % Int32))
            y = -(cellSize >> (1 % Int32))
            if index >= this.CELLS_PER_ROW
                y += cellSize
            end
            if index >= cellsPerRow2
                y += cellSize
            end
            if index >= cellsPerRow3
                y += cellSize
            end
            if index >= cellsPerRow4
                y += cellSize
            end
            if index >= cellsPerRow5
                y += cellSize
            end
            if index >= cellsPerRow6
                y += cellSize
            end
            if index >= cellsPerRow7
                y += cellSize
            end
            y += cellSize
            y -= (cellSize >> (2 % Int32))
            AllBinary.drawChar(graphics, this.characterArray[(0 % Int32) + 1], x, y, (0 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        return image
end


function getFontWidths(this::TrueTypeFontUtil, filename, fontSize)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        let
            local index::Int32 = (0 % Int32)
            while index < this.size
            try
            this.characterArray[(0 % Int32) + 1] = AllBinary.charAt(this.pattern, index)
            if this.characterArray[(0 % Int32) + 1] == UInt16(' ')
                this._characterWidth[index + 1] = (jDivide(fontSize, (4 % Int32)))
            else
                local shortPatternIndex::Int32 = AllBinary.indexOf(this.shortPattern, this.characterArray[(0 % Int32) + 1])
                local w::Int32 = (jToInt32((jDivide(this.widthFloatArray_pTrueTypeFontUtil[shortPatternIndex + 1], 75.0f0))) % Int32) + (19 % Int32)
                this._characterWidth[index + 1] = w
                if this.characterArray[(0 % Int32) + 1] == UInt16('.') || this.characterArray[(0 % Int32) + 1] == UInt16('1')
                    this._characterWidth[index + 1] += (4 % Int32)
                end
                if this.characterArray[(0 % Int32) + 1] >= UInt16('a') && this.characterArray[(0 % Int32) + 1] < UInt16('k')
                    this._characterWidth[index + 1] -= (2 % Int32)
                end
                if this.characterArray[(0 % Int32) + 1] >= UInt16('k') && this.characterArray[(0 % Int32) + 1] < UInt16('v')
                    this._characterWidth[index + 1] -= (4 % Int32)
                end
                if this.characterArray[(0 % Int32) + 1] >= UInt16('v') && this.characterArray[(0 % Int32) + 1] < UInt16('z')
                    this._characterWidth[index + 1] -= (8 % Int32)
                end
                if this.characterArray[(0 % Int32) + 1] == UInt16('D')
                    this._characterWidth[index + 1] -= (4 % Int32)
                end
                if this.characterArray[(0 % Int32) + 1] >= UInt16('A') && this.characterArray[(0 % Int32) + 1] <= UInt16('Z')
                    this._characterWidth[index + 1] -= (2 % Int32)
                end
            end
            this._characterWidth[index + 1] = jNarrow(Int32, (this._characterWidth[index + 1] * this.widthScale_pTrueTypeFontUtil))
            finally
                index += Int32(1)
            end
            end
        end
        return this._characterWidth
end

