import 'dart:io';

import 'package:gptbanq/Models/application.dart';
import 'package:gptbanq/utils/input_fields/custom_color.dart';
import 'package:gptbanq/utils/user_data_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:local_auth/local_auth.dart';

// ⬇️ Add this import
import '../../l10n/app_localizations.dart';

import '../../translation/dyn_text.dart';
import '../../utils/assets.dart';
import '../../utils/custom_style.dart';
import '../../widgets/buttons/default_back_button_widget.dart';
import '../../widgets/buttons/primary_button_widget.dart';

class TouchidScreen extends StatefulWidget {
  final String? userPin;

  const TouchidScreen({super.key, this.userPin});

  @override
  State<TouchidScreen> createState() => _TouchidScreenState();
}

class _TouchidScreenState extends State<TouchidScreen> {
  final LocalAuthentication _localAuthentication = LocalAuthentication();

  Future<void> _authorizeNow() async {
    final t = AppLocalizations.of(context)!;
    final canCheckBiometrics = await _localAuthentication.canCheckBiometrics;
    FocusScope.of(context).requestFocus(FocusNode());

    if (!canCheckBiometrics) return;

    final available = await _localAuthentication.getAvailableBiometrics();

    Future<void> onSuccess() async {
      UserDataManager().savePin(widget.userPin!);
      UserDataManager().saveIsUsingBiometricAuth('1');
      Application.isBioMetric = '1';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: DynText(t.faceIdReadySnack),
      ));
      Navigator.pushNamedAndRemoveUntil(context, "getPinScreen", (route) => false);
    }

    Future<void> onFail() async {
      UserDataManager().saveIsUsingBiometricAuth('0');
      Application.isBioMetric = '0';
    }

    if (Platform.isIOS) {
      // Face ID
      if (available.contains(BiometricType.face) ||
          available.contains(BiometricType.strong)) {
        final ok = await _localAuthentication.authenticate(
          localizedReason: t.activeTouchId,
          options: const AuthenticationOptions(stickyAuth: true),
        );
        ok ? await onSuccess() : await onFail();
      }
      // Touch ID
      else if (available.contains(BiometricType.fingerprint)) {
        final ok = await _localAuthentication.authenticate(
          localizedReason: t.activeTouchId,
          options: const AuthenticationOptions(stickyAuth: true),
        );
        ok ? await onSuccess() : await onFail();
      }
    } else {
      // Android: Face/Strong
      if (available.contains(BiometricType.strong) ||
          available.contains(BiometricType.face)) {
        final ok = await _localAuthentication.authenticate(
          localizedReason: t.activeTouchId,
          options: const AuthenticationOptions(stickyAuth: true),
        );
        ok ? await onSuccess() : await onFail();
      }
      // Android: Fingerprint
      else if (available.contains(BiometricType.fingerprint)) {
        final ok = await _localAuthentication.authenticate(
          localizedReason: t.activeTouchId,
          options: const AuthenticationOptions(
            stickyAuth: true,
            useErrorDialogs: true,
            biometricOnly: true,
          ),
        );
        ok ? await onSuccess() : await onFail();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: CustomColor.scaffoldBg,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          padding: const EdgeInsets.only(left: 16, right: 16, top: 40),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DefaultBackButtonWidget(onTap: () {
                          Navigator.pop(context);
                        }),
                        const SizedBox.shrink(),
                      ],
                    ),
                    Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: DynText(
                        t.touchIdTitle,
                        textAlign: TextAlign.center,
                        style: CustomStyle.loginVerifyTitleTextStyle,
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        StaticAssets.fingerprint,
                        height: 200,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Center(
                      child: DynText(
                        t.touchIdSubTitle1,
                        textAlign: TextAlign.center,
                        style: CustomStyle.setPinSubTitleTextStyle,
                      ),
                    ),
                    const SizedBox(height: 25),
                    // Center(
                    //   child: DynText(
                    //     t.touchIdSubTitle2,
                    //     textAlign: TextAlign.center,
                    //     style: CustomStyle.loginVerifySubTitleTextStyle,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 25),
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                UserDataManager().saveIsUsingBiometricAuth('0');
                Application.isBioMetric = '0';
                Navigator.pushNamedAndRemoveUntil(
                    context, "getPinScreen", (route) => false);
              },
              child: DynText(
                t.commonSkip,
                textAlign: TextAlign.center,
                style: CustomStyle.skipTextStyle,
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButtonWidget(
              onPressed: _authorizeNow,
              buttonText: t.commonConfirm,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
