import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/account/presentation/manager/account_bloc.dart';
import 'package:makalatura/features/account/presentation/manager/account_event.dart';

class SettingsOptionsWidget extends StatelessWidget {
  final String cardNumber;
  final String cardType;
  final bool isMain;
  final BuildContext myContext;

  const SettingsOptionsWidget({
    super.key,
    required this.cardNumber,
    required this.cardType,
    required this.isMain,
    required this.myContext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.star_outline, color: AppColors.primary),
            ),
            title: const Text(
              'Сделать основной',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              // TODO: Implement make primary card logic
              Navigator.pop(context);
            },
          ),
          Divider(color: Colors.grey[200], height: 1),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.edit_outlined, color: AppColors.primary),
            ),
            title: const Text(
              'Изменить название',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            onTap: () {
              // TODO: Implement rename card logic
              Navigator.pop(context);
            },
          ),
          Divider(color: Colors.grey[200], height: 1),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.red),
            ),
            title: const Text(
              'Удалить карту',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
            ),
            onTap: () {
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: Colors.white,
                  title: const Text('Удалить карту'),
                  content: const Text(
                    'Вы действительно хотите удалить эту карту?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Отмена'),
                    ),
                    TextButton(
                      onPressed: () {
                        myContext.read<AccountBloc>().add(DeleteCard());
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Удалить',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
