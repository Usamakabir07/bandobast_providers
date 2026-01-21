import "package:auto_route/annotations.dart";
import "package:auto_route/auto_route.dart";
import "package:bandobast_providers/app/common_widgets/app_logo.dart";
import "package:flutter/material.dart";
import "../../common_widgets/app_scaffold.dart";
import "widget/otp_verification_body.dart" show OtpVerificationBody;

@RoutePage()
class OtpVerificationPage extends StatelessWidget {
  const OtpVerificationPage({super.key, required this.phoneNumber});
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: const AppLogo(),
      body: OtpVerificationBody(phoneNumber: phoneNumber),
    );
  }
}
