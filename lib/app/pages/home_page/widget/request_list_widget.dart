import 'package:bandobast_providers/app/common_widgets/app_elevated_button.dart';
import 'package:bandobast_providers/app/themes/app_colors.dart';
import 'package:bandobast_providers/app/themes/app_styles.dart';
import 'package:bandobast_providers/app/utils/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class RequestListWidget extends HookWidget {
  const RequestListWidget({super.key, required this.showRequests});
  final ValueNotifier<bool> showRequests;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder: (context, index) {
        return _buildRequestCard(index: index);
      },
    );
  }

  Widget _buildRequestCard({required int index}) {
    return Card(
      elevation: elevation1,
      // color: AppColors.iceberg,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: padding12,
          vertical: padding12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.history,
                  color: AppColors.boulder,
                ),
                Text(
                  " ${20 + index} mins",
                  style: AppStyles.titleMediumBold.copyWith(
                      fontWeight: FontWeight.w700, color: AppColors.boulder),
                ),
              ],
            ),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.seaGreen,
                backgroundImage: NetworkImage(
                  "https://www.pakp.gov.pk/wp-content/uploads/2024/02/Ali-Amin-Gandapur.jpg",
                ),
              ),
              horizontalTitleGap: padding8,
              title: Text(
                "Ali Amin ${index + 1}",
                style: AppStyles.bodyLargeBold
                    .copyWith(fontWeight: FontWeight.w700),
              ),
              trailing: Text(
                "PKR 530",
                style: AppStyles.titleMediumBold.copyWith(
                    fontWeight: FontWeight.w700, color: AppColors.seaGreen),
              ),
              subtitle: Row(
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: iconSize16,
                        color: AppColors.gamboge,
                      ),
                      Icon(
                        Icons.star_rounded,
                        size: iconSize16,
                        color: AppColors.gamboge,
                      ),
                      Icon(
                        Icons.star_rounded,
                        size: iconSize16,
                        color: AppColors.gamboge,
                      ),
                      Icon(
                        Icons.star_rounded,
                        size: iconSize16,
                        color: AppColors.gamboge,
                      ),
                      Icon(
                        Icons.star_border_rounded,
                        size: iconSize16,
                        color: AppColors.gamboge,
                      ),
                    ],
                  ),
                  Text(
                    " 4.7 (189)",
                    style: AppStyles.labelMedium,
                  )
                ],
              ),
            ),
            AppElevatedButton(onPressed: () {}, text: 'Review Offer'),
          ],
        ),
      ),
    );
  }
}
