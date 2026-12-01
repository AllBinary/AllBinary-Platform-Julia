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

#TTF
# extends TrueTypeFontUtilBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TrueTypeFontUtil <: JObject
    preResourceImageUtil::Any
    widthFloatArray::Any
    fontImage::Any
    widthScale::Float32
    TrueTypeFontUtil() = new()
end

const TrueTypeFontUtil_instanceValue = Ref{Any}(nothing)
const TrueTypeFontUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{TrueTypeFontUtil})
    if !TrueTypeFontUtil_instanceSet[]
        TrueTypeFontUtil_instanceSet[] = true
        TrueTypeFontUtil_instanceValue[] = newTrueTypeFontUtil()
    end
    TrueTypeFontUtil_instanceValue[]
end
function staticSet_instance(::Type{TrueTypeFontUtil}, value)
    TrueTypeFontUtil_instanceSet[] = true
    TrueTypeFontUtil_instanceValue[] = value
end

function initFieldsTrueTypeFontUtil(this::TrueTypeFontUtil)
    this.preResourceImageUtil = nothing
    this.widthFloatArray = nothing
    this.fontImage = nothing
    this.widthScale = 0.0f0
    this.preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
    this.widthFloatArray = nothing
    this.fontImage = staticGet_NULL_OPENGL_IMAGE(OpenGLESImage)
    
    nothing
end


function getInstance(::Type{TrueTypeFontUtil})
        return staticGet_instance(TrueTypeFontUtil)
end


function initTrueTypeFontUtil(this::TrueTypeFontUtil)
        initTrueTypeFontUtilBase(this, Int32(2))
        initFieldsTrueTypeFontUtil(this)
        if AllBinary.isAvian(AvianUtil)
            this.widthFloatArray = Float32[1504.0f0, 967.0f0, 527.0f0, 961.0f0, 957.0f0, 1087.0f0, 920.0f0, 954.0f0, 973.0f0, 961.0f0, 955.0f0, 1296.0f0, 1013.0f0, 1106.0f0, 1167.0f0, 815.0f0, 815.0f0, 1216.0f0, 1110.0f0, 170.0f0, 520.0f0, 1056.0f0, 815.0f0, 1448.0f0, 1142.0f0, 1345.0f0, 927.0f0, 1345.0f0, 1030.0f0, 920.0f0, 1096.0f0, 1119.0f0, 1219.0f0, 1841.0f0, 1166.0f0, 1147.0f0, 1005.0f0, 879.0f0, 965.0f0, 792.0f0, 964.0f0, 927.0f0, 753.0f0, 1034.0f0, 916.0f0, 196.0f0, 469.0f0, 877.0f0, 166.0f0, 1563.0f0, 916.0f0, 1007.0f0, 965.0f0, 964.0f0, 631.0f0, 777.0f0, 649.0f0, 917.0f0, 1026.0f0, 1548.0f0, 993.0f0, 1028.0f0, 795.0f0, 241.0f0, 798.0f0, 241.0f0, 905.0f0, 1477.0f0, 393.0f0, 961.0f0, 961.0f0, 961.0f0, 961.0f0, 555.0f0, 1029.0f0, 1010.0f0, 1378.0f0, 952.0f0, 952.0f0, 952.0f0, 952.0f0, 463.0f0, 463.0f0, 926.0f0, 961.0f0, 491.0f0, 930.0f0, 457.0f0, 457.0f0, 644.0f0, 643.0f0, 326.0f0, 186.0f0, 1219.0f0, 241.0f0, 1599.0f0, 961.0f0, 302.0f0, 711.0f0, 961.0f0, 961.0f0, 710.0f0, 141.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0, 1504.0f0]
        else
            this.widthFloatArray = Float32[1504.0f0, 967.0f0, 527.0f0, 961.0f0, 957.0f0, 1087.0f0, 920.0f0, 954.0f0, 973.0f0, 961.0f0, 955.0f0, 1296.0f0, 1013.0f0, 1106.0f0, 1167.0f0, 815.0f0, 815.0f0, 1216.0f0, 1110.0f0, 170.0f0, 520.0f0, 1056.0f0, 815.0f0, 1448.0f0, 1142.0f0, 1345.0f0, 927.0f0, 1345.0f0, 1030.0f0, 920.0f0, 1096.0f0, 1119.0f0, 1219.0f0, 1841.0f0, 1166.0f0, 1147.0f0, 1005.0f0, 879.0f0, 965.0f0, 792.0f0, 964.0f0, 927.0f0, 753.0f0, 1034.0f0, 916.0f0, 196.0f0, 469.0f0, 877.0f0, 166.0f0, 1563.0f0, 916.0f0, 1007.0f0, 965.0f0, 964.0f0, 631.0f0, 777.0f0, 649.0f0, 917.0f0, 1026.0f0, 1548.0f0, 993.0f0, 1028.0f0, 795.0f0, 241.0f0, 798.0f0, 241.0f0, 905.0f0, 1477.0f0, 393.0f0, 961.0f0, 555.0f0, 1029.0f0, 1010.0f0, 1378.0f0, 952.0f0, 463.0f0, 463.0f0, 926.0f0, 961.0f0, 491.0f0, 930.0f0, 457.0f0, 457.0f0, 644.0f0, 643.0f0, 326.0f0, 186.0f0, 1219.0f0, 241.0f0, 1599.0f0, 961.0f0, 302.0f0, 711.0f0, 961.0f0, 961.0f0, 710.0f0, 141.0f0, 1504.0f0, 1504.0f0]
        end
        this.widthScale = ((this.scale == Int32(2)) ? 1.2f0 : 1.0f0)
        nothing
