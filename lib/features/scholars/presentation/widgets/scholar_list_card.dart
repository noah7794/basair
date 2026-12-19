import 'package:flutter/material.dart';

import '../../../../core/theme/basair_colors.dart';
import '../../domain/models/scholar.dart';

/// بطاقة تعرض معلومات مختصرة عن العالم.
class ScholarListCard extends StatelessWidget {
  final Scholar scholar;
  final VoidCallback? onTap;

  const ScholarListCard({
    super.key,
    required this.scholar,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BasairColors.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: BasairColors.divider,
            ),
          ),
          child: Row(
            children: [
              // صورة العالم.
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  scholar.imagePath,
                  width: 92,
                  height: 108,
                  fit: BoxFit.cover,

                  // تظهر هذه الصورة البديلة إذا تعذر تحميل الصورة.
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 92,
                      height: 108,
                      color: BasairColors.cream,
                      child: const Icon(
                        Icons.person_rounded,
                        size: 42,
                        color: BasairColors.primaryGreen,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 14),

              // معلومات العالم.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scholar.name,
                      style: const TextStyle(
                        color: BasairColors.mainText,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      scholar.specialty,
                      style: const TextStyle(
                        color: BasairColors.primaryGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      scholar.era,
                      style: const TextStyle(
                        color: BasairColors.secondaryText,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'عرض السيرة',
                          style: TextStyle(
                            color: BasairColors.gold,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(
                          Icons.arrow_back_rounded,
                          color: BasairColors.gold,
                          size: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
