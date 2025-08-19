import 'package:flutter/material.dart';
import '../utils/debouncer.dart';

class SearchInput extends StatefulWidget {
  final String? initial;
  final ValueChanged<String> onChanged;
  const SearchInput({super.key, this.initial, required this.onChanged});

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  late final TextEditingController _c;
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _c = TextEditingController(text: widget.initial ?? "");
    _debouncer = Debouncer(delay: const Duration(milliseconds: 400));
  }

  @override
  void dispose() {
    _c.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _c,
      textInputAction: TextInputAction.search,
      onChanged: (v) => _debouncer.run(() => widget.onChanged(v)),
      decoration: InputDecoration(
        hintText: "Search recipes (e.g., fried rice, pasta)",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        suffixIcon: _c.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _c.clear();
                  widget.onChanged("");
                  setState(() {});
                },
              )
            : null,
      ),
    );
  }
}
