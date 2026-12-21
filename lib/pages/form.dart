import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../provider.dart';
import 'results_screen.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key, required this.appProvider});
  final Appprovider appProvider;

  @override
  Widget build(BuildContext context) {
    if (appProvider.selecteditem == null) return Container();

    return Form(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // if (appProvider.selectedMenu['title'] != 'results_screen')
          //   SizedBox(
          //     width: MediaQuery.of(context).size.width / 4,
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       mainAxisAlignment: MainAxisAlignment.start,
          //       children: [
          //         Container(
          //           padding: const EdgeInsets.all(10),
          //           color: Theme.of(context).primaryColor,
          //           width: double.infinity,
          //           child: Text(
          //             'choices'.tr(),
          //             textAlign: TextAlign.center,
          //             style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          //           ),
          //         ),
          //         ...List.generate(3, (index) => index + 1)
          //             .map((e) => Card(
          //                   child: ListTile(
          //                     onTap: () {
          //                       appProvider.setSelectedScale(e);
          //                     },
          //                     title: Text('> ${'${appProvider.getScale(e, appProvider.selectedMenu, appProvider.selecteditem)}'.tr()}'),
          //                   ),
          //                 ))
          //             .toList(),
          //       ],
          //     ),
          //   ),
          // const SizedBox(width: 30),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (appProvider.selectedMenu['title'] != 'results_screen')
                ...List.generate(3, (index) => index + 1).map((val) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        color: Theme.of(context).primaryColor,
                        width: double.infinity,
                        child: Text(
                          '${appProvider.getScale(val, appProvider.selectedMenu, appProvider.selecteditem)}'.tr(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      FormFields(
                        indexScale: val,
                        appProvider: appProvider,
                      ),
                    ],
                  );
                }).toList()
              else ...[
                // Container(
                //   padding: const EdgeInsets.all(10),
                //   color: Theme.of(context).primaryColor,
                //   width: double.infinity,
                //   child: Text(
                //     '${appProvider.selectedMenu['title']}'.tr(),
                //     textAlign: TextAlign.center,
                //     style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                //   ),
                // ),
                ResultsScreen(appProvider: appProvider),
              ]
            ],
          ))
        ],
      ),
    );
  }
}

class FormFields extends StatelessWidget {
  final Appprovider appProvider;
  final int indexScale;
  const FormFields({super.key, required this.appProvider, required this.indexScale});
  @override
  Widget build(BuildContext context) {
    // num total1 = appProvider.getTotalForScale(1, appProvider.selectedMenu, appProvider.selecteditem, returnDouble: true);
    // num total2 = appProvider.getTotalForScale(2, appProvider.selectedMenu, appProvider.selecteditem, returnDouble: true);
    // num total3 = appProvider.getTotalForScale(3, appProvider.selectedMenu, appProvider.selecteditem, returnDouble: true);
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${appProvider.getFieldName('numerator', indexScale)}'.tr(),
                      key: Key(appProvider.getFieldName('numerator', indexScale)),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Card(
                      child: TextFormField(
                        key: Key(appProvider.getFieldName('numerator', indexScale)),
                        initialValue: appProvider.getValue('numerator', indexScale),
                        keyboardType: const TextInputType.numberWithOptions(),
                        onChanged: (val) {
                          appProvider.setValue('numerator', indexScale, val);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${appProvider.getFieldName('denominator', indexScale)}'.tr(),
                      key: Key(appProvider.getFieldName('denominator', indexScale)),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Card(
                      child: TextFormField(
                        key: Key(appProvider.getFieldName('denominator', indexScale)),
                        initialValue: appProvider.getValue('denominator', indexScale),
                        keyboardType: const TextInputType.numberWithOptions(),
                        onChanged: (val) {
                          appProvider.setValue('denominator', indexScale, val);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${appProvider.getFieldName('percentage', indexScale)}'.tr(),
                      key: Key(appProvider.getFieldName('percentage', indexScale)),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Card(
                      child: TextFormField(
                        key: Key(appProvider.getFieldName('percentage', indexScale)),
                        initialValue: '0.33',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        onChanged: (val) {
                          appProvider.setValue('percentage', indexScale, val);
                        },
                      ),
                    ),
                    // if (total3 + total2 + total1 > 1)
                    //   Text(
                    //     'percentage_error'.tr(),
                    //     style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                    //   ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'total'.tr(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Card(
                        child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10.0),
                      child: Text(appProvider.getTotalForScale(indexScale, appProvider.selectedMenu, appProvider.selecteditem)),
                    )),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
