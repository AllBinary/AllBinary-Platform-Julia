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
# package org.allbinary.animation

mutable struct SVGAsJSONSimpleLoader <: JObject
    graphicsStrings::Any
    shapeTypeFactory::Any
    KEY_SVG::Any
    KEY_X1::Any
    KEY_Y1::Any
    KEY_X2::Any
    KEY_Y2::Any
    KEY_CX::Any
    KEY_CY::Any
    KEY_R::Any
    KEY_X::Any
    KEY_Y::Any
    ERROR_PARSE_SVG_JSON::Any
    ERROR_MISSING_KEY_PREFIX::Any
    ERROR_INVALID_NUMBER_PREFIX::Any
    ERROR_EXPECTED_OBJECT_PREFIX::Any
    EMPTY_POINTS::Any
    SHAPE_SEPARATOR::Any
    CIRCLE_SEGMENTS::Int32
    SVGAsJSONSimpleLoader() = new()
end

const SVGAsJSONSimpleLoader_instanceValue = Ref{Any}(nothing)
const SVGAsJSONSimpleLoader_instanceSet = Ref(false)
function staticGet_instance(::Type{SVGAsJSONSimpleLoader})
    if !SVGAsJSONSimpleLoader_instanceSet[]
        SVGAsJSONSimpleLoader_instanceSet[] = true
        SVGAsJSONSimpleLoader_instanceValue[] = newSVGAsJSONSimpleLoader()
    end
    SVGAsJSONSimpleLoader_instanceValue[]
end
function staticSet_instance(::Type{SVGAsJSONSimpleLoader}, value)
    SVGAsJSONSimpleLoader_instanceSet[] = true
    SVGAsJSONSimpleLoader_instanceValue[] = value
end

function initFieldsSVGAsJSONSimpleLoader(this::SVGAsJSONSimpleLoader)
    this.graphicsStrings = nothing
    this.shapeTypeFactory = nothing
    this.KEY_SVG = nothing
    this.KEY_X1 = nothing
    this.KEY_Y1 = nothing
    this.KEY_X2 = nothing
    this.KEY_Y2 = nothing
    this.KEY_CX = nothing
    this.KEY_CY = nothing
    this.KEY_R = nothing
    this.KEY_X = nothing
    this.KEY_Y = nothing
    this.ERROR_PARSE_SVG_JSON = nothing
    this.ERROR_MISSING_KEY_PREFIX = nothing
    this.ERROR_INVALID_NUMBER_PREFIX = nothing
    this.ERROR_EXPECTED_OBJECT_PREFIX = nothing
    this.EMPTY_POINTS = nothing
    this.SHAPE_SEPARATOR = nothing
    this.CIRCLE_SEGMENTS = Int32(0)
    this.graphicsStrings = AllBinary.getInstance(GraphicsStrings)
    this.shapeTypeFactory = AllBinary.getInstance(ShapeTypeFactory)
    this.KEY_SVG = "svg"
    this.KEY_X1 = "x1"
    this.KEY_Y1 = "y1"
    this.KEY_X2 = "x2"
    this.KEY_Y2 = "y2"
    this.KEY_CX = "cx"
    this.KEY_CY = "cy"
    this.KEY_R = "r"
    this.KEY_X = AllBinary.getInstance(PositionStrings).X
    this.KEY_Y = AllBinary.getInstance(PositionStrings).Y
    this.ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON"
    this.ERROR_MISSING_KEY_PREFIX = "Missing key: "
    this.ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: "
    this.ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: "
    this.EMPTY_POINTS = AllBinary.getTwoDimensionalArrayInstance(PrimitiveIntUtil)
    this.SHAPE_SEPARATOR = Int32[Int32(1000), Int32(1000)]
    this.CIRCLE_SEGMENTS = Int32(16)
    nothing
end

function initSVGAsJSONSimpleLoader(this::SVGAsJSONSimpleLoader)
    initFieldsSVGAsJSONSimpleLoader(this)
end

function newSVGAsJSONSimpleLoader()
    this = SVGAsJSONSimpleLoader()
    initSVGAsJSONSimpleLoader(this)
    this
end


function getInstance(::Type{SVGAsJSONSimpleLoader})
        return staticGet_instance(SVGAsJSONSimpleLoader)
