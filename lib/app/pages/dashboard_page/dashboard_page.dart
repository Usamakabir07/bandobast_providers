import "package:auto_route/annotations.dart";
import "package:bandobast_providers/app/common_widgets/app_logo.dart";
import "package:bandobast_providers/app/pages/dashboard_page/widget/dashboard_side_bar.dart";
import "package:bandobast_providers/app/themes/app_colors.dart";
import "package:bandobast_providers/app/themes/app_styles.dart";
import "package:bandobast_providers/app/utils/dimensions.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../injectable/injectable.dart";
import "../../common_widgets/app_scaffold.dart";
import "../login_page/cubit/auth_cubit.dart";
import "widget/dashboard_page_body.dart";

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) => AppScaffold(
        canGoBack: false,
        showAppBar: true,
        backgroundColor: AppColors.roseWhite,
        drawer: const DashboardDrawer(),
        leadingIcon: Builder(
          builder: (context) => InkWell(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: const Icon(Icons.menu, color: Colors.black),
          ),
        ),
        actions: [
          Row(
            children: [
              const CircleAvatar(
                radius: radius6,
                backgroundColor: AppColors.seaGreen,
              ),
              const SizedBox(
                width: width4,
              ),
              Text(
                "Online",
                style: AppStyles.bodyMediumBold
                    .copyWith(color: AppColors.seaGreen),
              )
            ],
          ),
        ],
        title: const AppLogo(),
        body: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => getIt<AuthCubit>()),
          ],
          child: const DashboardPageBody(),
        ),
      );
}
