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
 * ButtonFileWidget.
 * The widget of the ButtonFile component of the framework.
 *
 * MAIN FEATURES:
 * - the example button stands at the top of the content of this widget and every property
 *   of it can be changed right under it: a click on it opens the list of the files in its
 *   own place, and that list pushes the rows down while it is open
 * - the rows of the file filters, of the place of the browsing, of the file picked, of the
 *   list and of the answer of the upload are built here, every other one comes from the
 *   PropertyWidget base class
 * - nothing is uploaded here: this application has no server taking files, so the row of
 *   the answer displays what an upload would leave behind
 * - the dimensions of that button come from its label or from its open list, so it has no
 *   row of a width and no row of a height at all
 */
package com.kisscodesystems.KissAs3Dm.widget
{
  import com.kisscodesystems.KissAs3Dm.enum.EnumTextKeysDemo;
  import com.kisscodesystems.KissAs3Dm.enum.EnumWidgetsDemo;
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.enum.EnumEvents;
  import com.kisscodesystems.KissAs3Fw.enum.EnumIcons;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonFile;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonLink;
  import com.kisscodesystems.KissAs3Fw.ui.ListPicker;
  import com.kisscodesystems.KissAs3Fw.ui.Switcher;
  import com.kisscodesystems.KissAs3Fw.ui.TextLabel;
  import flash.events.Event;
  import flash.net.FileFilter;
  public class ButtonFileWidget extends PropertyWidget
  {
    // the file filters the picker offers and the names of their constants, in the same order
    private var fileFilterARR:Array = null;
    private var fileFilterNAMES:Array = null;
    // the example button: the very object the rows of this widget work on
    private var exampleButtonFile:ButtonFile = null;
    // the elements changing the properties of that button
    private var fileFilterOBJ:ListPicker = null;
    private var browseInApplicationOBJ:Switcher = null;
    private var destroyFileOBJ:ButtonLink = null;
    private var browseOBJ:ButtonLink = null;
    private var closeFileListOBJ:ButtonLink = null;
    // the labels of the third column: the values the getters of that button answer
    private var fileFilterVAL:TextLabel = null;
    private var browseInApplicationVAL:TextLabel = null;
    private var selectedFileVAL:TextLabel = null;
    private var browsingVAL:TextLabel = null;
    private var uploadAnswerVAL:TextLabel = null;
    /**
     * Constructs the widget of the ButtonFile component.
     * @param applicationRef the main application reference
     */
    public function ButtonFileWidget(applicationRef:Application):void
    {
      super(applicationRef);
      application.trace("<" + this + " ButtonFileWidget> called.", 4);
      application.trace("<" + this + " ButtonFileWidget> applicationRef: " + applicationRef, 3);
      headerCode = EnumWidgetsDemo.BUTTONFILE();
      headerIcon = EnumIcons.file();
      infoCode = EnumTextKeysDemo.WIDGETINFO_BUTTONFILE();
      codeVarName = "buttonFile";
      iniSizeWidth = 770;
      iniSizeHeight = 790;
      fileFilterARR = [ButtonFile.FILE_FILTER_ALL, ButtonFile.FILE_FILTER_IMAGES
        , ButtonFile.FILE_FILTER_TEXTS, ButtonFile.FILE_FILTER_PDFS, ButtonFile.FILE_FILTER_DOCUMENTS
        , ButtonFile.FILE_FILTER_PRESENTATIONS, ButtonFile.FILE_FILTER_SPREADSHEETS
        , ButtonFile.FILE_FILTER_COMPRESSED];
      fileFilterNAMES = ["FILE_FILTER_ALL", "FILE_FILTER_IMAGES", "FILE_FILTER_TEXTS", "FILE_FILTER_PDFS"
        , "FILE_FILTER_DOCUMENTS", "FILE_FILTER_PRESENTATIONS", "FILE_FILTER_SPREADSHEETS"
        , "FILE_FILTER_COMPRESSED"];
      application.trace("<" + this + " ButtonFileWidget> constructed.", 4);
    }
    /**
     * Builds the example button of this widget: a brand new one, offering every file of
     * the home directory in the list of this application.
     */
    override protected function createExampleElement():void
    {
      application.trace("<" + this + " ButtonFileWidget createExampleElement> called.", 4);
      super.createExampleElement();
      exampleButtonFile = new ButtonFile(application);
      setExampleElement(exampleButtonFile);
    }
    /**
     * Builds every row of this widget: the ones of the file and the ones the base class of
     * the button holds.
     */
    override protected function createRows():void
    {
      application.trace("<" + this + " ButtonFileWidget createRows> called.", 4);
      super.createRows();
      createFileRows();
      createSpriteRows();
      createLastEventRow();
      createCallRows();
    }
    /**
     * Registers the listener of every element of this widget, and the ones of the example
     * button as well: the file picked, the browsing, its cancel and the end of an upload
     * are all told by the events of that button.
     */
    override protected function addListenersToElements():void
    {
      application.trace("<" + this + " ButtonFileWidget addListenersToElements> called.", 4);
      super.addListenersToElements();
      exampleButtonFile.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), exampleButtonFileEvent);
      exampleButtonFile.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_FILE_BROWSE(), exampleButtonFileEvent);
      exampleButtonFile.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_FILE_BROWSE_CANCEL(), exampleButtonFileEvent);
      exampleButtonFile.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_FILE_UPLOAD_DONE(), exampleButtonFileEvent);
      exampleButtonFile.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_FILE_UPLOAD_FAIL(), exampleButtonFileEvent);
      fileFilterOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), fileFilterChanged);
      browseInApplicationOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), browseInApplicationChanged);
      destroyFileOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), destroyFileClick);
      browseOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), browseClick);
      closeFileListOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), closeFileListClick);
    }
    /**
     * Displays the current value of every property of the example button. The picker and
     * the switcher are set silently onto the state of that button.
     */
    override protected function displayEveryCurrentValue():void
    {
      application.trace("<" + this + " ButtonFileWidget displayEveryCurrentValue> called.", 4);
      super.displayEveryCurrentValue();
      const filterIndex:int = fileFilterARR.indexOf(exampleButtonFile.getFileFilters()[0]);
      fileFilterOBJ.setSelectedIndex(filterIndex, false);
      fileFilterVAL.setLabel(FileFilter(exampleButtonFile.getFileFilters()[0]).extension);
      browseInApplicationOBJ.setOn(exampleButtonFile.getBrowseInApplication(), false);
      browseInApplicationVAL.setLabel(getYesNoKey(exampleButtonFile.getBrowseInApplication()));
      // the name of a file is displayed as it is, brackets and all: only the text key of the
      // empty value is resolved
      selectedFileVAL.getBaseTextField().setTextKeysEnabled(!exampleButtonFile.isFileSelected());
      selectedFileVAL.setLabel(exampleButtonFile.isFileSelected()
        ? exampleButtonFile.getFile().name : EnumTextKeysDemo.WIDGET_VALUE_NONE());
      browsingVAL.setLabel(getYesNoKey(exampleButtonFile.isBrowsing()));
      uploadAnswerVAL.setLabel(getShortTextOrNone(exampleButtonFile.getUploadCompleteData()));
    }
    /**
     * Returns the code writing the example button the way it stands at the moment: the
     * import lines it needs, an empty line, and the lines of the properties that are not
     * the ones of a brand new button.
     */
    override protected function getExampleCode():String
    {
      application.trace("<" + this + " ButtonFileWidget getExampleCode> called.", 4);
      const imports:Array = new Array();
      var code:String = getConstructorCode("ButtonFile", imports);
      const filterIndex:int = fileFilterARR.indexOf(exampleButtonFile.getFileFilters()[0]);
      if (filterIndex > 0)
      {
        code += codeVarName + ".setFileFilters([ButtonFile." + fileFilterNAMES[filterIndex] + "]);\n";
      }
      if (!exampleButtonFile.getBrowseInApplication())
      {
        code += codeVarName + ".setBrowseInApplication(false);\n";
      }
      code += getSpritePropertiesCode(imports);
      code += getSpriteStateCode();
      return getImportsCode(imports) + code;
    }
    /**
     * Builds the rows of the properties the button of the files brings of its own: the
     * file filters, the place of the browsing, the file picked with the link dropping it,
     * the list with the links opening and closing it, and the answer of an upload.
     */
    private function createFileRows():void
    {
      application.trace("<" + this + " ButtonFileWidget createFileRows> called.", 4);
      var cellIndex:int = createRow(EnumTextKeysDemo.WIDGET_PROP_FILE_FILTERS());
      const descriptions:Array = new Array();
      for (var i:int = 0; i < fileFilterARR.length; i++)
      {
        descriptions.push(FileFilter(fileFilterARR[i]).description);
      }
      fileFilterOBJ = createListPicker(cellIndex + 1, descriptions, fileFilterNAMES.concat());
      fileFilterVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_BROWSE_IN_APPLICATION());
      browseInApplicationOBJ = createSwitcher(cellIndex + 1, true);
      browseInApplicationVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_SELECTED_FILE());
      destroyFileOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_CLEAR());
      selectedFileVAL = createValueLabel(cellIndex + 2);
      // the two links of the list share one cell, so they stand next to each other
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_BROWSING());
      browseOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_BROWSE());
      closeFileListOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_CLOSE_FILE_LIST());
      browsingVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_UPLOAD_ANSWER());
      uploadAnswerVAL = createValueLabel(cellIndex + 2);
    }
    /**
     * Gives the picked file filter to the example button.
     * @param e the changed event of the picker of the file filters
     */
    private function fileFilterChanged(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget fileFilterChanged> called.", 4);
      application.trace("<" + this + " ButtonFileWidget fileFilterChanged> e: " + e, 3);
      exampleButtonFile.setFileFilters([fileFilterARR[fileFilterOBJ.getSelectedIndex()]]);
      displayEveryCurrentValue();
    }
    /**
     * Switches the example button between the list of this application and the dialog of
     * the operating system.
     * @param e the changed event of the switcher
     */
    private function browseInApplicationChanged(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget browseInApplicationChanged> called.", 4);
      application.trace("<" + this + " ButtonFileWidget browseInApplicationChanged> e: " + e, 3);
      exampleButtonFile.setBrowseInApplication(browseInApplicationOBJ.getOn());
      displayEveryCurrentValue();
    }
    /**
     * Drops the file of the example button.
     * @param e the click event of the link
     */
    private function destroyFileClick(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget destroyFileClick> called.", 4);
      application.trace("<" + this + " ButtonFileWidget destroyFileClick> e: " + e, 3);
      exampleButtonFile.destroyFile();
      displayEveryCurrentValue();
    }
    /**
     * Starts the browsing of the example button, the way a click on it does it.
     * @param e the click event of the link
     */
    private function browseClick(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget browseClick> called.", 4);
      application.trace("<" + this + " ButtonFileWidget browseClick> e: " + e, 3);
      exampleButtonFile.browse();
      displayEveryCurrentValue();
    }
    /**
     * Closes the list of the example button without a file.
     * @param e the click event of the link
     */
    private function closeFileListClick(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget closeFileListClick> called.", 4);
      application.trace("<" + this + " ButtonFileWidget closeFileListClick> e: " + e, 3);
      exampleButtonFile.closeFileList();
      displayEveryCurrentValue();
    }
    /**
     * Displays every value again after the example button has told something: a file has
     * been picked, the browsing has started or it has been cancelled, or an upload is over.
     * @param e the event of that button
     */
    private function exampleButtonFileEvent(e:Event):void
    {
      application.trace("<" + this + " ButtonFileWidget exampleButtonFileEvent> called.", 4);
      application.trace("<" + this + " ButtonFileWidget exampleButtonFileEvent> e: " + e, 3);
      setLastEvent(e.type);
    }
    /**
     * Destroys this object and frees up everything. Every element of this widget stands
     * in the content of it, and that content is destroyed by the super destroy below, so
     * the references of them are only cleared here. The listeners registered above are
     * the ones of those very elements, so they are freed up together with them.
     */
    override public function destroy():void
    {
      application.trace("<" + this + " ButtonFileWidget destroy> called.", 4);
      application.trace("<" + this + " ButtonFileWidget destroy> 1: unregister every event listener added to a dispatcher other than local_var.getBaseEventDispatcher().", 3);
      application.trace("<" + this + " ButtonFileWidget destroy> 2: stopImmediatePropagation, bitmapData.dispose(), array.splice(0), etc.", 3);
      fileFilterARR.splice(0);
      fileFilterNAMES.splice(0);
      application.trace("<" + this + " ButtonFileWidget destroy> 3: calling the super destroy.", 3);
      // the step 4 is logged before the super destroy on purpose: that one clears the
      // application reference of this object, so nothing can be traced after it
      application.trace("<" + this + " ButtonFileWidget destroy> 4: every reference and value should be reset to null, 0 or false.", 3);
      super.destroy();
      fileFilterARR = null;
      fileFilterNAMES = null;
      exampleButtonFile = null;
      fileFilterOBJ = null;
      browseInApplicationOBJ = null;
      destroyFileOBJ = null;
      browseOBJ = null;
      closeFileListOBJ = null;
      fileFilterVAL = null;
      browseInApplicationVAL = null;
      selectedFileVAL = null;
      browsingVAL = null;
      uploadAnswerVAL = null;
    }
  }
}
