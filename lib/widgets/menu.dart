import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pluto_menu_bar/pluto_menu_bar.dart';
import 'package:sherif_nagy/provider.dart';

class AppMenu extends StatelessWidget {
  const AppMenu({super.key, required this.appProvider});
  final Appprovider appProvider;
  void message(context, String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    final snackBar = SnackBar(
      content: Text(text),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return PlutoMenuBar(mode: PlutoMenuBarMode.hover, menus: [
      ...appProvider.menuItems
          .map(
            (item) => PlutoMenuItem(
              title: item['title'] != 'results_screen' ? '${item['title']}.title'.tr() : '${item['title']}'.tr(),
              icon: Icons.home,
              onTap: () {
                if (item['title'] == 'results_screen') appProvider.setSelectedItem(item, 1);
              },
              children: [
                if (item['title'] != 'results_screen')
                  ...List.generate(appProvider.subMenuLevels, (index) => index + 1)
                      .map(
                        (e) => PlutoMenuItem(
                          title: '${item['title']}.item_$e.title'.tr(),
                          onTap: () {
                            appProvider.setSelectedItem(item, e);
                          },
                        ),
                      )
                      .toList()
              ],
            ),
          )
          .toList(),
    ]);
  }
}
