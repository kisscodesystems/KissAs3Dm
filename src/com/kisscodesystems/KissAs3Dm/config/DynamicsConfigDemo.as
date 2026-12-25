/**
 * This class is a part of the KissAs3Dm application.
 * See the header comment lines of the
 * com.kisscodesystems.KissAs3Fw.Application
 * The whole framework is available at:
 * https://github.com/kisscodesystems/KissAs3Fw
 * Demo applications:
 * https://github.com/kisscodesystems/KissAs3Dm
 *
 * DESCRIPTION:
 * DynamicsConfigDemo.
 * The dynamics config of the KissAs3Dm application.
 *
 * MAIN FEATURES:
 * - it binds the configuration xml of this application to the framework config
 * - the values themselves are in resource/config/KissAs3DmDynamicsConfig.xml
 * - those values are applied on top of the framework ones, so every key that is
 *   missing from that xml keeps the value the framework gives it
 * - it describes every displaying style of this application as well: the framework
 *   brings the default one alone, and iniDisplayingStyles builds the styles of this
 *   application on top of it, every one of them with its own background image
 */
package com.kisscodesystems.KissAs3Dm.config
{
  import com.kisscodesystems.KissAs3Dm.enum.EnumDisplayingStylesDemo;
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.config.DynamicsConfig;
  import com.kisscodesystems.KissAs3Fw.enum.EnumBackgroundAligns;
  import com.kisscodesystems.KissAs3Fw.enum.EnumBoxFrames;
  import flash.utils.ByteArray;
  public class DynamicsConfigDemo extends DynamicsConfig
  {
    [Embed(source = "../resource/config/KissAs3DmDynamicsConfig.xml", mimeType = "application/octet-stream")]
    private var EmbeddedDemoConfig:Class;
    private var embeddedDemoConfigByteArray:ByteArray = new EmbeddedDemoConfig() as ByteArray;
    /**
     * Constructs the dynamics config of the KissAs3Dm application.
     * @param applicationRef the main application reference
     */
    public function DynamicsConfigDemo(applicationRef:Application):void
    {
      super(applicationRef);
      application.trace("<" + this + " DynamicsConfigDemo> called.", 4);
      application.trace("<" + this + " DynamicsConfigDemo> applicationRef: " + applicationRef, 3);
      application.trace("<" + this + " DynamicsConfigDemo> constructed.", 4);
    }
    /**
     * Applies the configuration xml of this application on top of the framework one.
     */
    override protected function readValuesFromConfigXml():void
    {
      application.trace("<" + this + " DynamicsConfigDemo readValuesFromConfigXml> called.", 4);
      super.readValuesFromConfigXml();
      applyConfigXml(embeddedDemoConfigByteArray.toString());
      embeddedDemoConfigByteArray.clear();
      embeddedDemoConfigByteArray = null;
    }
    /**
     * Builds every displaying style of this application besides the default one of the
     * framework. A style is a copy of that default one, so only the properties differing
     * from it are described here: the colors, the shaping and the background image. Every
     * color of a style is taken from the background image of it, so the whole application
     * wears the tint of the picture it stands on. Every picture of them is scaled to
     * cover the whole stage: the mosaic tile the default style of the framework repeats
     * over that stage is the one picture no style of this application brings.
     */
    override protected function iniDisplayingStyles():void
    {
      application.trace("<" + this + " DynamicsConfigDemo iniDisplayingStyles> called.", 4);
      super.iniDisplayingStyles();
      // the textures: the whole image is one flat surface, so the boxes of the application
      // can wear a frame on it and the picture itself needs no blurring at all
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_DARK(), "wood-grain-dark-brown.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_DARK(), "DCD3C6", "4B2A27", "9A5C52", "FEFEFE", "FBF6EC", "5A3330");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_DARK(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_FULL(), 1, 6, 9);
      // this is the style this application is started in, and the planks of it run
      // across the stage, so its boxes wear the horizontal lines of the frame only
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_LIGHT(), "wood-planks-light-brown.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_LIGHT(), "D9BA9E", "4A382E", "6E5649", "E3D8BD", "E8C3AD", "41474B");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WOOD_LIGHT(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 6, 9);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_PAPER(), "vintage-grunge-paper.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_PAPER(), "E2B46A", "2C2C3A", "4A4A60", "E2DFD2", "8292D4", "6E3A4C");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_PAPER(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_FULL(), 1, 6, 9);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LEATHER(), "cream-leather-texture.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LEATHER(), "C6C9BA", "2E2B29", "8E5F65", "FEFEFE", "F4F7F8", "4F3D34");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LEATHER(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_FULL(), 1, 6, 9);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_METAL(), "brushed-metal-texture.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_METAL(), "DEDBD9", "2E2A1C", "7A6A30", "CABCB8", "AFA199", "3E3925");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_METAL(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_FULL(), 1, 6, 9);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SLATE(), "dark-slate-stone-texture.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SLATE(), "D7D6CF", "2C2A38", "62655A", "C2D6D8", "C9C5E2", "9F98BE");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SLATE(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_FULL(), 1, 6, 9);
      // the photos: they are busy pictures, so they get a blur that keeps the texts of the
      // application readable over them, and softer boxes standing on a lining frame
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_AUTUMN(), "autumn-park-woman-reading.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_AUTUMN(), "B5676D", "3A2226", "4A6274", "CBCAB2", "CAC3CB", "3F3335");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_AUTUMN(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SUNSET(), "sunset-clouds-over-sea.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SUNSET(), "FD9456", "3A1A1E", "35456A", "DCD2BD", "D8BBA4", "3F2224");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SUNSET(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LAKE(), "lake-balaton-shore.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LAKE(), "E4ECE9", "22322D", "52776B", "FBF2F5", "D2DBCC", "3F2A3E");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_LAKE(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GRASS(), "green-grass-fallen-leaves.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GRASS(), "CAD5B9", "282E20", "A72C50", "D9CDE3", "B3AC8B", "AA94AB");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GRASS(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GARDEN(), "ornamental-grass-garden.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GARDEN(), "C8CAB8", "44463D", "735537", "CCC8C2", "E3A496", "6B4C55");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_GARDEN(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_FLOWERS(), "orange-flowers-dry-grass.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_FLOWERS(), "CF76A2", "3E1F30", "635B22", "B7C4C9", "BCBE69", "5E9FC7");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_FLOWERS(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 4, EnumBoxFrames.BOX_FRAME_HORIZONTAL(), 1, 10, 13);
      // the technical ones: hard edges, a thicker lining and no rounding, to follow the
      // straight lines of the pictures themselves
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHBLUE(), "blue-tech-abstract.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHBLUE(), "A0BAD5", "1A2238", "7F5F5C", "F2D8B8", "936E62", "1E263F");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHBLUE(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_VERTICAL(), 2, 3, 5);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHPANEL(), "sci-fi-metal-tech-panel.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHPANEL(), "DEDFE2", "1E2830", "8C7530", "F7F7F5", "C3DEEC", "56748C");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_TECHPANEL(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_VERTICAL(), 2, 3, 5);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SMOKE(), "red-smoke-abstract.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SMOKE(), "8F4E62", "3A1A24", "443B37", "D8D0C2", "DCAD97", "A0A189");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_SMOKE(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 0, EnumBoxFrames.BOX_FRAME_VERTICAL(), 2, 3, 5);
      // the soft ones: pale pictures with no edges in them, so the boxes lose their frames
      // and get the largest rounding of all the styles
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_CLOUDS(), "clouds-from-above-blue-sky.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_CLOUDS(), "BBC9D3", "062235", "010609", "FEFEFE", "D1DDE7", "133E5B");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_CLOUDS(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 2, EnumBoxFrames.BOX_FRAME_NONE(), 1, 12, 16);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_POND(), "pond-water-lily-pads.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_POND(), "C2CACC", "424751", "030607", "FEFEFE", "DDE2E7", "274146");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_POND(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 2, EnumBoxFrames.BOX_FRAME_NONE(), 1, 12, 16);
      addDisplayingStyle(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WAVES(), "pink-white-abstract-waves.jpg");
      setDisplayingStyleColors(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WAVES(), "E8CDCD", "3A262B", "9E4852", "CFC4D6", "CCC5BA", "8A5E68");
      setDisplayingStyleShaping(EnumDisplayingStylesDemo.DISPLAYING_STYLE_WAVES(), EnumBackgroundAligns.BACKGROUND_ALIGN_CENTER2(), 2, EnumBoxFrames.BOX_FRAME_NONE(), 1, 12, 16);
    }
    /**
     * Destroys this object: it drops the configuration xml embedded into this application
     * and lets the framework free up the values of its own.
     */
    override public function destroy():void
    {
      application.trace("<" + this + " DynamicsConfigDemo destroy> called.", 4);
      if (embeddedDemoConfigByteArray != null)
      {
        embeddedDemoConfigByteArray.clear();
      }
      super.destroy();
      embeddedDemoConfigByteArray = null;
      EmbeddedDemoConfig = null;
    }
  }
}
