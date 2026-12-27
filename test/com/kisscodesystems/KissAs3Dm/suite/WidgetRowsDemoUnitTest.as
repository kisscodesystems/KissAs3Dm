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
 * WidgetRowsDemoUnitTest
 * Checks that the rows of the property widgets follow their example objects.
 *
 * MAIN FEATURES:
 * - the example object of a property widget can be changed by the one using this
 *   application directly, on that very object, and not by a row of the widget: the rows
 *   displaying the properties of it have to follow such a change as well
 * - the changes are made here the way the tools of the example object make them, and the
 *   rows are looked up in the display list of the widget, outside of that object
 * - the example board stands in the width the widget builds it with
 * - the rows of the example button of the files follow a file given to it, and the links
 *   of that widget drop the file and open and close the list of it
 * - the link of the widget of the countries picks a country by its value, and the rows of
 *   the value and of the flag follow it
 * - the rows of the example toast follow its closing, and the links of the manager
 *   display and close real toasts on the top of the application
 * - every widget opened here is closed again, so this suite leaves the application in the
 *   very state it has found it in
 */
package com.kisscodesystems.KissAs3Dm.suite
{
  import com.kisscodesystems.KissAs3Dm.BaseUnitTestDemo;
  import com.kisscodesystems.KissAs3Dm.enum.EnumTextKeysDemo;
  import com.kisscodesystems.KissAs3Dm.enum.EnumWidgetsDemo;
  import com.kisscodesystems.KissAs3Dm.manager.WidgetManagerDemo;
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.enum.EnumEvents;
  import com.kisscodesystems.KissAs3Fw.enum.EnumTextKeys;
  import com.kisscodesystems.KissAs3Fw.enum.EnumToastTypes;
  import com.kisscodesystems.KissAs3Fw.manager.ToastManager;
  import com.kisscodesystems.KissAs3Fw.ui.Board;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonFile;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonLink;
  import com.kisscodesystems.KissAs3Fw.ui.Country;
  import com.kisscodesystems.KissAs3Fw.ui.DatePanel;
  import com.kisscodesystems.KissAs3Fw.ui.Potmeter;
  import com.kisscodesystems.KissAs3Fw.ui.Switcher;
  import com.kisscodesystems.KissAs3Fw.ui.TextLabel;
  import com.kisscodesystems.KissAs3Fw.ui.Toast;
  import com.kisscodesystems.KissAs3Fw.ui.Widget;
  import com.kisscodesystems.KissAs3Ut.UnitTestReport;
  import flash.display.DisplayObjectContainer;
  import flash.events.Event;
  import flash.filesystem.File;
  public class WidgetRowsDemoUnitTest extends BaseUnitTestDemo
  {
    // the width the widget of the board builds its example board with
    private static const EXAMPLE_BOARD_DW:int = 520;
    /**
     * Constructs the suite.
     * @param applicationRef the main application reference
     * @param reportRef the report every assertion result goes into
     */
    public function WidgetRowsDemoUnitTest(applicationRef:Application, reportRef:UnitTestReport):void
    {
      super(applicationRef, reportRef);
    }
    /**
     * Returns the name of this suite.
     */
    override public function getName():String
    {
      return "WidgetRowsDemo";
    }
    /**
     * Runs the assertions of this suite.
     */
    override public function run():void
    {
      runBoardWidgetTests();
      runDatePanelWidgetTests();
      runToastManagerWidgetTests();
      runButtonFileWidgetTests();
      runCountryWidgetTests();
    }
    /**
     * The thickness of the line and the switch of the drawing stand in the toolbar of the
     * example board, so the one using this application changes them there, and the rows of
     * them have to follow.
     */
    private function runBoardWidgetTests():void
    {
      const widget:Widget = openWidget(EnumWidgetsDemo.BOARD());
      if (widget == null)
      {
        return;
      }
      const board:Board = Board(findElementOfClass(widget, Board));
      assertNotNull("the example board of the widget of the board", board);
      if (board != null)
      {
        assertEquals("the width of the example board", expectedDw(EXAMPLE_BOARD_DW), board.getDw());
        const thickness:int = application.getComponentsConfig().getBoardLineMinThickness()
          + application.getComponentsConfig().getBoardLineIncThickness();
        board.setLineThickness(thickness);
        assertEquals("the thickness of the example board has been taken", thickness, board.getLineThickness());
        assertTrue("the row of the thickness follows the toolbar of the example board"
          , hasPotmeterOfValueOutside(widget, board, thickness));
        const switchersOffBefore:int = countSwitchersOffOutside(widget, board);
        board.setDraw(false);
        assertEquals("the row of the drawing follows the toolbar of the example board"
          , switchersOffBefore + 1, countSwitchersOffOutside(widget, board));
        board.setDraw(true);
        assertEquals("the row of the drawing follows the toolbar of the example board back"
          , switchersOffBefore, countSwitchersOffOutside(widget, board));
      }
      application.closeWidget(widget);
    }
    /**
     * The four arrows and the link of the current date of the example panel move the
     * selected date, and the row of that date has to follow every one of them.
     */
    private function runDatePanelWidgetTests():void
    {
      const widget:Widget = openWidget(EnumWidgetsDemo.DATEPANEL());
      if (widget == null)
      {
        return;
      }
      const datePanel:DatePanel = DatePanel(findElementOfClass(widget, DatePanel));
      assertNotNull("the example panel of the widget of the date panel", datePanel);
      if (datePanel != null)
      {
        const buttonLinks:Array = findElementsOfClass(datePanel, ButtonLink);
        for (var i:int = 0; i < buttonLinks.length; i++)
        {
          ButtonLink(buttonLinks[i]).getBaseEventDispatcher().dispatchEvent(new Event(EnumEvents.EVENT_CLICK()));
          assertTrue("the row of the selected date follows the link " + i + " of the example panel"
            , hasTextLabelOfLabelOutside(widget, datePanel, datePanel.getSelectedDate()));
        }
        buttonLinks.splice(0);
      }
      application.closeWidget(widget);
    }
    /**
     * The example toast closes itself, and the row of the last event has to follow that.
     * The potmeter of the close timeout opens it again with a close button, and the two
     * links of the manager display and close a real toast on the top of the application.
     */
    private function runToastManagerWidgetTests():void
    {
      const widget:Widget = openWidget(EnumWidgetsDemo.TOASTMANAGER());
      if (widget == null)
      {
        return;
      }
      const toast:Toast = Toast(findElementOfClass(widget, Toast));
      assertNotNull("the example toast of the widget of the toast manager", toast);
      if (toast != null)
      {
        assertEquals("the message code of the example toast", EnumTextKeysDemo.WIDGET_TOAST_SAVED(), toast.getMessageCode());
        assertEquals("the message type of the example toast", EnumToastTypes.TOAST_INFO(), toast.getMessageType());
        assertEquals("the close timeout of the example toast", ToastManager.DEFAULT_CLOSE_TIMEOUT, toast.getCloseTimeout());
        assertTrue("the row of the close button tells there is none"
          , hasTextLabelOfLabelOutside(widget, toast, EnumTextKeys.YN_NO()));
        toast.close();
        assertTrue("the row of the last event follows the closing of the example toast"
          , hasTextLabelOfLabelOutside(widget, toast, EnumEvents.EVENT_CLOSED()));
        const closeTimeoutPotmeter:Potmeter = findPotmeterOfValueOutside(widget, toast, ToastManager.DEFAULT_CLOSE_TIMEOUT);
        assertNotNull("the row of the close timeout follows the example toast", closeTimeoutPotmeter);
        if (closeTimeoutPotmeter != null)
        {
          closeTimeoutPotmeter.setCurValue(0);
          assertEquals("the row of the close timeout sets the example toast", 0, toast.getCloseTimeout());
          assertFalse("a new close timeout opens the example toast again", toast.getClosed());
          assertTrue("the example toast of a zero timeout has a close button", toast.hasCloseButton());
          // the row of the close button is the only one that has told no
          assertFalse("the row of the close button follows it"
            , hasTextLabelOfLabelOutside(widget, toast, EnumTextKeys.YN_NO()));
        }
        const toastManager:ToastManager = application.getToastManager();
        const numOfToastsBefore:int = toastManager.getNumOfToasts();
        clickButtonLinkOfLabelOutside(widget, toast, EnumTextKeysDemo.WIDGET_ACTION_SHOW_TOAST());
        assertEquals("the link of the manager displays a toast", numOfToastsBefore + 1, toastManager.getNumOfToasts());
        const shown:Toast = Toast(toastManager.getToasts()[toastManager.getNumOfToasts() - 1]);
        assertEquals("the toast of the manager carries the message code of the example one"
          , toast.getMessageCode(), shown.getMessageCode());
        assertEquals("the toast of the manager carries the close timeout of the example one"
          , toast.getCloseTimeout(), shown.getCloseTimeout());
        assertEquals("the toast of the manager stands on the layer of the toasts", application.getToastLayer(), shown.parent);
        clickButtonLinkOfLabelOutside(widget, toast, EnumTextKeysDemo.WIDGET_ACTION_CLOSE_ALL_TOASTS());
        assertEquals("the link of the manager closes every toast", 0, toastManager.getNumOfToasts());
      }
      application.closeWidget(widget);
    }
    /**
     * A file given to the example button of the files is displayed by the row of the file
     * picked and by the row of the last event, and the links of the widget drop that file
     * and open and close the list of the example button.
     */
    private function runButtonFileWidgetTests():void
    {
      const widget:Widget = openWidget(EnumWidgetsDemo.BUTTONFILE());
      if (widget == null)
      {
        return;
      }
      const buttonFile:ButtonFile = ButtonFile(findElementOfClass(widget, ButtonFile));
      assertNotNull("the example button of the widget of the button of the files", buttonFile);
      if (buttonFile != null)
      {
        // a name of its own: the regular expression of the file names refuses the one a
        // temporary file is given by the runtime
        const directory:File = File.createTempDirectory();
        const file:File = directory.resolvePath("example.txt");
        buttonFile.setFile(file);
        assertTrue("the example button takes the file given to it", buttonFile.isFileSelected());
        assertTrue("the row of the file picked follows the example button"
          , hasTextLabelOfLabelOutside(widget, buttonFile, file.name));
        assertTrue("the row of the last event follows the example button"
          , hasTextLabelOfLabelOutside(widget, buttonFile, EnumEvents.EVENT_CHANGED()));
        clickButtonLinkOfLabelOutside(widget, buttonFile, EnumTextKeysDemo.WIDGET_ACTION_CLEAR());
        assertFalse("the link of the clearing drops the file", buttonFile.isFileSelected());
        assertFalse("the row of the file picked follows the clearing"
          , hasTextLabelOfLabelOutside(widget, buttonFile, file.name));
        clickButtonLinkOfLabelOutside(widget, buttonFile, EnumTextKeysDemo.WIDGET_ACTION_BROWSE());
        assertTrue("the link of the browsing opens the list", buttonFile.isBrowsing());
        assertTrue("the row of the last event follows the browsing"
          , hasTextLabelOfLabelOutside(widget, buttonFile, EnumEvents.EVENT_FILE_BROWSE()));
        clickButtonLinkOfLabelOutside(widget, buttonFile, EnumTextKeysDemo.WIDGET_ACTION_CLOSE_FILE_LIST());
        assertFalse("the link of the closing closes the list", buttonFile.isBrowsing());
        directory.deleteDirectory(true);
      }
      application.closeWidget(widget);
    }
    /**
     * The link of the random country picks a country on the example picker by its value,
     * and the rows of the value and of the flag display that very country afterwards.
     */
    private function runCountryWidgetTests():void
    {
      const widget:Widget = openWidget(EnumWidgetsDemo.COUNTRY());
      if (widget == null)
      {
        return;
      }
      const country:Country = Country(findElementOfClass(widget, Country));
      assertNotNull("the example picker of the widget of the countries", country);
      if (country != null)
      {
        assertEquals("the example picker stands on its empty item", 0, country.getSelectedIndex());
        clickButtonLinkOfLabelOutside(widget, country, EnumTextKeysDemo.WIDGET_ACTION_RANDOM_COUNTRY());
        assertTrue("the link of the random country picks a country", country.getSelectedIndex() > 0);
        assertTrue("the row of the value follows the picked country"
          , hasTextLabelOfLabelOutside(widget, country, country.getSelectedValue()));
        assertTrue("the row of the flag follows the picked country"
          , hasTextLabelOfLabelOutside(widget, country, Country.getEmojiOfValue(country.getSelectedValue())));
        assertTrue("the row of the last event follows the picked country"
          , hasTextLabelOfLabelOutside(widget, country, EnumEvents.EVENT_CHANGED()));
      }
      application.closeWidget(widget);
    }
    /**
     * Opens the widget of the given header and returns it, a null one when it could not
     * be opened.
     * @param header the header of the widget
     */
    private function openWidget(header:String):Widget
    {
      WidgetManagerDemo(application.getWidgetManager()).openWidget(header);
      const widget:Widget = application.getMiddleground().getWidgets().getWidgetByHeader(header);
      assertNotNull("the widget of the header " + header + " is open", widget);
      return widget;
    }
    /**
     * Tells whether a potmeter of the given value stands in the given widget, outside of
     * its example object.
     * @param widget the widget the potmeter is searched in
     * @param example the example object of that widget
     * @param value the value of the potmeter
     */
    private function hasPotmeterOfValueOutside(widget:Widget, example:DisplayObjectContainer, value:Number):Boolean
    {
      const potmeters:Array = findElementsOfClass(widget, Potmeter);
      var found:Boolean = false;
      for (var i:int = 0; i < potmeters.length; i++)
      {
        var potmeter:Potmeter = Potmeter(potmeters[i]);
        if (!example.contains(potmeter) && potmeter.getCurValue() == value)
        {
          found = true;
        }
      }
      potmeters.splice(0);
      return found;
    }
    /**
     * Returns the first potmeter of the given value standing in the given widget, outside of
     * its example object, null when there is none.
     * @param widget the widget the potmeter is searched in
     * @param example the example object of that widget
     * @param value the value of the potmeter
     */
    private function findPotmeterOfValueOutside(widget:Widget, example:DisplayObjectContainer, value:Number):Potmeter
    {
      const potmeters:Array = findElementsOfClass(widget, Potmeter);
      var found:Potmeter = null;
      for (var i:int = 0; i < potmeters.length && found == null; i++)
      {
        var potmeter:Potmeter = Potmeter(potmeters[i]);
        if (!example.contains(potmeter) && potmeter.getCurValue() == value)
        {
          found = potmeter;
        }
      }
      potmeters.splice(0);
      return found;
    }
    /**
     * Clicks the link of the given label standing in the given widget, outside of its
     * example object.
     * @param widget the widget the link is searched in
     * @param example the example object of that widget
     * @param label the label of the link
     */
    private function clickButtonLinkOfLabelOutside(widget:Widget, example:DisplayObjectContainer, label:String):void
    {
      const buttonLinks:Array = findElementsOfClass(widget, ButtonLink);
      for (var i:int = 0; i < buttonLinks.length; i++)
      {
        var buttonLink:ButtonLink = ButtonLink(buttonLinks[i]);
        if (!example.contains(buttonLink) && buttonLink.getLabel() == label)
        {
          buttonLink.getBaseEventDispatcher().dispatchEvent(new Event(EnumEvents.EVENT_CLICK()));
        }
      }
      buttonLinks.splice(0);
    }
    /**
     * Returns the number of the switchers standing off in the given widget, outside of its
     * example object.
     * @param widget the widget the switchers are counted in
     * @param example the example object of that widget
     */
    private function countSwitchersOffOutside(widget:Widget, example:DisplayObjectContainer):int
    {
      const switchers:Array = findElementsOfClass(widget, Switcher);
      var count:int = 0;
      for (var i:int = 0; i < switchers.length; i++)
      {
        var switcher:Switcher = Switcher(switchers[i]);
        if (!example.contains(switcher) && !switcher.getOn())
        {
          count++;
        }
      }
      switchers.splice(0);
      return count;
    }
    /**
     * Tells whether a label of the given text stands in the given widget, outside of its
     * example object.
     * @param widget the widget the label is searched in
     * @param example the example object of that widget
     * @param label the text of the label
     */
    private function hasTextLabelOfLabelOutside(widget:Widget, example:DisplayObjectContainer, label:String):Boolean
    {
      const textLabels:Array = findElementsOfClass(widget, TextLabel);
      var found:Boolean = false;
      for (var i:int = 0; i < textLabels.length; i++)
      {
        var textLabel:TextLabel = TextLabel(textLabels[i]);
        if (!example.contains(textLabel) && textLabel.getLabel() == label)
        {
          found = true;
        }
      }
      textLabels.splice(0);
      return found;
    }
  }
}
