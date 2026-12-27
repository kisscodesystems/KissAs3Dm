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
 * QuickUIDemoUnitTest
 * Checks the QuickUIDemo itself: the screen this application builds of the components.
 *
 * MAIN FEATURES:
 * - this application builds one of every component of the ui package and it calls every
 *   publicly reachable method of every one of them, all of that inside its constructor:
 *   so the components standing on the screen when this suite runs are the proof that
 *   every one of those calls has gone through
 * - every component of that package has to stand there, and no more of any of them than
 *   this application builds: a component that is built twice or not at all is a mistake
 *   of the very example this application is
 * - the toast message greeting the one opening this application is the one component that
 *   does not stand on the application: it stands on the layer of the toasts, the topmost
 *   child of the stage (see getToastLayer of the Application), so it is counted there
 * - every one of them has to be visible, to have a size and to stand inside the stage:
 *   the positions themselves are not checked, those are the composition of the screen and
 *   they are moved around whenever a component is added to it
 * - the components themselves are checked by the suites of the framework, see
 *   com.kisscodesystems.KissAs3Fw.ApplicationUnitTest: this run checks the screen this
 *   application makes of them
 */
package com.kisscodesystems.KissAs3Dm.suite
{
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.base.BaseSprite;
  import com.kisscodesystems.KissAs3Fw.ui.Board;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonBar;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonFile;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonLink;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonText;
  import com.kisscodesystems.KissAs3Fw.ui.Camera;
  import com.kisscodesystems.KissAs3Fw.ui.ColorPanel;
  import com.kisscodesystems.KissAs3Fw.ui.ColorPicker;
  import com.kisscodesystems.KissAs3Fw.ui.ContentMultiple;
  import com.kisscodesystems.KissAs3Fw.ui.ContentSingle;
  import com.kisscodesystems.KissAs3Fw.ui.Country;
  import com.kisscodesystems.KissAs3Fw.ui.DatePanel;
  import com.kisscodesystems.KissAs3Fw.ui.DatePicker;
  import com.kisscodesystems.KissAs3Fw.ui.Icon;
  import com.kisscodesystems.KissAs3Fw.ui.Image;
  import com.kisscodesystems.KissAs3Fw.ui.ListPanel;
  import com.kisscodesystems.KissAs3Fw.ui.ListPicker;
  import com.kisscodesystems.KissAs3Fw.ui.More;
  import com.kisscodesystems.KissAs3Fw.ui.Potmeter;
  import com.kisscodesystems.KissAs3Fw.ui.Rater;
  import com.kisscodesystems.KissAs3Fw.ui.SoundPlayer;
  import com.kisscodesystems.KissAs3Fw.ui.Switcher;
  import com.kisscodesystems.KissAs3Fw.ui.TextArea;
  import com.kisscodesystems.KissAs3Fw.ui.TextBox;
  import com.kisscodesystems.KissAs3Fw.ui.TextInput;
  import com.kisscodesystems.KissAs3Fw.ui.TextLabel;
  import com.kisscodesystems.KissAs3Fw.ui.Toast;
  import com.kisscodesystems.KissAs3Fw.ui.VideoPlayer;
  import com.kisscodesystems.KissAs3Fw.ui.Watch;
  import com.kisscodesystems.KissAs3Fw.ui.Widget;
  import com.kisscodesystems.KissAs3Fw.ui.XmlLister;
  import com.kisscodesystems.KissAs3Ut.BaseUnitTest;
  import com.kisscodesystems.KissAs3Ut.UnitTestReport;
  import flash.display.DisplayObject;
  import flash.display.DisplayObjectContainer;
  import flash.geom.Point;
  import flash.utils.getQualifiedClassName;
  public class QuickUIDemoUnitTest extends BaseUnitTest
  {
    // the number of the components this application builds: every one of them stands
    // right on the application, so this is the number of the objects of the framework
    // standing there. The tracer of the framework is not one of them: that one is built
    // of flash primitives, so it is no object of this kind at all. Neither is the toast
    // message: it stands on the layer of the toasts on the stage, see runComponentTests.
    private static const NUM_OF_COMPONENTS:int = 31;
    // the drawable area of the board: the application gives it 360 x 160 pixels, then it
    // makes the whole board 30 pixels wider, and the drawable area takes that width along
    // with it. Neither depends on the font or on the padding, unlike the board around it.
    private static const CANVAS_DW:int = 360 + 30;
    private static const CANVAS_DH:int = 160;
    // the font size this application is displayed with, the very value the
    // initializeDynamicsConfig of it gives its config. It is not the zero of the
    // KissAs3DmDynamicsConfig.xml: the components of this screen stand on hand written
    // coordinates, so the texts in them keep one single size.
    private static const APP_FONT_SIZE:int = 16;
    /**
     * Constructs the suite.
     * @param applicationRef the main application reference
     * @param reportRef the report every assertion result goes into
     */
    public function QuickUIDemoUnitTest(applicationRef:Application, reportRef:UnitTestReport):void
    {
      super(applicationRef, reportRef);
    }
    /**
     * Returns the name of this suite.
     */
    override public function getName():String
    {
      return "QuickUIDemo";
    }
    /**
     * Runs the assertions of this suite.
     */
    override public function run():void
    {
      runSizeTests();
      runFontSizeTests();
      runComponentTests();
      runPlacementTests();
      runButtonFileAndToastTests();
      runVideoPlayerTests();
      runColorPickerTests();
      runCountryTests();
    }
    /**
     * This application wears the size of the stage and none of its own setters can change
     * that: every one of those does nothing on purpose.
     */
    private function runSizeTests():void
    {
      assertNotNull("the stage of this application", application.stage);
      assertEquals("the width of this application is the one of the stage"
        , int(Math.max(application.getComponentsConfig().getAppSizeMinWidth()
          , application.stage.stageWidth)), application.getDw());
      assertEquals("the height of this application is the one of the stage"
        , int(Math.max(application.getComponentsConfig().getAppSizeMinHeight()
          , application.stage.stageHeight)), application.getDh());
      const dw:int = application.getDw();
      const dh:int = application.getDh();
      application.setDw(dw + 100);
      assertEquals("the width of this application can not be set", dw, application.getDw());
      application.setDh(dh + 100);
      assertEquals("the height of this application can not be set", dh, application.getDh());
      application.setDwh(dw + 100, dh + 100);
      assertEquals("the width of this application can not be set with the pair of them"
        , dw, application.getDw());
      assertEquals("the height of this application can not be set with the pair of them"
        , dh, application.getDh());
    }
    /**
     * The font size of this application is a fixed one: it is the size its own
     * initializeDynamicsConfig asks for, every text of it really stands on that very
     * size, and the size of the stage does not move it at all.
     */
    private function runFontSizeTests():void
    {
      assertEquals("the font size this application is configured with", APP_FONT_SIZE
        , application.getDynamicsConfig().getAppFontSize());
      assertEquals("the size every text of this application is displayed with"
        , APP_FONT_SIZE, application.getFontSizeInUse());
      // a fixed size is not calculated of the dimensions of the stage: the application
      // built of the very same components - the ApplicationDemo - is the one following
      // those dimensions, with the zero of the configuration xml of this project
      application.setFontSizeFromStage();
      assertEquals("that size is not taken from the dimensions of the stage"
        , APP_FONT_SIZE, application.getFontSizeInUse());
    }
    /**
     * One of every component of the ui package stands on this application, and no more of
     * any of them than this application builds.
     */
    private function runComponentTests():void
    {
      // the class of every component and the number of the objects of it standing on this
      // application: a component extending another one is one of that other one as well,
      // so the switcher counts as a button link, the text area counts as a text box and the
      // button of the files counts as a button of a text, the country picker as a list
      // picker. The toast message is no component built here: the manager of the toasts
      // puts it onto the layer of the toasts, checked below
      const components:Array = [[Icon, 1], [TextLabel, 2], [ButtonText, 2], [ButtonLink, 2]
        , [Switcher, 1], [TextInput, 1], [SoundPlayer, 1], [Image, 1], [VideoPlayer, 1]
        , [Camera, 1], [TextBox, 2], [TextArea, 1], [ButtonBar, 1], [ContentSingle, 1]
        , [ContentMultiple, 1], [Widget, 1], [ListPanel, 1], [ListPicker, 2], [Country, 1], [ColorPanel, 1]
        , [ColorPicker, 1], [Watch, 1], [More, 1], [Rater, 1], [Potmeter, 1], [DatePicker, 1]
        , [XmlLister, 1], [DatePanel, 1], [Board, 1], [ButtonFile, 1], [Toast, 0]];
      for (var i:int = 0; i < components.length; i++)
      {
        const componentClass:Class = components[i][0] as Class;
        assertEquals("the number of the " + nameOfTheClass(componentClass)
          + " objects standing on this application", int(components[i][1])
          , numOfChildrenOf(componentClass));
      }
      assertEquals("the number of the components standing on this application"
        , NUM_OF_COMPONENTS, numOfChildrenOf(BaseSprite));
      components.splice(0);
      // the toast message stands on the layer of the toasts, over everything of the stage
      const toastLayer:DisplayObjectContainer = application.getToastLayer();
      assertEquals("the layer of the toasts stands on the stage", application.stage, toastLayer.parent);
      assertEquals("the layer of the toasts is the topmost child of the stage"
        , application.stage.numChildren - 1, application.stage.getChildIndex(toastLayer));
      var numOfToasts:int = 0;
      for (var j:int = 0; j < toastLayer.numChildren; j++)
      {
        if (toastLayer.getChildAt(j) is Toast)
        {
          numOfToasts++;
        }
      }
      assertEquals("the number of the Toast objects standing on the layer of the toasts", 1, numOfToasts);
    }
    /**
     * Every component standing on this application is visible, it has a size of its own
     * and it stands inside the stage.
     */
    private function runPlacementTests():void
    {
      for (var i:int = 0; i < application.numChildren; i++)
      {
        const child:DisplayObject = application.getChildAt(i);
        if (!(child is BaseSprite))
        {
          continue;
        }
        const component:BaseSprite = BaseSprite(child);
        const name:String = nameOfTheClass(component);
        assertTrue("the " + name + " of this application is visible", component.visible);
        assertTrue("the " + name + " of this application has a width", component.getDw() > 0);
        assertTrue("the " + name + " of this application has a height", component.getDh() > 0);
        assertTrue("the " + name + " of this application stands inside the stage"
          , component.getCx() >= 0 && component.getCy() >= 0
          && component.getCx() < application.stage.stageWidth
          && component.getCy() < application.stage.stageHeight);
      }
    }
    /**
     * Checks the given board of this application by its rules, see runButtonFileAndToastTests.
     * The toolbar is the container of its color pickers: every element of it is measured
     * in the coordinates of the board.
     * @param board the board of this application
     */
    private function runBoardTests(board:Board):void
    {
      const padding:int = application.getDynamicsConfig().getAppPadding();
      assertEquals("the width of the drawable area of the board", CANVAS_DW, board.getCanvasWidth());
      assertEquals("the height of the drawable area of the board", CANVAS_DH, board.getCanvasHeight());
      assertEquals("the board is its drawable area with the padding on both sides"
        , expectedDw(board.getCanvasWidth() + 2 * padding), board.getDw());
      const colorPicker:ColorPicker = findElementOfClass(board, ColorPicker) as ColorPicker;
      assertNotNull("the toolbar of the board", colorPicker);
      if (colorPicker == null)
      {
        return;
      }
      const toolbar:DisplayObjectContainer = colorPicker.parent;
      var right:int = 0;
      var bottom:int = 0;
      var tools:int = 0;
      for (var i:int = 0; i < toolbar.numChildren; i++)
      {
        const tool:BaseSprite = toolbar.getChildAt(i) as BaseSprite;
        if (tool == null || !tool.visible)
        {
          continue;
        }
        tools++;
        const corner:Point = board.globalToLocal(tool.localToGlobal(new Point(tool.getDw(), tool.getDh())));
        right = Math.max(right, Math.round(corner.x));
        bottom = Math.max(bottom, Math.round(corner.y));
      }
      assertEquals("every tool of the toolbar is displayed", 7, tools);
      assertTrue("the toolbar fits inside the board: " + right + " + " + padding + " <= " + board.getDw()
        , right + padding <= board.getDw());
      assertEquals("the drawable area stands under the toolbar, with the padding below both"
        , expectedDh(bottom + padding + board.getCanvasHeight() + padding), board.getDh());
    }
    /**
     * The board is checked by its rules, not by pixels: its drawable area is the one the
     * application has asked for (see CANVAS_DW and CANVAS_DH), the board is that area with
     * the padding of the application around it, the area stands under the toolbar, and the
     * toolbar fits inside the board. The button of the files stands next to the board, at
     * the very same height, and the toast message greeting the one opening this application
     * is a closable one, standing in the right bottom corner of it.
     */
    private function runButtonFileAndToastTests():void
    {
      const board:Board = findElementOfClass(application, Board) as Board;
      const buttonFile:ButtonFile = findElementOfClass(application, ButtonFile) as ButtonFile;
      if (board != null && buttonFile != null)
      {
        runBoardTests(board);
        assertEquals("the button of the files stands at the height of the board", board.getCy(), buttonFile.getCy());
        assertEquals("the button of the files stands next to the board", board.getCx(true, true), buttonFile.getCx());
        assertFalse("the button of the files is left without a file", buttonFile.isFileSelected());
        assertFalse("the list of the button of the files is closed", buttonFile.isBrowsing());
      }
      const toast:Toast = findElementOfClass(application.getToastLayer(), Toast) as Toast;
      assertNotNull("a toast message is displayed", toast);
      if (toast != null)
      {
        assertTrue("the toast message is a closable one", toast.hasCloseButton());
        assertEquals("the toast message stays until it is closed", 0, toast.getCloseTimeout());
        assertTrue("the toast message stands inside the right edge of the stage"
          , toast.getCx(true) <= application.stage.stageWidth);
        assertTrue("the toast message stands inside the bottom of the stage"
          , toast.getCy(true) <= application.stage.stageHeight);
      }
    }
    /**
     * The video player stands between the color panel on its left and the widget on its
     * right, overlapping neither of them.
     */
    private function runVideoPlayerTests():void
    {
      const videoPlayer:VideoPlayer = findElementOfClass(application, VideoPlayer) as VideoPlayer;
      const colorPanel:ColorPanel = findElementOfClass(application, ColorPanel) as ColorPanel;
      const widget:Widget = findElementOfClass(application, Widget) as Widget;
      if (videoPlayer != null && colorPanel != null && widget != null)
      {
        assertTrue("the video player stands right of the color panel", colorPanel.getCx(true) < videoPlayer.getCx());
        assertTrue("the video player ends before the widget", videoPlayer.getCx(true) < widget.getCx());
      }
    }
    /**
     * The panel of the color picker opens onto the label with the reactions and onto the
     * video player, so both of them step out of its way while it is open and both of them
     * come back as soon as it is closed.
     */
    private function runColorPickerTests():void
    {
      const colorPicker:ColorPicker = findElementOfClass(application, ColorPicker) as ColorPicker;
      const videoPlayer:VideoPlayer = findElementOfClass(application, VideoPlayer) as VideoPlayer;
      var textLabelWithReact:TextLabel = null;
      for (var i:int = 0; i < application.numChildren; i++)
      {
        if (application.getChildAt(i) is TextLabel && TextLabel(application.getChildAt(i)).getReactEnabled())
        {
          textLabelWithReact = TextLabel(application.getChildAt(i));
        }
      }
      assertNotNull("the label with the reactions stands on this application", textLabelWithReact);
      if (colorPicker == null || videoPlayer == null || textLabelWithReact == null)
      {
        return;
      }
      colorPicker.open();
      assertFalse("the label with the reactions is hidden while the color picker is open", textLabelWithReact.visible);
      assertFalse("the video player is hidden while the color picker is open", videoPlayer.visible);
      colorPicker.close();
      assertTrue("the label with the reactions is displayed again when the color picker closes", textLabelWithReact.visible);
      assertTrue("the video player is displayed again when the color picker closes", videoPlayer.visible);
    }
    /**
     * The country picker stands under the date picker, one margin away from it, as wide as
     * that date picker, so it stays left of the lister of the xml, and on its empty item. The panel of the date picker opens onto it, so
     * it steps out of the way while that panel is open and comes back when it is closed.
     */
    private function runCountryTests():void
    {
      const country:Country = findElementOfClass(application, Country) as Country;
      const datePicker:DatePicker = findElementOfClass(application, DatePicker) as DatePicker;
      const xmlLister:XmlLister = findElementOfClass(application, XmlLister) as XmlLister;
      assertNotNull("the country picker stands on this application", country);
      if (country == null || datePicker == null || xmlLister == null)
      {
        return;
      }
      assertEquals("the country picker stands where the date picker stands", datePicker.getCx(), country.getCx());
      assertEquals("the country picker stands under the date picker, one margin away"
        , datePicker.getCy(true, true), country.getCy());
      assertEquals("the country picker is as wide as the date picker", datePicker.getDw(), country.getDw());
      assertTrue("the country picker ends before the lister of the xml", country.getCx(true) < xmlLister.getCx());
      assertEquals("the country picker stands on its empty item", 0, country.getSelectedIndex());
      assertFalse("the list of the country picker is closed", country.isOpened());
      assertTrue("the country picker is displayed", country.visible);
      datePicker.open();
      assertFalse("the country picker is hidden while the date picker is open", country.visible);
      datePicker.close();
      assertTrue("the country picker is displayed again when the date picker closes", country.visible);
    }
    /**
     * Returns the number of the children of this application that are objects of the
     * given class.
     * @param componentClass the class the children are counted by
     */
    private function numOfChildrenOf(componentClass:Class):int
    {
      var numOfThem:int = 0;
      for (var i:int = 0; i < application.numChildren; i++)
      {
        if (application.getChildAt(i) is componentClass)
        {
          numOfThem++;
        }
      }
      return numOfThem;
    }
    /**
     * Returns the name of the class of the given object or of the given class itself,
     * without the package standing in front of it. The assertions of this suite are named
     * after the components they are about, and the components themselves are handed over
     * as classes here, so this is the one place their names come from.
     * @param classOrObject the class or the object the name is asked of
     */
    private function nameOfTheClass(classOrObject:Object):String
    {
      const qualifiedName:String = getQualifiedClassName(classOrObject);
      return qualifiedName.substr(qualifiedName.lastIndexOf(":") + 1);
    }
    /**
     * Frees everything this suite holds.
     */
    override public function destroy():void
    {
      // 1: unregister every event listener added to a dispatcher other than local_var.getBaseEventDispatcher()
      // 2: stopImmediatePropagation, bitmapData.dispose(), array.splice(0), etc.
      // 3: call the super destroy.
      super.destroy();
      // 4: every reference and value should be reset to null, 0 or false.
    }
  }
}
