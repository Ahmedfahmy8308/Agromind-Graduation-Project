/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2D6B3E);

class InputDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final IconData icon;
  final double iconSize;
  final ValueChanged<String?> onChanged;

  const InputDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.icon,
    this.iconSize = 18,
    required this.onChanged,
  });

  Future<void> _openSearchablePicker(BuildContext context) async {
    String query = '';

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0D2B1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filteredItems =
                items
                    .where(
                      (item) =>
                          item.toLowerCase().contains(query.toLowerCase()),
                    )
                    .toList();

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 14,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: SizedBox(
                  height: 420,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Search and select',
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        onChanged: (v) => setModalState(() => query = v),
                        style: GoogleFonts.dmSans(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Type to search...',
                          hintStyle: GoogleFonts.dmSans(
                            color: _kSubtle,
                            fontSize: 13,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: _kSubtle,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF122E1A),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: _kFieldBorder),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: _kFieldBorder),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: _kSubtle,
                              width: 1.2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child:
                            filteredItems.isEmpty
                                ? Center(
                                  child: Text(
                                    'No results found',
                                    style: GoogleFonts.dmSans(
                                      color: _kSubtle,
                                      fontSize: 13,
                                    ),
                                  ),
                                )
                                : ListView.separated(
                                  itemCount: filteredItems.length,
                                  separatorBuilder:
                                      (_, __) => const Divider(
                                        height: 1,
                                        color: _kFieldBorder,
                                      ),
                                  itemBuilder: (context, index) {
                                    final item = filteredItems[index];
                                    final isSelected = item == value;

                                    return ListTile(
                                      dense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 4,
                                          ),
                                      title: Text(
                                        item,
                                        style: GoogleFonts.dmSans(
                                          color:
                                              isSelected
                                                  ? Colors.white
                                                  : _kSubtle,
                                          fontWeight:
                                              isSelected
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                        ),
                                      ),
                                      trailing:
                                          isSelected
                                              ? const Icon(
                                                Icons.check_rounded,
                                                color: _kSubtle,
                                              )
                                              : null,
                                      onTap: () => Navigator.pop(context, item),
                                    );
                                  },
                                ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    if (selected != null) {
      onChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _openSearchablePicker(context),
        child: Ink(
          decoration: BoxDecoration(
            color: _kFieldBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _kFieldBorder, width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Icon(icon, color: _kSubtle, size: iconSize),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    value ?? 'Select option',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: _kSubtle,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
