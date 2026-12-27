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
 * CountryWidget.
 * The widget of the Country component of the framework.
 *
 * MAIN FEATURES:
 * - a list picker of the countries of the world, each of them with the emoji of its flag
 * - the example picker stands at the top of the content of this widget and every property
 *   of it can be changed right under it
 * - the rows of the selection, of the list and of the open state are built here, every
 *   other one comes from the PropertyWidget base class
 * - the items of that picker are its own, so there is no row of the items at all, and the
 *   link of the row of the selected value picks a random country by its value
 * - the width of that picker comes from the outside and its height from its own label, so
 *   it has a row of a width and no row of a height at all
 * - the number of the displayed elements and the event without a change have no getter at
 *   all, so the code of the current state reads both of them back from their own rows
 */
package com.kisscodesystems.KissAs3Dm.widget
{
  import com.kisscodesystems.KissAs3Dm.enum.EnumTextKeysDemo;
  import com.kisscodesystems.KissAs3Dm.enum.EnumWidgetsDemo;
  import com.kisscodesystems.KissAs3Fw.Application;
  import com.kisscodesystems.KissAs3Fw.enum.EnumEvents;
  import com.kisscodesystems.KissAs3Fw.enum.EnumIcons;
  import com.kisscodesystems.KissAs3Fw.ui.ButtonLink;
  import com.kisscodesystems.KissAs3Fw.ui.Country;
  import com.kisscodesystems.KissAs3Fw.ui.Potmeter;
  import com.kisscodesystems.KissAs3Fw.ui.Switcher;
  import com.kisscodesystems.KissAs3Fw.ui.TextLabel;
  import flash.events.Event;
  public class CountryWidget extends PropertyWidget
  {
    // the range of the row of the selected index: the greatest index that can be asked for
    // is the one of the last country
    private var indexMIN:int = 0;
    private var indexMAX:int = 0;
    private var indexINC:int = 1;
    // the range of the row of the number of the elements the list of the example picker
    // displays at the same time, the default of the Country standing in its middle
    private var elementsMIN:int = 1;
    private var elementsMAX:int = 12;
    private var elementsINC:int = 1;
    // the width the example picker is built with, and the range of the row of it
    private var exampleDw:int = 300;
    private var widthMIN:int = 160;
    private var widthMAX:int = 520;
    private var widthINC:int = 20;
    // the example picker: the very object the rows of this widget work on
    private var exampleCountry:Country = null;
    // the elements changing the properties of that picker
    private var selectedIndexOBJ:Potmeter = null;
    private var randomCountryOBJ:ButtonLink = null;
    private var numOfElementsOBJ:Potmeter = null;
    private var alwaysDispatchOBJ:Switcher = null;
    private var openOBJ:ButtonLink = null;
    private var closeOBJ:ButtonLink = null;
    // the labels of the third column: the values the getters of that picker answer
    private var selectedIndexVAL:TextLabel = null;
    private var selectedValueVAL:TextLabel = null;
    private var emojiVAL:TextLabel = null;
    private var textVAL:TextLabel = null;
    private var textTypeVAL:TextLabel = null;
    private var openedVAL:TextLabel = null;
    /**
     * Constructs the widget of the Country component.
     * @param applicationRef the main application reference
     */
    public function CountryWidget(applicationRef:Application):void
    {
      super(applicationRef);
      application.trace("<" + this + " CountryWidget> called.", 4);
      application.trace("<" + this + " CountryWidget> applicationRef: " + applicationRef, 3);
      headerCode = EnumWidgetsDemo.COUNTRY();
      headerIcon = EnumIcons.list();
      infoCode = EnumTextKeysDemo.WIDGETINFO_COUNTRY();
      codeVarName = "country";
      iniSizeWidth = 770;
      iniSizeHeight = 720;
      indexMAX = Country.getCountryNames().length;
      application.trace("<" + this + " CountryWidget> constructed.", 4);
    }
    /**
     * Builds the example picker of this widget in the width of the example. Its items,
     * its selection and the number of its displayed elements are the ones of a brand new
     * Country, and its height is left alone on purpose: such a picker takes it from its
     * own label while its list is closed and from that list while it is open.
     */
    override protected function createExampleElement():void
    {
      application.trace("<" + this + " CountryWidget createExampleElement> called.", 4);
      super.createExampleElement();
      exampleCountry = new Country(application);
      setExampleElement(exampleCountry);
      exampleCountry.setDw(exampleDw);
    }
    /**
     * Builds every row of this widget: the ones of the selection, of the list and of the
     * open state of the example picker, and the ones the base class of it holds.
     */
    override protected function createRows():void
    {
      application.trace("<" + this + " CountryWidget createRows> called.", 4);
      super.createRows();
      createSelectionRows();
      createListRows();
      createOpenRows();
      createWidthRow(widthMIN, widthMAX, widthINC);
      createSpriteRows();
      createLastEventRow();
      createCallRows();
    }
    /**
     * Registers the listener of every element of this widget, and the ones of the example
     * picker as well: that picker dispatches its changed event every time a country of its
     * list is clicked, and its opened and closed events when that list is opened and
     * closed.
     */
    override protected function addListenersToElements():void
    {
      application.trace("<" + this + " CountryWidget addListenersToElements> called.", 4);
      super.addListenersToElements();
      exampleCountry.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), exampleCountryChanged);
      exampleCountry.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_OPENED(), exampleCountryChanged);
      exampleCountry.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLOSED(), exampleCountryChanged);
      selectedIndexOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), selectedIndexChanged);
      randomCountryOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), randomCountryClick);
      numOfElementsOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), numOfElementsChanged);
      alwaysDispatchOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CHANGED(), alwaysDispatchChanged);
      openOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), openClick);
      closeOBJ.getBaseEventDispatcher().addEventListener(EnumEvents.EVENT_CLICK(), closeClick);
    }
    /**
     * Displays the current value of every property of the example picker. A country of
     * that picker can be clicked as well, so the potmeter of the row of the selected index
     * follows the index it stands on instead of telling what it has last been asked for.
     */
    override protected function displayEveryCurrentValue():void
    {
      application.trace("<" + this + " CountryWidget displayEveryCurrentValue> called.", 4);
      super.displayEveryCurrentValue();
      const selectedValue:String = exampleCountry.getSelectedValue();
      selectedIndexOBJ.setCurValue(exampleCountry.getSelectedIndex(), false);
      selectedIndexVAL.setLabel("" + exampleCountry.getSelectedIndex());
      selectedValueVAL.setLabel(getTextOrNone(selectedValue));
      emojiVAL.setLabel(getTextOrNone(selectedValue != "" ? Country.getEmojiOfValue(selectedValue) : ""));
      textVAL.setLabel(getTextOrNone(exampleCountry.getText()));
      textTypeVAL.setLabel(exampleCountry.getTextType());
      openedVAL.setLabel(getYesNoKey(exampleCountry.isOpened()));
    }
    /**
     * Returns the code writing the example picker the way it stands at the moment: the
     * import lines it needs, an empty line, and the lines of the properties that are not
     * the ones of a brand new picker. The properties that have no getter at all are read
     * back from the elements of their rows, and every class the code below names is
     * collected into the imports while those lines are written.
     */
    override protected function getExampleCode():String
    {
      application.trace("<" + this + " CountryWidget getExampleCode> called.", 4);
      const imports:Array = new Array();
      var code:String = getConstructorCode("Country", imports);
      if (int(numOfElementsOBJ.getCurValue()) != Country.NUM_OF_ELEMENTS_DEFAULT)
      {
        code += codeVarName + ".setNumOfElements(" + int(numOfElementsOBJ.getCurValue()) + ");\n";
      }
      if (alwaysDispatchOBJ.getOn())
      {
        code += codeVarName + ".setAlwaysDispatchSelectedEvent(true);\n";
      }
      code += getSpritePropertiesCode(imports);
      // a brand new Country stands on its empty item, so only a picked country is written
      if (exampleCountry.getSelectedValue() != "")
      {
        code += codeVarName + ".setSelectedValue(\"" + exampleCountry.getSelectedValue() + "\", false);\n";
      }
      code += getSpriteStateCode();
      return getImportsCode(imports) + code;
    }
    /**
     * Builds the rows of the selection of the example picker: the index of the picked item,
     * the value of that very item together with the link picking a random country by its
     * value, and the emoji of the flag of that country.
     */
    private function createSelectionRows():void
    {
      application.trace("<" + this + " CountryWidget createSelectionRows> called.", 4);
      var cellIndex:int = createRow(EnumTextKeysDemo.WIDGET_PROP_SELECTED_INDEX());
      selectedIndexOBJ = createPotmeter(cellIndex + 1, indexMIN, indexMAX, indexINC);
      selectedIndexVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_SELECTED_VALUE());
      randomCountryOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_RANDOM_COUNTRY());
      selectedValueVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_EMOJI());
      emojiVAL = createValueLabel(cellIndex + 2);
    }
    /**
     * Builds the rows of the list of the example picker: the text it displays, the text type
     * that text is painted with, the number of the items that list shows at the same time
     * and the event it dispatches without a change. The last two of these have no getter at
     * all, so those two rows display nothing.
     */
    private function createListRows():void
    {
      application.trace("<" + this + " CountryWidget createListRows> called.", 4);
      var cellIndex:int = createRow(EnumTextKeysDemo.WIDGET_PROP_TEXT());
      textVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_TEXT_TYPE());
      textTypeVAL = createValueLabel(cellIndex + 2);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_NUM_OF_ELEMENTS());
      numOfElementsOBJ = createPotmeter(cellIndex + 1, elementsMIN, elementsMAX, elementsINC);
      numOfElementsOBJ.setCurValue(Country.NUM_OF_ELEMENTS_DEFAULT, false);
      cellIndex = createRow(EnumTextKeysDemo.WIDGET_PROP_ALWAYS_DISPATCH());
      alwaysDispatchOBJ = createSwitcher(cellIndex + 1, false);
    }
    /**
     * Builds the row of the open state of the example picker: the two links opening and
     * closing the list of it, and the state that list stands in.
     */
    private function createOpenRows():void
    {
      application.trace("<" + this + " CountryWidget createOpenRows> called.", 4);
      // the two links share one cell, so they stand next to each other
      const cellIndex:int = createRow(EnumTextKeysDemo.WIDGET_PROP_OPENED());
      openOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_OPEN_PICKER());
      closeOBJ = createLink(cellIndex + 1, EnumTextKeysDemo.WIDGET_ACTION_CLOSE_PICKER());
      openedVAL = createValueLabel(cellIndex + 2);
    }
    /**
     * Displays every value again after the example picker has reported something: a
     * country that has been clicked in its list, and the opening and the closing of it.
     * @param e the changed, opened or closed event of that picker
     */
    private function exampleCountryChanged(e:Event):void
    {
      application.trace("<" + this + " CountryWidget exampleCountryChanged> called.", 4);
      application.trace("<" + this + " CountryWidget exampleCountryChanged> e: " + e, 3);
      setLastEvent(e.type);
    }
    /**
     * Picks the item of the index of that row on the example picker, and lets its changed
     * event be dispatched: an item that is picked this way is answered by the application
     * the very same way a click on that item is.
     * @param e the changed event of the potmeter of the index
     */
    private function selectedIndexChanged(e:Event):void
    {
      application.trace("<" + this + " CountryWidget selectedIndexChanged> called.", 4);
      application.trace("<" + this + " CountryWidget selectedIndexChanged> e: " + e, 3);
      exampleCountry.setSelectedIndex(int(selectedIndexOBJ.getCurValue()));
      displayEveryCurrentValue();
    }
    /**
     * Picks a random country on the example picker by its value, the way a country saved
     * earlier is handed back to such a picker, and lets its changed event be dispatched.
     * @param e the click event of that link
     */
    private function randomCountryClick(e:Event):void
    {
      application.trace("<" + this + " CountryWidget randomCountryClick> called.", 4);
      application.trace("<" + this + " CountryWidget randomCountryClick> e: " + e, 3);
      const names:Array = Country.getCountryNames();
      const name:String = names[int(Math.random() * names.length)];
      exampleCountry.setSelectedValue(Country.getValueOfName(name));
      displayEveryCurrentValue();
    }
    /**
     * Gives the new number of the displayed elements to the list of the example picker.
     * @param e the changed event of the potmeter of that number
     */
    private function numOfElementsChanged(e:Event):void
    {
      application.trace("<" + this + " CountryWidget numOfElementsChanged> called.", 4);
      application.trace("<" + this + " CountryWidget numOfElementsChanged> e: " + e, 3);
      exampleCountry.setNumOfElements(int(numOfElementsOBJ.getCurValue()));
      displayEveryCurrentValue();
    }
    /**
     * Tells the example picker whether it has to dispatch its changed event on every click
     * or only when the picked country really changes.
     * @param e the changed event of the switcher of that rule
     */
    private function alwaysDispatchChanged(e:Event):void
    {
      application.trace("<" + this + " CountryWidget alwaysDispatchChanged> called.", 4);
      application.trace("<" + this + " CountryWidget alwaysDispatchChanged> e: " + e, 3);
      exampleCountry.setAlwaysDispatchSelectedEvent(alwaysDispatchOBJ.getOn());
      displayEveryCurrentValue();
    }
    /**
     * Opens the list of the example picker, scrolled to the country that is picked on it.
     * @param e the click event of that link
     */
    private function openClick(e:Event):void
    {
      application.trace("<" + this + " CountryWidget openClick> called.", 4);
      application.trace("<" + this + " CountryWidget openClick> e: " + e, 3);
      exampleCountry.open();
      displayEveryCurrentValue();
    }
    /**
     * Closes the list of the example picker.
     * @param e the click event of that link
     */
    private function closeClick(e:Event):void
    {
      application.trace("<" + this + " CountryWidget closeClick> called.", 4);
      application.trace("<" + this + " CountryWidget closeClick> e: " + e, 3);
      exampleCountry.close();
      displayEveryCurrentValue();
    }
    /**
     * Destroys this object and frees up everything. Every element of this widget stands
     * in the content of it, and that content is destroyed by the super destroy below, so
     * the references of them are only cleared here. The listeners registered above are
     * the ones of those very elements, so they are freed up together with them.
     */
    override public function destroy():void
    {
      application.trace("<" + this + " CountryWidget destroy> called.", 4);
      application.trace("<" + this + " CountryWidget destroy> 1: unregister every event listener added to a dispatcher other than local_var.getBaseEventDispatcher().", 3);
      application.trace("<" + this + " CountryWidget destroy> 2: stopImmediatePropagation, bitmapData.dispose(), array.splice(0), etc.", 3);
      application.trace("<" + this + " CountryWidget destroy> 3: calling the super destroy.", 3);
      // the step 4 is logged before the super destroy on purpose: that one clears the
      // application reference of this object, so nothing can be traced after it
      application.trace("<" + this + " CountryWidget destroy> 4: every reference and value should be reset to null, 0 or false.", 3);
      super.destroy();
      indexMIN = 0;
      indexMAX = 0;
      indexINC = 0;
      elementsMIN = 0;
      elementsMAX = 0;
      elementsINC = 0;
      exampleDw = 0;
      widthMIN = 0;
      widthMAX = 0;
      widthINC = 0;
      exampleCountry = null;
      selectedIndexOBJ = null;
      randomCountryOBJ = null;
      numOfElementsOBJ = null;
      alwaysDispatchOBJ = null;
      openOBJ = null;
      closeOBJ = null;
      selectedIndexVAL = null;
      selectedValueVAL = null;
      emojiVAL = null;
      textVAL = null;
      textTypeVAL = null;
      openedVAL = null;
    }
  }
}
