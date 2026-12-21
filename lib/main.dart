import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as firebaseAuth;
import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sherif_nagy/pages/home.dart';
import 'package:sherif_nagy/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  firebaseAuth.FirebaseUIAuth.configureProviders([firebaseAuth.EmailAuthProvider()]);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Appprovider()),
      ],
      child: EasyLocalization(
          useOnlyLangCode: true,
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'lib/assets/lang',
          fallbackLocale: const Locale('ar'),
          startLocale: const Locale('ar'),
          child: const MyApp()),
    ),
  );
}

class LabelOverrides extends DefaultLocalizations {
  const LabelOverrides();

  @override
  String get emailInputLabel => 'البريد الإلكتروني';

  @override
  String get passwordInputLabel => 'كلمة المرور';
  @override
  String get signInActionText => 'الدخول';

  @override
  String get forgotPasswordButtonLabel => '';
  @override
  String get signInText => 'تسجيل الدخول';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100),
      child: MaterialApp(
        navigatorKey: Appprovider.navKey,
        localizationsDelegates: [
          FirebaseUILocalizations.withDefaultOverrides(const LabelOverrides()),
          ...context.localizationDelegates,
        ],
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const LoginPage(),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return firebaseAuth.SignInScreen(
      actions: [
        firebaseAuth.AuthStateChangeAction<firebaseAuth.SignedIn>(
          (context, state) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (xntx) => const HomePAge()));
          },
        ),
      ],
      // provider: emailLinkProviderConfig,
      headerMaxExtent: 200,
      oauthButtonVariant: firebaseAuth.OAuthButtonVariant.icon_and_text,
      showAuthActionSwitch: false,
    );
  }
}