end


function load(this::SVGAsJSONSimpleLoader, svgAsJson)
        if svgAsJson == nothing
            return this.EMPTY_POINTS
        end
        try
            local root = newJSONObject(svgAsJson)
            local svgValue = AllBinary.opt(root, this.KEY_SVG)
            local svg = (svgValue === nothing ? root : AllBinary.asObject(this, svgValue, this.KEY_SVG))
            local pointVector = newBasicArrayListD()
            local objectArray = AllBinary.keysAsArray(svg)
            local size::Int32 = jArrayLength(objectArray)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                local key = (objectArray[index + 1])
                local value = AllBinary.opt(svg, key)
                if AllBinary.equals(this.shapeTypeFactory.KEY_LINE, key)
                    AllBinary.addShapes(this, pointVector, value, this.shapeTypeFactory.LINE)
                elseif AllBinary.equals(this.shapeTypeFactory, key)
                    AllBinary.addShapes(this, pointVector, value, this.shapeTypeFactory.CIRCLE)
                elseif AllBinary.equals(this.shapeTypeFactory.KEY_RECT, key) || AllBinary.equals(this.shapeTypeFactory.KEY_RECTANGLE, key)
                    AllBinary.addShapes(this, pointVector, value, this.shapeTypeFactory.RECTANGLE)
                end
                finally
                    index += Int32(1)
                end
                end
            end
            return AllBinary.toPoints(this, pointVector)
        catch e
            throw(jNewException("IllegalArgumentException", this.ERROR_PARSE_SVG_JSON, e))
        end
end


function addShapes(this::SVGAsJSONSimpleLoader, pointVector, value, shapeType)
        if Base.isa(value, JSONArray)
            local array = (value)
            local size::Int32 = AllBinary.length(array)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                AllBinary.addShape(this, pointVector, AllBinary.opt(array, index), shapeType)
                finally
                    index += Int32(1)
                end
                end
            end
        else
            AllBinary.addShape(this, pointVector, value, shapeType)
        end
        nothing
end


function addShape(this::SVGAsJSONSimpleLoader, pointVector, value, shapeType)
        local shape = AllBinary.asObject(this, value, AllBinary.getName(shapeType))
        if shapeType === this.shapeTypeFactory.LINE
            AllBinary.addLine(this, pointVector, shape)
        elseif shapeType === this.shapeTypeFactory.CIRCLE
            AllBinary.addCircle(this, pointVector, shape)
        else
            AllBinary.addRectangle(this, pointVector, shape)
        end
        nothing
end


function addLine(this::SVGAsJSONSimpleLoader, pointVector, line)
        AllBinary.addPoint(this, pointVector, AllBinary.readInt(this, line, this.KEY_X1), AllBinary.readInt(this, line, this.KEY_Y1))
        AllBinary.addPoint(this, pointVector, AllBinary.readInt(this, line, this.KEY_X2), AllBinary.readInt(this, line, this.KEY_Y2))
        AllBinary.addSeparator(this, pointVector)
        nothing
end


function addCircle(this::SVGAsJSONSimpleLoader, pointVector, circle)
        local cx::Int32 = AllBinary.readInt(this, circle, this.KEY_CX)
        local cy::Int32 = AllBinary.readInt(this, circle, this.KEY_CY)
        local radius::Int32 = AllBinary.readInt(this, circle, this.KEY_R)
        let
            local index::Int32 = Int32(0)
            while index <= this.CIRCLE_SEGMENTS
            try
            local angle::Float64 = (staticGet_PI(Math) * 2.0 * index) ÷ this.CIRCLE_SEGMENTS
            local x::Int32 = ((Base.round(Float64(cx) + (Base.cos(angle) * Float64(radius)))) % Int32)
            local y::Int32 = ((Base.round(Float64(cy) + (Base.sin(angle) * Float64(radius)))) % Int32)
            AllBinary.addPoint(this, pointVector, x, y)
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.addSeparator(this, pointVector)
        nothing
end