end

function newTrueTypeFontUtil()
    this = TrueTypeFontUtil()
    initTrueTypeFontUtil(this)
    this
end


function getFontBitmapGL(this::TrueTypeFontUtil, gl, filename, cellSize, basicColor)
        try
            if this.fontImage === staticGet_NULL_OPENGL_IMAGE(OpenGLESImage)
                local canvasStrings = AllBinary.getInstance(CanvasStrings)
                local openGLCapabilities = AllBinary.getInstance(OpenGLCapabilities)
                if AllBinary.isTextureSizeValid(openGLCapabilities, Int32(1024)) && this.scale == Int32(2)
                    local FONT_ATLAS_1024 = "/font_1024.png"
                    image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_1024))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil, image))
                elseif AllBinary.isTextureSizeValid(openGLCapabilities, Int32(512))
                    FONT_ATLAS_512 = "/font_512.png"
                    image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_512))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil, image))
                else
                    local FONT_ATLAS_512 = "/font_512.png"
                    local image = AllBinary.createImageFromInputStream(Image, AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), FONT_ATLAS_512))
                    AllBinary.setName(image, canvasStrings.FONT_ATLAS)
                    this.fontImage = (AllBinary.encapsulate(this.preResourceImageUtil, image))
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
        local imageLoader = newImageLoader()
        local width::Int32 = AllBinary.getWidth(image)
        local height::Int32 = AllBinary.getHeight(image)
        local pixels = jNewArray(Int32, width * height, Int32(0))
        AllBinary.getRGB(image, pixels, Int32(0), width, Int32(0), Int32(0), width, height)
        local imageData = newImageData(width, height, Int32(32), newPaletteData(Int32(0xFF0000), Int32(0xFF00), Int32(0xFF)))
        let
            local index::Int32 = Int32(0)
            while index < jArrayLength(pixels)
            try
            pixels[index + 1] &= Int32(0xFFFFFF)
            finally
                index += Int32(1)
            end
            end
        end
        let
            local row::Int32 = Int32(0)
            while row < height
            try
            AllBinary.setPixels(imageData, Int32(0), row, width, pixels, row * width)
            finally
                row += Int32(1)
            end
            end
        end
        imageData.transparentPixel = AllBinary.getPixel(imageData, Int32(0), Int32(0))
        imageLoader.data = Any[imageData]
        AllBinary.save(imageLoader, AllBinary.getInstance(CommonSeps).PERIOD + AllBinary.getInstance(CanvasStrings).FONT_ATLAS, staticGet_IMAGE_PNG(SWT))
        nothing
