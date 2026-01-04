import 'package:flutter/material.dart';
class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color.fromARGB(179, 15, 15, 15)),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              cursorColor: Colors.black,
              style: const TextStyle(color: Color.fromARGB(255, 10, 10, 10)),
              decoration: const InputDecoration(
                hintText: "Search city",
                border: InputBorder.none,
              ),
              onSubmitted: (_) => onSearch(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, size: 28),
            onPressed: onSearch,
          ),
        ],
      ),
    );
  }
}
