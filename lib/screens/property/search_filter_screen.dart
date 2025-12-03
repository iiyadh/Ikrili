import 'package:flutter/material.dart';

class SearchFilterScreen extends StatefulWidget {
  final Map<String, dynamic>? currentFilters;

  SearchFilterScreen({this.currentFilters});

  @override
  _SearchFilterScreenState createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  final _searchController = TextEditingController();
  String _selectedLocation = '';
  String _propertyType = 'Any';
  String _listingType = 'Any';
  RangeValues _priceRange = RangeValues(0, 10000);
  RangeValues _areaRange = RangeValues(0, 5000);
  int _bedrooms = 0;
  int _bathrooms = 0;
  List<String> _selectedAmenities = [];
  String _sortBy = 'relevance';
  bool _isVerifiedOnly = false;
  bool _hasPhotosOnly = false;
  bool _isNegotiable = false;

  final List<String> _locations = [
    'New York',
    'Los Angeles',
    'Chicago',
    'Miami',
    'San Francisco',
    'Boston',
    'Seattle',
    'Austin',
  ];

  final List<String> _propertyTypes = [
    'Any',
    'Apartment',
    'House',
    'Villa',
    'Studio',
    'Commercial',
    'Land',
  ];

  final List<String> _listingTypes = ['Any', 'Rent', 'Sale'];

  final List<String> _amenities = [
    'Parking',
    'Elevator',
    'Pool',
    'Gym',
    'Garden',
    'Security',
    'Pet Friendly',
    'Furnished',
    'Air Conditioning',
    'Heating',
    'Laundry',
  ];

  final Map<String, String> _sortOptions = {
    'relevance': 'Relevance',
    'price_low': 'Price: Low to High',
    'price_high': 'Price: High to Low',
    'newest': 'Newest First',
    'oldest': 'Oldest First',
    'area_large': 'Largest Area',
    'popular': 'Most Popular',
  };

  @override
  void initState() {
    super.initState();
    _loadCurrentFilters();
  }

  void _loadCurrentFilters() {
    if (widget.currentFilters != null) {
      setState(() {
        _selectedLocation = widget.currentFilters!['location'] ?? '';
        _propertyType = widget.currentFilters!['propertyType'] ?? 'Any';
        _listingType = widget.currentFilters!['listingType'] ?? 'Any';
        _priceRange = RangeValues(
          widget.currentFilters!['minPrice']?.toDouble() ?? 0,
          widget.currentFilters!['maxPrice']?.toDouble() ?? 10000,
        );
        _areaRange = RangeValues(
          widget.currentFilters!['minArea']?.toDouble() ?? 0,
          widget.currentFilters!['maxArea']?.toDouble() ?? 5000,
        );
        _bedrooms = widget.currentFilters!['bedrooms'] ?? 0;
        _bathrooms = widget.currentFilters!['bathrooms'] ?? 0;
        _selectedAmenities = List<String>.from(widget.currentFilters!['amenities'] ?? []);
        _sortBy = widget.currentFilters!['sortBy'] ?? 'relevance';
        _isVerifiedOnly = widget.currentFilters!['verifiedOnly'] ?? false;
        _hasPhotosOnly = widget.currentFilters!['hasPhotosOnly'] ?? false;
        _isNegotiable = widget.currentFilters!['negotiable'] ?? false;
      });
    }
  }

