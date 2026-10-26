import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.onChanged,
    this.initialValue = '',
    this.hint = 'Search products',
  });

  final ValueChanged<String> onChanged;
  final String initialValue;
  final String hint;

  @override
  State<AppSearchField> createState() => AppSearchFieldState();
}

class AppSearchFieldState extends State<AppSearchField> {
  late final _controller = TextEditingController(text: widget.initialValue);

  /// Sincronizare când textul e schimbat din afară (ex. "Clear filters").
  void setText(String value) {
    if (_controller.text != value) _controller.text = value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: (v) {
        setState(() {}); // pentru butonul de ștergere
        widget.onChanged(v);
      },
      textInputAction: TextInputAction.search,
      style: ts(14),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: ts(14, weight: 300, color: AppColors.grey),
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.grey),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear',
                icon: const Icon(Icons.close_rounded, size: 20),
                onPressed: () {
                  _controller.clear();
                  setState(() {});
                  widget.onChanged('');
                },
              ),
        filled: true,
        fillColor: AppColors.bannerBg,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
