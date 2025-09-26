import 'package:flutter/material.dart';
import 'propertycard.dart';
import 'property_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedLocation = 'All Locations';
  String _selectedPriceRange = 'All Prices';
  String _selectedPropertyType = 'All Types';

  final List<String> _locations = [
    'All Locations',
    'Hyderabad',
    'Bangalore',
    'Mumbai',
    'Delhi',
    'Chennai',
    'Kolkata',
  ];

  final List<String> _priceRanges = [
    'All Prices',
    'Under ₹10,000',
    '₹10,000 - ₹20,000',
    '₹20,000 - ₹30,000',
    'Above ₹30,000',
  ];

  final List<String> _propertyTypes = [
    'All Types',
    'Apartment',
    'Villa',
    'PG',
    'Studio',
    'House',
  ];

  List<Property> _filteredProperties = Property.sampleProperties;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterProperties);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterProperties() {
    setState(() {
      _filteredProperties = Property.sampleProperties.where((property) {
        final searchQuery = _searchController.text.toLowerCase();
        final matchesSearch = property.title.toLowerCase().contains(searchQuery) ||
            property.location.toLowerCase().contains(searchQuery) ||
            property.description?.toLowerCase().contains(searchQuery) == true;

        final matchesLocation = _selectedLocation == 'All Locations' ||
            property.location == _selectedLocation;

        final matchesType = _selectedPropertyType == 'All Types' ||
            property.propertyType == _selectedPropertyType;

        return matchesSearch && matchesLocation && matchesType;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Properties'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by location, property type, or keywords...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip('Location', _selectedLocation, _locations, (value) {
                  setState(() {
                    _selectedLocation = value;
                    _filterProperties();
                  });
                }),
                const SizedBox(width: 8),
                _buildFilterChip('Price', _selectedPriceRange, _priceRanges, (value) {
                  setState(() {
                    _selectedPriceRange = value;
                    _filterProperties();
                  });
                }),
                const SizedBox(width: 8),
                _buildFilterChip('Type', _selectedPropertyType, _propertyTypes, (value) {
                  setState(() {
                    _selectedPropertyType = value;
                    _filterProperties();
                  });
                }),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Results Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredProperties.length} properties found',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: _clearFilters,
                  child: const Text('Clear Filters'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Properties List
          Expanded(
            child: _filteredProperties.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No properties found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          'Try adjusting your search criteria',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredProperties.length,
                    itemBuilder: (context, index) {
                      final property = _filteredProperties[index];
                      return PropertyCard(
                        property: property,
                        imageAsset: property.imageAsset,
                        title: property.title,
                        location: property.location,
                        price: property.price,
                      );
                    },
                  ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    String selectedValue,
    List<String> options,
    Function(String) onChanged,
  ) {
    return PopupMenuButton<String>(
      itemBuilder: (context) => options.map((option) {
        return PopupMenuItem<String>(
          value: option,
          child: Text(option),
        );
      }).toList(),
      onSelected: onChanged,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(20),
          color: selectedValue == options.first ? Colors.blue : Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedValue,
              style: TextStyle(
                color: selectedValue == options.first ? Colors.white : Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              color: selectedValue == options.first ? Colors.white : Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _selectedLocation = 'All Locations';
      _selectedPriceRange = 'All Prices';
      _selectedPropertyType = 'All Types';
      _searchController.clear();
      _filteredProperties = Property.sampleProperties;
    });
  }
}
