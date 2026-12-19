import 'package:flutter/material.dart';
import '../../../../core/theme/basair_colors.dart';

/// عنصر موحّد لقوائم صفحة «حسابي»، لتجنب تكرار التصميم.
class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: BasairColors.lightGold.withOpacity(0.30),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: BasairColors.primaryGreen, size: 23),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(
                      color: BasairColors.mainText,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    )),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(
                      color: BasairColors.secondaryText,
                      fontSize: 11,
                      height: 1.4,
                    )),
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ] else
                const Icon(Icons.chevron_left_rounded,
                    color: BasairColors.gold, size: 23),
            ],
          ),
        ),
      ),
    );
  }
}
