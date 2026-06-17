import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../home/home_screen.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_image.dart';

class Login extends StatefulWidget {
  static String routeName = "./Login";
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _isSigningIn = false;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'profile',
      'email',
    ],
  );

  @override
  void initState() {
    super.initState();
    _handleSignOut();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: AppColors.light,
        statusBarIconBrightness: Brightness.dark));
    return WillPopScope(
      onWillPop: () {
        SystemChannels.platform.invokeMethod('SystemNavigator.pop');
        return Future.value(false);
      },
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColors.light,
          body: SafeArea(
              child: Container(
                  // color: AppColor.secondaryColor,
                  width: MediaQuery.of(context).size.width * 100 / 100,
                  height: MediaQuery.of(context).size.height * 100 / 100,
                  // decoration: const BoxDecoration(
                  //     image: DecorationImage(
                  //   image: AssetImage(AppImage.cartIcon),
                  //   fit: BoxFit.fill,
                  // )),
                  child: Column(
                    children: [
                      // const NoInternetBanner(),
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                            5 /
                                            100,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //       builder: (context) => TextScreen()),
                                      // );
                                    },
                                    child: Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                50 /
                                                100,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                15 /
                                                100,
                                        child: Image.asset(
                                          AppImage.cartIcon,
                                          fit: BoxFit.contain,
                                        )),
                                  ),
                                  SizedBox(
                                    height:
                                        MediaQuery.of(context).size.height *
                                            4 /
                                            100,
                                  ),
                                  Container(
                                    width: MediaQuery.of(context).size.width *
                                        90 /
                                        100,
                                    child: Text(
                                      "Sign-in",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 32,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              4 /
                                              100),

                                  SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              2 /
                                              100),
                                  Container(
                                    // color: Colors.red,
                                    width: MediaQuery.of(context).size.width *
                                        40 /
                                        100,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: _isSigningIn
                                              ? null
                                              : () => _handleSignIn(),
                                          child: Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                15 /
                                                100,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                15 /
                                                100,
                                            child: Image.asset(
                                                AppImage.googleIcon),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    9 /
                                                    100),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // SizedBox(
                            //     height: MediaQuery.of(context).size.height *
                            //         1 /
                            //         100),
                          ],
                        ),
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 1 / 100),
                    ],
                  ))),
        ),
      ),
    );
  }

  Future<void> _handleSignOut() => _googleSignIn.signOut();

  void _goToHomeScreen() {
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
      (route) => false,
    );
  }

  void _showLoginMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _handleSignIn() async {
    setState(() {
      _isSigningIn = true;
    });

    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();

      if (!mounted) {
        return;
      }

      if (account == null) {
        _showLoginMessage("Google login cancelled");
        return;
      }

      debugPrint("Google login success: ${account.email}");
      _goToHomeScreen();
    } catch (error) {
      debugPrint("Google sign-in error: $error");
      if (mounted) {
        _showLoginMessage("Google login failed: $error");
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSigningIn = false;
        });
      }
    }
  }
}
