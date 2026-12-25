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
 * ToastManagerWidget.
 * The widget of the ToastManager of the framework and of the Toast, the one message of it.
 *
 * MAIN FEATURES:
 * - the example toast stands at the top of the content of this widget: it is a Toast of
 *   its own, built the way the manager builds one for every message, and every property
 *   of it can be changed right under it
 * - the rows of the message code, the message type and the close timeout are built here,
 *   every other one comes from the PropertyWidget base class
 * - the example toast closes itself the way every toast does, but this widget keeps it:
 *   its closed event is displayed by the row of the last event, and a new close timeout
 *   opens it again
 * - the row of the manager displays the very same message the real way, on the top of
 *   the application, as many times as it is pressed, and it closes every one of those
 * - the dimensions of a toast come from its own text, so it has no row of a width and no
 *   row of a height at all
 * - the code of this widget is the call of the manager displaying that message
 */
package com.kisscodesystems.KissAs3Dm.widget
{
  import com.kisscodesystems.KissAs3Dm.enum.EnumTextKeysDemo;
  import com.kisscodesystems.KissAs3Dm.enum.EnumWidgetsDemo;
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.enum.EnumEvents;
  import com.kisscodesystems.KissAs3Fw.enum.EnumIcons;
  import com.kisscodesystems.KissAs3Fw.enum.EnumToastTypes;
  import com.kisscodesystems.KissAs3Fw.manager.ToastManager;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonLink;
  import com.kisscodesystems.KissAs3Fw.ui.ListPicker;
  import com.kisscodesystems.KissAs3Fw.ui.Potmeter;
  import com.kisscodesystems.KissAs3Fw.ui.TextLabel;
  import com.kisscodesystems.KissAs3Fw.ui.Toast;
  import flash.events.Event;
  public class ToastManagerWidget extends PropertyWidget
  {
    // the message codes the example toast can be given, in the order the picker offers them
    private var messageCodeKEYS:Array = null;
    // the types of a toast, in the order the picker offers them
    private var messageTypeKEYS:Array = null;
    // the longest close timeout the potmeter offers and the step of it, in milliseconds
    private var closeTimeoutMax:int = 10000;
    private var closeTimeoutInc:int = 1000;
    // the example toast: the very object the rows of this widget work on
    private var exampleToast:Toast = null;
    // the elements changing the properties of that toast
    private var messageCodeOBJ:ListPicker = null;
    private var messageTypeOBJ:ListPicker = null;
    private var closeTimeoutOBJ:Potmeter = null;
    // the two links of the manager: the displaying of the message and the closing of all
    private var showToastOBJ:ButtonLink = null;
    private var closeAllToastsOBJ:ButtonLink = null;
    // the labels of the third column: the values the getters of that toast answer
    private var messageCodeVAL:TextLabel = null;
    private var messageTypeVAL:TextLabel = null;
    private var closeTimeoutVAL:TextLabel = null;
    private var closeButtonVAL:TextLabel = null;
    /**
     * Constructs the widget of the ToastManager.
     * @param applicationRef the main application reference
     */
    public function ToastManagerWidget(applicationRef:Application):void
    {
      super(applicationRef);
      application.trace("<" + this + " ToastManagerWidget> called.", 4);
      application.trace("<" + this + " ToastManagerWidget> applicationRef: " + applicationRef, 3);
      headerCode = EnumWidgetsDemo.TOASTMANAGER();
      headerIcon = EnumIcons.info();
      infoCode = EnumTextKeysDemo.WIDGETINFO_TOASTMANAGER();
      codeVarName = "toast";
      iniSizeWidth = 770;
      iniSizeHeight = 790;
      messageCodeKEYS = [EnumTextKeysDemo.WIDGET_TOAST_SAVED(), EnumTextKeysDemo.WIDGET_TOAST_SLOW()
        , EnumTextKeysDemo.WIDGET_TOAST_FAILED()];
      messageTypeKEYS = [EnumToastTypes.TOAST_INFO(), EnumToastTypes.TOAST_WARNING()
        , EnumToastTypes.TOAST_ERROR()];
      application.trace("<" + this + " ToastManagerWidget> constructed.", 4);
    }
    /**
     * Builds the example toast of this widget: the first message code, the type of an
     * information and the default close timeout of the manager, the way a toast of the
     * manager stands when only its code and its type are given.
     */
    override protected function createExampleElement():void
    {
      application.trace("<" + this + " ToastManagerWidget createExampleElement> called.", 4);
      super.createExampleElement();
      exampleToast = new Toast(application);
      setExampleElement(exampleToast);
      exampleToast.setMessageCode(messageCodeKEYS[0]);
      exampleToast.setMessageType(messageTypeKEYS[0]);
      exampleToast.setCloseTimeout(ToastManager.DEFAULT_CLOSE_TIMEOUT);
    }
    /**
     * Builds every row of this widget: the ones of the toast and of its manager, and the
     * ones the base class of the toast holds.
     */
    override protected function createRows():void
    {
      application.trace("<" + this + " ToastManagerWidget createRows> called.", 4);
      super.createRows();
      createToastRows();
      createSpriteRows();
      createLastEventRow();
      createCallRows();
    }
    /**
     * Registers the listener of every element of this widget, and the closed event of the
     * example toast as well: that toast closes itself, and this widget displays it.
     */
    override protected function addListenersToElements():void
    {
      application.trace("<" + this + " ToastManagerWidget addListenersToElements> called.", 4);
      super.addListenersToElements();
      exampleToast.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLOSED(), exampleToastClosed);
      messageCodeOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), messageCodeChanged);
      messageTypeOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), messageTypeChanged);
      closeTimeoutOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), closeTimeoutChanged);
      showToastOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), showToastClick);
      closeAllToastsOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), closeAllToastsClick);
    }
    /**
     * Displays the current value of every property of the example toast. The pickers and
     * the potmeter are set silently onto the state of that toast: an event of that setting
     * would be taken as a change made by the one using this application.
     */
    override protected function displayEveryCurrentValue():void
    {
      application.trace("<" + this + " ToastManagerWidget displayEveryCurrentValue> called.", 4);
      super.displayEveryCurrentValue();
      messageCodeOBJ.setSelectedIndex(messageCodeKEYS.indexOf(exampleToast.getMessageCode()), false);
      messageCodeVAL.setLabel(getTextKeyName(exampleToast.getMessageCode()));
      messageTypeOBJ.setSelectedIndex(messageTypeKEYS.indexOf(exampleToast.getMessageType()), false);
      messageTypeVAL.setLabel(exampleToast.getMessageType());
      closeTimeoutOBJ.setCurValue(exampleToast.getCloseTimeout(), false);
      closeTimeoutVAL.setLabel("" + exampleToast.getCloseTimeout());
      closeButtonVAL.setLabel(getYesNoKey(exampleToast.hasCloseButton()));
    }
    /**
     * Returns the code displaying the message of the example toast the real way: the
     * import lines it needs, an empty line, and the call of the manager. The close timeout
     * is written only when it is not the default one of the manager.
     */
    override protected function getExampleCode():String
    {
      application.trace("<" + this + " ToastManagerWidget getExampleCode> called.", 4);
      const imports:Array = new Array();
      pushImport(imports, "com.kisscodesystems.KissAs3Dm.enum.EnumTextKeysDemo");
      pushImport(imports, "com.kisscodesystems.KissAs3Fw.enum.EnumToastTypes");
      var code:String = "application.getToastManager().showToast(EnumTextKeysDemo."
        + getTextKeyName(exampleToast.getMessageCode()) + "()\n"
        + "  , EnumToastTypes." + getTextKeyName(exampleToast.getMessageType()) + "()";
      if (exampleToast.getCloseTimeout() != ToastManager.DEFAULT_CLOSE_TIMEOUT)
      {
        code += ", " + exampleToast.getCloseTimeout();
      }
      code += ");\n";
      return getImportsCode(imports) + code;
    }
    /**
     * Builds the rows of the properties the toast brings of its own: the message code, the
     * message type, the close timeout and the close button belonging to a zero one, and
     * the row of the manager displaying that very message the real way.
     */
    private function createToastRows():void
    {
      application.trace("<" + this + " ToastManagerWidget createToastRows> called.", 4);
      var cellIndex:int = createRow(EnumTextKeysDemo.WIDGET_PROP_TOAST_MESSAGE_CODE());
      messageCodeOBJ = createListPicker(cellIndex + 1, messageCodeKEYS, messageCodeKEYS);
      messageCodeVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_TOAST_MESSAGE_TYPE());
      messageTypeOBJ = createListPicker(cellIndex + 1, messageTypeKEYS, messageTypeKEYS);
      messageTypeVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_TOAST_CLOSE_TIMEOUT());
      closeTimeoutOBJ = createPotmeter(cellIndex + 1, 0, closeTimeoutMax, closeTimeoutInc);
      closeTimeoutVAL = createValueLabel(cellIndex + 2);
      // the close button belongs to the close timeout, so this row has nothing to change it with
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_TOAST_CLOSE_BUTTON());
      closeButtonVAL = createValueLabel(cellIndex + 2);
      // the two links of the manager share one cell, so they stand next to each other
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_TOAST_MANAGER());
      showToastOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_SHOW_TOAST());
      closeAllToastsOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_CLOSE_ALL_TOASTS());
    }
    /**
     * Gives the picked message code to the example toast.
     * @param e the changed event of the picker of the message codes
     */
    private function messageCodeChanged(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget messageCodeChanged> called.", 4);
      application.trace("<" + this + " ToastManagerWidget messageCodeChanged> e: " + e, 3);
      exampleToast.setMessageCode(messageCodeOBJ.getSelectedValue());
      displayEveryCurrentValue();
    }
    /**
     * Gives the picked message type to the example toast.
     * @param e the changed event of the picker of the message types
     */
    private function messageTypeChanged(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget messageTypeChanged> called.", 4);
      application.trace("<" + this + " ToastManagerWidget messageTypeChanged> e: " + e, 3);
      exampleToast.setMessageType(messageTypeOBJ.getSelectedValue());
      displayEveryCurrentValue();
    }
    /**
     * Gives the close timeout of the potmeter to the example toast: that starts its time
     * from the beginning, and it opens that toast again when it has closed itself already.
     * @param e the changed event of the potmeter of the close timeout
     */
    private function closeTimeoutChanged(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget closeTimeoutChanged> called.", 4);
      application.trace("<" + this + " ToastManagerWidget closeTimeoutChanged> e: " + e, 3);
      exampleToast.setCloseTimeout(int(closeTimeoutOBJ.getCurValue()));
      displayEveryCurrentValue();
    }
    /**
     * Displays the message of the example toast the real way: the manager builds a new
     * toast of it on the top of the application.
     * @param e the click event of the link
     */
    private function showToastClick(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget showToastClick> called.", 4);
      application.trace("<" + this + " ToastManagerWidget showToastClick> e: " + e, 3);
      application.getToastManager().showToast(exampleToast.getMessageCode()
        , exampleToast.getMessageType(), exampleToast.getCloseTimeout());
    }
    /**
     * Closes every toast the manager displays at the moment.
     * @param e the click event of the link
     */
    private function closeAllToastsClick(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget closeAllToastsClick> called.", 4);
      application.trace("<" + this + " ToastManagerWidget closeAllToastsClick> e: " + e, 3);
      application.getToastManager().closeAllToasts();
    }
    /**
     * Displays the closing of the example toast: by its time or by its close button. This
     * widget keeps that toast, so it stays where it is.
     * @param e the closed event of that toast
     */
    private function exampleToastClosed(e:Event):void
    {
      application.trace("<" + this + " ToastManagerWidget exampleToastClosed> called.", 4);
      application.trace("<" + this + " ToastManagerWidget exampleToastClosed> e: " + e, 3);
      setLastEvent(e.type);
    }
    /**
     * Destroys this object and frees up everything. Every element of this widget stands
     * in the content of it, and that content is destroyed by the super destroy below, so
     * the references of them are only cleared here. The listeners registered above are
     * the ones of those very elements, so they are freed up together with them. The
     * toasts displayed by the manager belong to the application and they stay.
     */
    override public function destroy():void
    {
      application.trace("<" + this + " ToastManagerWidget destroy> called.", 4);
      application.trace("<" + this + " ToastManagerWidget destroy> 1: unregister every event listener added to a dispatcher other than local_var.getBaseEventDispatcher().", 3);
      application.trace("<" + this + " ToastManagerWidget destroy> 2: stopImmediatePropagation, bitmapData.dispose(), array.splice(0), etc.", 3);
      messageCodeKEYS.splice(0);
      messageTypeKEYS.splice(0);
      application.trace("<" + this + " ToastManagerWidget destroy> 3: calling the super destroy.", 3);
      // the step 4 is logged before the super destroy on purpose: that one clears the
      // application reference of this object, so nothing can be traced after it
      application.trace("<" + this + " ToastManagerWidget destroy> 4: every reference and value should be reset to null, 0 or false.", 3);
      super.destroy();
      messageCodeKEYS = null;
      messageTypeKEYS = null;
      closeTimeoutMax = 0;
      closeTimeoutInc = 0;
      exampleToast = null;
      messageCodeOBJ = null;
      messageTypeOBJ = null;
      closeTimeoutOBJ = null;
      showToastOBJ = null;
      closeAllToastsOBJ = null;
      messageCodeVAL = null;
      messageTypeVAL = null;
      closeTimeoutVAL = null;
      closeButtonVAL = null;
    }
  }
}
