# Generated Code Do Not Modify
# package org.allbinary.animation

mutable struct PolygonRasterizer <: JObject
    PolygonRasterizer() = new()
end

const PolygonRasterizer_instanceValue = Ref{Any}(nothing)
const PolygonRasterizer_instanceSet = Ref(false)
function staticGet_instance(::Type{PolygonRasterizer})
    if !PolygonRasterizer_instanceSet[]
        PolygonRasterizer_instanceSet[] = true
        PolygonRasterizer_instanceValue[] = newPolygonRasterizer()
    end
    PolygonRasterizer_instanceValue[]
end
function staticSet_instance(::Type{PolygonRasterizer}, value)
    PolygonRasterizer_instanceSet[] = true
    PolygonRasterizer_instanceValue[] = value
end

function initFieldsPolygonRasterizer(this::PolygonRasterizer)
    nothing
end

function initPolygonRasterizer(this::PolygonRasterizer)
    initFieldsPolygonRasterizer(this)
end

function newPolygonRasterizer()
    this = PolygonRasterizer()
    initPolygonRasterizer(this)
    this
end


function getInstance(::Type{PolygonRasterizer})
        return staticGet_instance(PolygonRasterizer)
end


function getPixelBuffer(this::PolygonRasterizer, svgPath, pathX, pathY, pixelBuffer, width, height)
        local pointCount::Int32 = AllBinary.parsePath(PathParser, svgPath, pathX, pathY, jArrayLength(pathX))
        let
            local i::Int32 = Int32(0)
            while i < jArrayLength(pixelBuffer)
            try
            pixelBuffer[i + 1] = Int32(0xFFFFFFFF)
            finally
                i += Int32(1)
            end
            end
        end
        AllBinary.fillPolygon(AllBinary.getInstance(PolygonRasterizer), pathX, pathY, pointCount, pixelBuffer, width, height, Int32(0xFFFF00FF))
        return pixelBuffer
end


function fillPolygon(this::PolygonRasterizer, polyX, polyY, numPoints, buffer, width, height, colorRGB)
        if numPoints < Int32(3)
            return
        end
        local fixedPoint = AllBinary.getInstance(FixedPoint)
        local x = jNewArray(Int32, numPoints, Int32(0))
        local y = jNewArray(Int32, numPoints, Int32(0))
        local minY::Int32 = height
        local maxY::Int32 = Int32(0)
        let
            local i::Int32 = Int32(0)
            while i < numPoints
            try
            x[i + 1] = AllBinary.toInt(fixedPoint, polyX[i + 1])
            y[i + 1] = AllBinary.toInt(fixedPoint, polyY[i + 1])
            if y[i + 1] < minY
                minY = y[i + 1]
            end
            if y[i + 1] > maxY
                maxY = y[i + 1]
            end
            finally
                i += Int32(1)
            end
            end
        end
        if minY < Int32(0)
            minY = Int32(0)
        end
        if maxY >= height
            maxY = height - Int32(1)
        end
        local scanlineX = jNewArray(Int32, numPoints, Int32(0))
        let
            local scanY::Int32 = minY
            while scanY <= maxY
            try
            local intersectCount::Int32 = Int32(0)
            let
                i = Int32(0)
                while i < numPoints
                try
                local next::Int32 = (i + Int32(1)) % numPoints
                local x1::Int32 = x[i + 1]
                local y1::Int32 = y[i + 1]
                local x2::Int32 = x[next + 1]
                local y2::Int32 = y[next + 1]
                if (y1 < scanY && y2 >= scanY) || (y2 < scanY && y1 >= scanY)
                    if y2 != y1
                        local interX::Int32 = x1 + (scanY - y1) * (x2 - x1) ÷ (y2 - y1)
                        scanlineX[(let old = intersectCount; intersectCount += Int32(1); old end) + 1] = interX
                    end
                end
                finally
                    i += Int32(1)
                end
                end
            end
            let
                i = Int32(0)
                while i < intersectCount - Int32(1)
                try
                let
                    local j::Int32 = i + Int32(1)
                    while j < intersectCount
                    try
                    if scanlineX[i + 1] > scanlineX[j + 1]
                        local temp::Int32 = scanlineX[i + 1]
                        scanlineX[i + 1] = scanlineX[j + 1]
                        scanlineX[j + 1] = temp
                    end
                    finally
                        j += Int32(1)
                    end
                    end
                end
                finally
                    i += Int32(1)
                end
                end
            end
            let
                i = Int32(0)
                while i < intersectCount
                try
                if i + Int32(1) >= intersectCount
                    break
                end
                local startX::Int32 = scanlineX[i + 1]
                local endX::Int32 = scanlineX[i + Int32(1) + 1]
                if startX < Int32(0)
                    startX = Int32(0)
                end
                if endX >= width
                    endX = width - Int32(1)
                end
                local rowOffset::Int32 = scanY * width
                let
                    local pixelX::Int32 = startX
                    while pixelX <= endX
                    try
                    buffer[rowOffset + pixelX + 1] = colorRGB
                    finally
                        pixelX += Int32(1)
                    end
                    end
                end
                finally
                    i += Int32(2)
                end
                end
            end
            finally
                scanY += Int32(1)
            end
            end
        end
        nothing
end


function main(this::PolygonRasterizer, args)
        local width::Int32 = Int32(100)
        local height::Int32 = Int32(100)
        local pathX = jNewArray(Int32, Int32(200), Int32(0))
        local pathY = jNewArray(Int32, Int32(200), Int32(0))
        local pixelBuffer = jNewArray(Int32, width * height, Int32(0))
        local svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        AllBinary.getPixelBuffer(AllBinary.getInstance(PolygonRasterizer), svgPath, pathX, pathY, pixelBuffer, width, height)
        nothing
end

