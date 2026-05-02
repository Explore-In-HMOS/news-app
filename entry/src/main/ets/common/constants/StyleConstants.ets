class StyleConstants {
  FULL_PERCENT = '100%';
  HALF_PERCENT = '70%';

  // Colour constants — also registered in base/element/color.json (and dark/element/color.json
  // for dark-mode overrides) under the names: color_primary, color_card_bg, color_button_back,
  // color_list_item_bg, color_list_item_text. Use $r('app.color.color_primary') etc. when
  // resource-system adaptive colours are needed directly in ArkUI modifiers.
  COLOR_PRIMARY = '#ff279efa';       // also: $r('app.color.color_primary')
  COLOR_CARD_BG = '#cc0071bc';       // also: $r('app.color.color_card_bg')
  COLOR_BUTTON_BACK = '#363a3e';     // also: $r('app.color.color_button_back')
  COLOR_LIST_ITEM_BG = '#ffe9eaee'; // also: $r('app.color.color_list_item_bg')
  COLOR_LIST_ITEM_TEXT = '#ff279efa'; // also: $r('app.color.color_list_item_text')

  IMAGE_HEIGHT = 100;
  IMAGE_SMALL_WIDTH = 24;
  IMAGE_SMALL_HEIGHT = 24;

  BORDER_RADIUS_LIST_ITEM = 30;
  WIDTH_LIST_ITEM = 50;

  FONT_SIZE = 16;
  FONT_SIZE_SMALL = 12;
  FONT_SIZE_TITLE = 20;
  FONT_SIZE_CATEGORY = 20;

  PADDING = 16;
  MARGIN = 16;
  MARGIN_MIDDLE = 12;
  MARGIN_SMALL = 8;
  LIST_ITEM_MARGIN_TOP = 4;

  BORDER_RADIUS = 8;
  BORDER_RADIUS_SMALL = 12;
  CARD_RADIUS = 16;
  CARD_PADDING = 10;

  OPACITY_NORMAL = 0.8;
  OPACITY_LOW = 0.6;
  TEXT_OPACITY_MEDIUM = 0.7;

  LIST_ITEM_SPACING = 12;

  CARD_BG_COLOR = Color.Black;

}

export default new StyleConstants();
