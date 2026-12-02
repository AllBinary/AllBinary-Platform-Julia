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
# package org.allbinary.game.score
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.ColorChangeEvent
# java-import org.allbinary.graphics.color.ColorChangeListener
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.util.BasicArrayList
# java-interfaces HighScoresPaintable ColorChangeListener UpdateMyFontInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoresPaintable <: JObject
    displayInfoSingleton::Any
    myFontProcessor::Any
    basicColor::Any
    highScores::Any
    anchor::Int32
    charHeight::Int32
    HighScoresPaintable() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsHighScoresPaintable(this::HighScoresPaintable)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.basicColor = AllBinary.getInstance(BasicColorFactory).WHITE
    this.highScores = AllBinary.getInstance(NullHighScoresSingletonFactory)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    
    nothing
end


function initHighScoresPaintable(this::HighScoresPaintable)
        jInitBase(:Paintable, this)
        initFieldsHighScoresPaintable(this)
        nothing
        nothing
end

function newHighScoresPaintable()
    initializeJavaClass(HighScoresPaintable)
    this = HighScoresPaintable()
    initHighScoresPaintable(this)
    this
end


function updateMeasurement(this::HighScoresPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.charHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function onEvent(this::HighScoresPaintable, eventObject::jOverloadType(:AllBinaryEventObject))
        local colorChangeEvent = (eventObject)
        this.basicColor = AllBinary.getBasicColorP(colorChangeEvent)
        nothing
end


function paint(this::HighScoresPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local width::Int32 = AllBinary.getLastWidth(this.displayInfoSingleton)
        local height::Int32 = AllBinary.getLastHeight(this.displayInfoSingleton)
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getBasicColorP(this)))
        local heading = AllBinary.getHeading(this.highScores)
        local topScoresWidth::Int32 = (AllBinary.stringWidth(AllBinary.getFont(graphics), heading) >> (1 % Int32))
        local charHeight::Int32 = this.charHeight
        AllBinary.drawString(graphics, heading, (width >> (1 % Int32)) - topScoresWidth, charHeight, this.anchor)
        AllBinary.drawString(graphics, AllBinary.getColumnOneHeading(this.highScores), (10 % Int32), charHeight * (3 % Int32), this.anchor)
        local columnTwoHeading = AllBinary.getColumnTwoHeading(this.highScores)
        local columnTwoHeadingWidth::Int32 = AllBinary.stringWidth(AllBinary.getFont(graphics), columnTwoHeading)
        AllBinary.drawString(graphics, columnTwoHeading, width - (10 % Int32) - columnTwoHeadingWidth, charHeight * (3 % Int32), this.anchor)
        local index::Int32 = (4 % Int32)
        local largestSecondColumnWidth::Int32 = columnTwoHeadingWidth
        local list = AllBinary.getList(this.highScores)
        local size::Int32 = AllBinary.size(list)
        local vectorIndex::Int32 = (0 % Int32)
        local highScore = nothing
        while vectorIndex < size && charHeight * index < height - (charHeight * (2 % Int32))
            highScore = (list.objectArray[vectorIndex + 1])
            local nextScoreWidth::Int32 = AllBinary.stringWidth(AllBinary.getFont(graphics), AllBinary.getScoreString(highScore))
            if nextScoreWidth > largestSecondColumnWidth
                largestSecondColumnWidth = nextScoreWidth
            end
            vectorIndex += Int32(1)
        end
        vectorIndex = (0 % Int32)
        while vectorIndex < size && charHeight * index < height - (charHeight * (2 % Int32))
            highScore = (list.objectArray[vectorIndex + 1])
            AllBinary.drawString(graphics, AllBinary.getName(highScore), (10 % Int32), charHeight * index, this.anchor)
            AllBinary.drawString(graphics, AllBinary.getScoreString(highScore), width - (10 % Int32) - largestSecondColumnWidth, charHeight * index, this.anchor)
            index += Int32(1)
            vectorIndex += Int32(1)
        end
        nothing
end


function setBasicColorP(this::HighScoresPaintable, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        nothing
end


function getBasicColorP(this::HighScoresPaintable)
        return this.basicColor
end


function setHighScores(this::HighScoresPaintable, highScores::jOverloadType(:HighScores))
        this.highScores = highScores
        nothing
end

