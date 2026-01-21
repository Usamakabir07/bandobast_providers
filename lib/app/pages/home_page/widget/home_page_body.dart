import 'package:bandobast_providers/app/pages/home_page/widget/request_list_widget.dart';
import 'package:bandobast_providers/app/themes/app_colors.dart';
import 'package:bandobast_providers/app/themes/app_styles.dart';
import 'package:bandobast_providers/app/utils/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class HomePageBody extends HookWidget {
  const HomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    final showRequests = useState(true);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Explore the requests',
            style: AppStyles.bodyMediumBold.copyWith(color: AppColors.aquaDeep),
          ),
          const SizedBox(
            height: height10,
          ),
          RequestListWidget(
            showRequests: showRequests,
          ),
        ],
      ),
    );
  }
}
