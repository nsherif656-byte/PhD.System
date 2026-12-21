import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../provider.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.appProvider});
  final Appprovider appProvider;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height - 210,
      child: SingleChildScrollView(
        child: Column(
          children: [
            ...appProvider.menuItems
                .where((element) => element['title'] != 'results_screen')
                .map((item) => Card(
                      child: Row(
                        children: [
                          SizedBox(
                            width: 140,
                            child: Text(
                              '${item['title']}.title'.tr(),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 140,
                            child: Text(
                              appProvider.resultsScreenTotalMainMenu(item).toString(),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 400,
                            child: Column(
                              children: [
                                ...List.generate(appProvider.subMenuLevels, (index) => index + 1)
                                    .map((e) => Container(
                                          decoration: BoxDecoration(border: Border.all(color: Colors.blueAccent)),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                child: Text('${item['title']}.item_$e.title'.tr(), textAlign: TextAlign.center),
                                              ),
                                              SizedBox(
                                                width: 100,
                                                child: Text(appProvider.resultsScreenTotalSubMEnu(item, e).toString()),
                                              ),
                                            ],
                                          ),
                                        ))
                                    .toList()
                              ],
                            ),
                          )
                        ],
                      ),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}