  Map<String, dynamic> _getFilters() {
    return {
      'searchQuery': _searchController.text,
      'location': _selectedLocation,
      'propertyType': _propertyType == 'Any' ? null : _propertyType,
      'listingType': _listingType == 'Any' ? null : _listingType,
      'minPrice': _priceRange.start.toInt(),
      'maxPrice': _priceRange.end.toInt(),
      'minArea': _areaRange.start.toInt(),
      'maxArea': _areaRange.end.toInt(),
      'bedrooms': _bedrooms,
      'bathrooms': _bathrooms,
      'amenities': _selectedAmenities,
      'sortBy': _sortBy,
      'verifiedOnly': _isVerifiedOnly,
      'hasPhotosOnly': _hasPhotosOnly,
      'negotiable': _isNegotiable,
    };
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedLocation = '';
      _propertyType = 'Any';
      _listingType = 'Any';
      _priceRange = RangeValues(0, 10000);
      _areaRange = RangeValues(0, 5000);
      _bedrooms = 0;
      _bathrooms = 0;
      _selectedAmenities = [];
      _sortBy = 'relevance';
      _isVerifiedOnly = false;
      _hasPhotosOnly = false;
      _isNegotiable = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search & Filter'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.pop(context, _getFilters());
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search properties...',
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () => _searchController.clear(),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            // Location
            _buildSection(
              title: 'Location',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _locations.map((location) {
                  return ChoiceChip(
                    label: Text(location),
                    selected: _selectedLocation == location,
                    onSelected: (selected) {
                      setState(() => _selectedLocation = selected ? location : '');
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            // Property Type
            _buildSection(
              title: 'Property Type',
              child: Wrap(
                spacing: 8,
                children: _propertyTypes.map((type) {
                  return ChoiceChip(
                    label: Text(type),
                    selected: _propertyType == type,
                    onSelected: (selected) {
                      setState(() => _propertyType = type);
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            // Listing Type
            _buildSection(
              title: 'Listing Type',
              child: Wrap(
                spacing: 8,
                children: _listingTypes.map((type) {
                  return ChoiceChip(
                    label: Text(type),
                    selected: _listingType == type,
                    onSelected: (selected) {
                      setState(() => _listingType = type);
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            // Price Range
            _buildSection(
              title: 'Price Range: \$${_priceRange.start.toInt()} - \$${_priceRange.end.toInt()}',
              child: RangeSlider(
                values: _priceRange,
                min: 0,
                max: 20000,
                divisions: 40,
                labels: RangeLabels(
                  '\$${_priceRange.start.toInt()}',
                  '\$${_priceRange.end.toInt()}',
                ),
                onChanged: (values) {
                  setState(() => _priceRange = values);
                },
              ),
            ),
            SizedBox(height: 20),

            // Area Range
            _buildSection(
              title: 'Area Range: ${_areaRange.start.toInt()} - ${_areaRange.end.toInt()} sq ft',
              child: RangeSlider(
                values: _areaRange,
                min: 0,
                max: 10000,
                divisions: 50,
                labels: RangeLabels(
                  '${_areaRange.start.toInt()} sq ft',
                  '${_areaRange.end.toInt()} sq ft',
                ),
                onChanged: (values) {
                  setState(() => _areaRange = values);
                },
              ),
            ),
            SizedBox(height: 20),

            // Bedrooms & Bathrooms
            Row(
              children: [
                Expanded(
                  child: _buildSection(
                    title: 'Bedrooms',
                    child: DropdownButton<int>(
                      value: _bedrooms,
                      isExpanded: true,
                      items: [
                        DropdownMenuItem(value: 0, child: Text('Any')),
                        ...List.generate(5, (index) {
                          final count = index + 1;
                          return DropdownMenuItem(
                            value: count,
                            child: Text(count == 5 ? '5+' : '$count'),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() => _bedrooms = value!);
                      },
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: _buildSection(
                    title: 'Bathrooms',
                    child: DropdownButton<int>(
                      value: _bathrooms,
                      isExpanded: true,
                      items: [
                        DropdownMenuItem(value: 0, child: Text('Any')),
                        ...List.generate(4, (index) {
                          final count = index + 1;
                          return DropdownMenuItem(
                            value: count,
                            child: Text(count == 4 ? '4+' : '$count'),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() => _bathrooms = value!);
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Amenities
            _buildSection(
              title: 'Amenities',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _amenities.map((amenity) {
                  return FilterChip(
                    label: Text(amenity),
                    selected: _selectedAmenities.contains(amenity),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedAmenities.add(amenity);
                        } else {
                          _selectedAmenities.remove(amenity);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            // Sort By
            _buildSection(
              title: 'Sort By',
              child: DropdownButton<String>(
                value: _sortBy,
                isExpanded: true,
                items: _sortOptions.entries.map((entry) {
                  return DropdownMenuItem(
                    value: entry.key,
                    child: Text(entry.value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _sortBy = value!);
                },
              ),
            ),
            SizedBox(height: 20),

            // Advanced Filters
            _buildSection(
              title: 'Advanced Filters',
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text('Verified Properties Only'),
                    subtitle: Text('Show only verified listings'),
                    value: _isVerifiedOnly,
                    onChanged: (value) => setState(() => _isVerifiedOnly = value),
                  ),
                  SwitchListTile(
                    title: Text('With Photos Only'),
                    subtitle: Text('Show only properties with photos'),
                    value: _hasPhotosOnly,
                    onChanged: (value) => setState(() => _hasPhotosOnly = value),
                  ),
                  SwitchListTile(
                    title: Text('Negotiable Price'),
                    subtitle: Text('Show only properties with negotiable price'),
                    value: _isNegotiable,
                    onChanged: (value) => setState(() => _isNegotiable = value),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _resetFilters,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Reset All'),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, _getFilters());
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        child,
      ],
    );
  }
}