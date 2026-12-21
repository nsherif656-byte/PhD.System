import 'package:flutter/material.dart';

class Appprovider with ChangeNotifier {
  static GlobalKey<NavigatorState>? navKey;
  dynamic selectedMenu;
  dynamic selecteditem;
  dynamic selectedscale;
  int subMenuLevels = 5;
  List<dynamic> menuItems = [
    {'title': 'business_model'},
    {'title': 'firm_economic_growth'},
    {'title': 'creating_social_value'},
    {'title': 'creating_environmental_value'},
    {'title': 'governance_and_risk_management'},
    {'title': 'Business_ethics'},
    {'title': 'seventh_menu'},
    {'title': 'results_screen'}
  ];
  final Map<String, dynamic> _data = {};
  setSelectedItem(dynamic selectedMenu_, dynamic selecteditem_) {
    selectedMenu = selectedMenu_;
    selecteditem = selecteditem_;
    selectedscale = 1;
    notifyListeners();
  }

  getScale(int index, selectedMenu, selecteditem) {
    return '${selectedMenu['title']}.item_$selecteditem.scale_$index';
  }

  setValue(String field, int indexScale, String value) {
    _data[getFieldName(field, indexScale)] = double.parse(value);
    notifyListeners();
  }

  getFieldName(String field, int indexScale) {
    return getScale(indexScale, selectedMenu, selecteditem) + '_$field';
  }

  String getValue(String field, int indexScale) {
    return _data[getScale(indexScale, selectedMenu, selecteditem) + '_$field'] != null
        ? double.parse(_data[getScale(indexScale, selectedMenu, selecteditem) + '_$field'].toString()).toStringAsFixed(1)
        : '1';
  }

  dynamic getTotalForScale(int indexScale, selectedMenu, selecteditem, {returnDouble = false}) {
    var numerator = _data[getScale(indexScale, selectedMenu, selecteditem) + '_numerator'] ?? 1;
    var denominator = _data[getScale(indexScale, selectedMenu, selecteditem) + '_denominator'] ?? 1;
    var percentage = _data[getScale(indexScale, selectedMenu, selecteditem) + '_percentage'] ?? 0.33;
    if (returnDouble) return double.parse(((numerator / denominator) * percentage).toString()).toDouble();
    return double.parse(((numerator / denominator) * percentage).toString()).toStringAsFixed(2);
  }

  setSelectedScale(int index) {
    if (selectedscale != index) {
      selectedscale = index;
      notifyListeners();
    }
  }

  changeLang(currentLang, setLocale) {
    setLocale(Locale(currentLang == 'ar' ? 'en' : 'ar'));
    notifyListeners();
  }

  resultsScreenTotalSubMEnu(selectedMenu, selecteditem) {
    return ((getTotalForScale(1, selectedMenu, selecteditem, returnDouble: true) +
                getTotalForScale(2, selectedMenu, selecteditem, returnDouble: true) +
                getTotalForScale(3, selectedMenu, selecteditem, returnDouble: true)) /
            subMenuLevels)
        .toStringAsFixed(3);
  }

  resultsScreenTotalMainMenu(selectedMenu) {
    double result = 0;
    for (int i = 0; i < subMenuLevels; i++) {
      result += double.parse(resultsScreenTotalSubMEnu(selectedMenu, i + 1));
      // (getTotalForScale(1, selectedMenu, i, returnDouble: true) +
      //     getTotalForScale(2, selectedMenu, i, returnDouble: true) +
      //     getTotalForScale(3, selectedMenu, i, returnDouble: true));
    }
    return (result / (menuItems.length - 1)).toStringAsFixed(3);
  }
}
