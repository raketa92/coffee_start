import 'package:flutter/material.dart';

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final _searchController = TextEditingController();
  List<String> _searchSuggestions = [];
  bool _showSuggestions = false;

  final List<String> _mockData = [
    'Coffee',
    'Espresso',
    'Latte',
    'Cappuccino',
    'Mocha',
    'Americano',
  ];

  void _onSearchTextChanged(String query) {
    if (query.isEmpty) {
      setState(() => _showSuggestions = false);
      return;
    }

    setState(() {
      _searchSuggestions = _mockData
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _showSuggestions = _searchSuggestions.isNotEmpty;
    });
  }

  void _onSuggestionTap(String selectedItem) {
    setState(() => _showSuggestions = false);
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => DetailPage(item: selectedItem),
    //   ),
    // );
  }

  void _onSearchSubmitted(String query) {
    setState(() => _showSuggestions = false);
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => SearchPage(query: query),
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return _buildSearchBar();
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      child: Column(
        children: [
          SizedBox(
            height: 54,
            child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(14),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchTextChanged,
                  onSubmitted: _onSearchSubmitted,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Search...",
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.filter_list),
                      onPressed: () {
                        // TODO: Open filter modal
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white24,
                  ),
                )),
          ),
          if (_showSuggestions) _buildSearchSuggestions(),
        ],
      ),
    );
  }

  Widget _buildSearchSuggestions() {
    return Container(
      margin: const EdgeInsets.only(top: 5),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: _searchSuggestions
            .map((suggestion) => ListTile(
                  title: Text(suggestion),
                  onTap: () => _onSuggestionTap(suggestion),
                ))
            .toList(),
      ),
    );
  }
}
