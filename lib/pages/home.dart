import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sherif_nagy/pages/form.dart';

import '../provider.dart';
import '../widgets/menu.dart';

class HomePAge extends StatelessWidget {
  const HomePAge({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Appprovider>(builder: (cntext, appProvider, child) {
      return Scaffold(
        appBar: AppBar(
          title: Text(appProvider.selecteditem != null
              ? '${appProvider.selectedMenu['title']}.item_${appProvider.selecteditem}.title'.tr()
              : 'home.title'.tr()),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              appProvider.changeLang(context.locale.toString(), context.setLocale);
            },
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 30),
            AppMenu(appProvider: appProvider),
            const SizedBox(height: 30),
            Expanded(child: FormPage(appProvider: appProvider)),
          ],
        ),
      );
    });
  }
}
