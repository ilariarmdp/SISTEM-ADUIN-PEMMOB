import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatusChip extends StatelessWidget {
  final String status; // Baru | Diproses | Selesai | Dieskalasi
  const StatusChip(this.status, {super.key});

  Color get _warna {
    switch (status) {
      case 'Baru':
        return AppColors.baru;
      case 'Diproses':
        return AppColors.diproses;
      case 'Selesai':
        return AppColors.selesai;
      default:
        return AppColors.dieskalasi;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _warna.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(status,
          style: TextStyle(
              color: _warna, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}