end


function getFontBitmap(this::TrueTypeFontUtil, filename, cellSize, basicColor)
        local cellsPerRow2::Int32 = this.CELLS_PER_ROW * Int32(2)
        local cellsPerRow3::Int32 = this.CELLS_PER_ROW * Int32(3)
        local cellsPerRow4::Int32 = this.CELLS_PER_ROW * Int32(4)
        local cellsPerRow5::Int32 = this.CELLS_PER_ROW * Int32(5)
        local cellsPerRow6::Int32 = this.CELLS_PER_ROW * Int32(6)
        local cellsPerRow7::Int32 = this.CELLS_PER_ROW * Int32(7)
        local image = AllBinary.createImage(Image, this.textureSize, this.textureSize)
        local graphics = AllBinary.getGraphics(image)
        AllBinary.setColor(graphics, AllBinary.intValue(basicColor))
        local biggestHeight::Int32 = Int32(0)
        local bounds = newRectangle(AllBinary.createXY(AllBinary.getInstance(PointFactory), Int32(0), Int32(0)), cellSize, cellSize)
        local x::Int32 = Int32(0)
        local y::Int32 = Int32(0)
        let
            local index::Int32 = Int32(0)
            while index < this.size
            try
            this.characterArray[Int32(0) + 1] = AllBinary.charAt(this.pattern, index)
            this._characterWidth[index + 1] = AllBinary.getMaxX(bounds)
            if AllBinary.getMaxY(bounds) - AllBinary.getX(AllBinary.getPoint(bounds)) > biggestHeight
                biggestHeight = AllBinary.getMaxY(bounds) - AllBinary.getX(AllBinary.getPoint(bounds))
            end
            x = (index % this.CELLS_PER_ROW) * cellSize
            x += (cellSize >> Int32(1))
            x -= (this._characterWidth[index + 1] >> Int32(1))
            y = -(cellSize >> Int32(1))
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
            y -= (cellSize >> Int32(2))
            AllBinary.drawChar(graphics, this.characterArray[Int32(0) + 1], x, y, Int32(0))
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
            local index::Int32 = Int32(0)
            while index < this.size
            try
            this.characterArray[Int32(0) + 1] = AllBinary.charAt(this.pattern, index)
            if this.characterArray[Int32(0) + 1] == UInt16(' ')
                this._characterWidth[index + 1] = (fontSize ÷ Int32(4))
            else
                local shortPatternIndex::Int32 = AllBinary.indexOf(this.shortPattern, this.characterArray[Int32(0) + 1])
                local w::Int32 = (jToInt32((this.widthFloatArray[shortPatternIndex + 1] ÷ 75.0f0)) % Int32) + Int32(19)
                this._characterWidth[index + 1] = w
                if this.characterArray[Int32(0) + 1] == UInt16('.') || this.characterArray[Int32(0) + 1] == UInt16('1')
                    this._characterWidth[index + 1] += Int32(4)
                end
                if this.characterArray[Int32(0) + 1] >= UInt16('a') && this.characterArray[Int32(0) + 1] < UInt16('k')
                    this._characterWidth[index + 1] -= Int32(2)
                end
                if this.characterArray[Int32(0) + 1] >= UInt16('k') && this.characterArray[Int32(0) + 1] < UInt16('v')
                    this._characterWidth[index + 1] -= Int32(4)
                end
                if this.characterArray[Int32(0) + 1] >= UInt16('v') && this.characterArray[Int32(0) + 1] < UInt16('z')
                    this._characterWidth[index + 1] -= Int32(8)
                end
                if this.characterArray[Int32(0) + 1] == UInt16('D')
                    this._characterWidth[index + 1] -= Int32(4)
                end
                if this.characterArray[Int32(0) + 1] >= UInt16('A') && this.characterArray[Int32(0) + 1] <= UInt16('Z')
                    this._characterWidth[index + 1] -= Int32(2)
                end
            end
            this._characterWidth[index + 1] = (((this._characterWidth[index + 1] * this.widthScale)) % Int32)
            finally
                index += Int32(1)
            end
            end
        end
        return this._characterWidth
end