function addRectangle(this::SVGAsJSONSimpleLoader, pointVector, rectangle)
        local x::Int32 = AllBinary.readInt(this, rectangle, this.KEY_X, Int32(0))
        local y::Int32 = AllBinary.readInt(this, rectangle, this.KEY_Y, Int32(0))
        local width::Int32 = AllBinary.readInt(this, rectangle, this.graphicsStrings.WIDTH)
        local height::Int32 = AllBinary.readInt(this, rectangle, this.graphicsStrings.HEIGHT)
        AllBinary.addPoint(this, pointVector, x, y)
        AllBinary.addPoint(this, pointVector, x + width, y)
        AllBinary.addPoint(this, pointVector, x + width, y + height)
        AllBinary.addPoint(this, pointVector, x, y + height)
        AllBinary.addPoint(this, pointVector, x, y)
        AllBinary.addSeparator(this, pointVector)
        nothing
end


function addPoint(this::SVGAsJSONSimpleLoader, pointVector, x, y)
        AllBinary.add(pointVector, Int32[x, y])
        nothing
end


function addSeparator(this::SVGAsJSONSimpleLoader, pointVector)
        AllBinary.add(pointVector, Int32[this.SHAPE_SEPARATOR[Int32(0) + 1], this.SHAPE_SEPARATOR[Int32(1) + 1]])
        nothing
end


function readInt(this::SVGAsJSONSimpleLoader, anyType, key)
        local value = AllBinary.get(anyType, key)
        if value === nothing
            throw(jNewException("IllegalArgumentException", jstr(this.ERROR_MISSING_KEY_PREFIX) * jstr(key)))
        end
        return AllBinary.toInt(this, value, key)
end


function readInt(this::SVGAsJSONSimpleLoader, anyType, key, defaultValue)
        try
            if AllBinary.has(anyType, key)
                local value = AllBinary.get(anyType, key)
                return AllBinary.toInt(this, value, key)
            end
        catch e
            AllBinary.printStackTrace(e)
        end
        return defaultValue
end


function toInt(this::SVGAsJSONSimpleLoader, value, key)
        if Base.isa(value, Number)
            return ((Base.round(AllBinary.doubleValue(((value))))) % Int32)
        end
        if Base.isa(value, String)
            return ((Base.round(Base.parse(Float64, (value)))) % Int32)
        end
        throw(jNewException("IllegalArgumentException", jstr(this.ERROR_INVALID_NUMBER_PREFIX) * jstr(key)))
end


function asObject(this::SVGAsJSONSimpleLoader, value, name)
        if Base.isa(value, JSONObject)
            return (value)
        end
        throw(jNewException("IllegalArgumentException", jstr(this.ERROR_EXPECTED_OBJECT_PREFIX) * jstr(name)))
end


function toPoints(this::SVGAsJSONSimpleLoader, pointVector)
        if AllBinary.size(pointVector) == Int32(0)
            return this.EMPTY_POINTS
        end
        local points = jNewArrayOf(Vector{Int32}, AllBinary.size(pointVector), () -> jNewArray(Int32, Int32(2), Int32(0)))
        let
            local index::Int32 = Int32(0)
            while index < AllBinary.size(pointVector)
            try
            local point = (AllBinary.get(pointVector, index))
            points[index + 1] = point
            finally
                index += Int32(1)
            end
            end
        end
        return points
end


function main(::Type{SVGAsJSONSimpleLoader}, args)
        local svgAsJson = jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr("{\"svg\": {\n") * jstr("    \"rect\": {\n")) * jstr("        \"width\": 20,\n")) * jstr("        \"fill\": \"#008c00\",\n")) * jstr("        \"height\": 20\n")) * jstr("    },\n")) * jstr("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")) * jstr("    \"width\": 20,\n")) * jstr("    \"height\": 20\n")) * jstr("}}\n")
        local points = AllBinary.load(AllBinary.getInstance(SVGAsJSONSimpleLoader), svgAsJson)
        local stringBuilder = newStringMaker()
        local size::Int32 = jArrayLength(points)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            local size2::Int32 = jArrayLength(points[index + 1])
            let
                local index2::Int32 = Int32(0)
                while index2 < size2
                try
                AllBinary.appendint(stringBuilder, ((points[index + 1][index2 + 1]) % Int32))
                AllBinary.append(stringBuilder, AllBinary.getInstance(CommonSeps).COMMA)
                finally
                    index2 += Int32(1)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        Base.println(jstr(AllBinary.toString(stringBuilder)))
        nothing
end

