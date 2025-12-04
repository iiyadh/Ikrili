import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AddPropertyScreen extends StatefulWidget {
  @override
  _AddPropertyScreenState createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Step 1: Basic Info
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _propertyType = 'Apartment';
  String _listingType = 'Rent';
  final _addressController = TextEditingController();

  // Step 2: Specifications
  final _priceController = TextEditingController();
  final _areaController = TextEditingController();
  final _bedroomsController = TextEditingController(text: '1');
  final _bathroomsController = TextEditingController(text: '1');
  final _yearBuiltController = TextEditingController();

  // Step 3: Features
  bool _isFurnished = false;
  bool _hasParking = false;
  bool _hasElevator = false;
  bool _hasPool = false;
  bool _hasGym = false;
  bool _hasGarden = false;
  bool _hasSecurity = false;
  bool _petFriendly = false;
  final List<String> _additionalFeatures = [];
  final _featuresController = TextEditingController();

  // Step 4: Media
  List<File> _images = [];
  final ImagePicker _picker = ImagePicker();

  // Step 5: Contact
  final _contactNameController = TextEditingController();
  final _contactPhoneController = TextEditingController();
  final _contactEmailController = TextEditingController();
  bool _showContactInfo = true;

  bool _isLoading = false;
  bool _saveAsDraft = false;

  final List<String> _propertyTypes = [
    'Apartment', 'House', 'Villa', 'Studio',
    'Commercial', 'Land', 'Townhouse', 'Penthouse'
  ];

  final List<String> _listingTypes = ['Rent', 'Sale'];

  Future<void> _pickImages() async {
    final pickedFiles = await _picker.pickMultiImage(
      imageQuality: 80,
      maxWidth: 1200,
    );

    if (pickedFiles.isNotEmpty) {
      setState(() {
        _images.addAll(pickedFiles.map((file) => File(file.path)));
      });
    }
  }

  Future<void> _takePhoto() async {
    final pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _images.add(File(pickedFile.path));
      });
    }
  }

  void _removeImage(int index) {
    setState(() => _images.removeAt(index));
  }

  void _nextStep() {
    if (_currentStep < 4) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
      setState(() => _currentStep++);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      setState(() => _currentStep--);
    }
  }

  void _submitProperty() {
    if (_formKey.currentState!.validate()) {
      if (_images.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please add at least one image')),
        );
        return;
      }

      setState(() => _isLoading = true);

      // Simulate API call
      Future.delayed(Duration(seconds: 2), () {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_saveAsDraft ? 'Saved as draft' : 'Property listed successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Property'),
        actions: [
          TextButton(
            onPressed: () {
              _saveAsDraft = true;
              _submitProperty();
            },
            child: Text('Save Draft', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            color: Colors.grey[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(5, (index) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    height: 4,
                    decoration: BoxDecoration(
                      color: index <= _currentStep ? Colors.blue : Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Steps Labels
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            color: Colors.grey[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStepLabel('Basic', 0),
                _buildStepLabel('Specs', 1),
                _buildStepLabel('Features', 2),
                _buildStepLabel('Media', 3),
                _buildStepLabel('Contact', 4),
              ],
            ),
          ),

          // Form Content
          Expanded(
            child: Form(
              key: _formKey,
              child: PageView(
                controller: _pageController,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  _buildStep1(),
                  _buildStep2(),
                  _buildStep3(),
                  _buildStep4(),
                  _buildStep5(),
                ],
              ),
            ),
          ),

          // Navigation Buttons
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _previousStep,
                      child: Text('Back'),
                    ),
                  ),
                if (_currentStep > 0) SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentStep == 4 ? _submitProperty : _nextStep,
                    child: Text(
                      _currentStep == 4
                          ? _isLoading ? 'Publishing...' : 'Publish Property'
                          : 'Continue',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepLabel(String label, int step) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: step == _currentStep ? Colors.blue : Colors.grey[300],
          ),
          child: Center(
            child: Text(
              '${step + 1}',
              style: TextStyle(
                color: step == _currentStep ? Colors.white : Colors.grey[700],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: step == _currentStep ? Colors.blue : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Basic Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: 'Property Title*',
              border: OutlineInputBorder(),
              hintText: 'e.g., Beautiful 3BHK Apartment',
            ),
            validator: (value) => value!.isEmpty ? 'Required' : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            decoration: InputDecoration(
              labelText: 'Description*',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            maxLines: 4,
            validator: (value) {
              if (value == null || value.isEmpty) return 'Required';
              if (value.length < 50) return 'Minimum 50 characters';
              return null;
            },
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField(
                  value: _propertyType,
                  decoration: InputDecoration(
                    labelText: 'Property Type',
                    border: OutlineInputBorder(),
                  ),
                  items: _propertyTypes.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (value) => setState(() => _propertyType = value.toString()),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField(
                  value: _listingType,
                  decoration: InputDecoration(
                    labelText: 'Listing Type',
                    border: OutlineInputBorder(),
                  ),
                  items: _listingTypes.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type));
                  }).toList(),
                  onChanged: (value) => setState(() => _listingType = value.toString()),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _addressController,
            decoration: InputDecoration(
              labelText: 'Complete Address*',
              border: OutlineInputBorder(),
            ),
            validator: (value) => value!.isEmpty ? 'Required' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Specifications',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: _priceController,
            decoration: InputDecoration(
              labelText: 'Price*',
              border: OutlineInputBorder(),
              prefixText: '\$ ',
              hintText: _listingType == 'Rent' ? 'Monthly rent' : 'Sale price',
            ),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'Required' : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _areaController,
            decoration: InputDecoration(
              labelText: 'Area (sq ft)*',
              border: OutlineInputBorder(),
              suffixText: 'sq ft',
            ),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'Required' : null,
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _bedroomsController,
                  decoration: InputDecoration(
                    labelText: 'Bedrooms',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _bathroomsController,
                  decoration: InputDecoration(
                    labelText: 'Bathrooms',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _yearBuiltController,
                  decoration: InputDecoration(
                    labelText: 'Year Built',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep3() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Features & Amenities',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text('Basic Features:', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildFeatureChip('Furnished', _isFurnished, (v) => setState(() => _isFurnished = v)),
              _buildFeatureChip('Parking', _hasParking, (v) => setState(() => _hasParking = v)),
              _buildFeatureChip('Elevator', _hasElevator, (v) => setState(() => _hasElevator = v)),
              _buildFeatureChip('Swimming Pool', _hasPool, (v) => setState(() => _hasPool = v)),
              _buildFeatureChip('Gym', _hasGym, (v) => setState(() => _hasGym = v)),
              _buildFeatureChip('Garden', _hasGarden, (v) => setState(() => _hasGarden = v)),
              _buildFeatureChip('Security', _hasSecurity, (v) => setState(() => _hasSecurity = v)),
              _buildFeatureChip('Pet Friendly', _petFriendly, (v) => setState(() => _petFriendly = v)),
            ],
          ),
          SizedBox(height: 20),
          Text('Additional Features:', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _featuresController,
                  decoration: InputDecoration(
                    hintText: 'Add custom feature...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  if (_featuresController.text.isNotEmpty) {
                    setState(() {
                      _additionalFeatures.add(_featuresController.text);
                      _featuresController.clear();
                    });
                  }
                },
                child: Text('Add'),
              ),
            ],
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _additionalFeatures.map((feature) {
              return Chip(
                label: Text(feature),
                onDeleted: () {
                  setState(() => _additionalFeatures.remove(feature));
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(String label, bool value, Function(bool) onChanged) {
    return FilterChip(
      label: Text(label),
      selected: value,
      onSelected: onChanged,
      checkmarkColor: Colors.white,
      selectedColor: Colors.blue,
    );
  }

  Widget _buildStep4() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Property Photos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Add clear photos of all rooms, exterior, and amenities',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 20),

          if (_images.isEmpty)
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library, size: 50, color: Colors.grey),
                    SizedBox(height: 10),
                    Text('No photos added yet'),
                  ],
                ),
              ),
            )
          else
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _images.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: FileImage(_images[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => _removeImage(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.close, size: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickImages,
                  icon: Icon(Icons.photo_library),
                  label: Text('Choose from Gallery'),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _takePhoto,
                  icon: Icon(Icons.camera_alt),
                  label: Text('Take Photo'),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            '* Minimum 3 photos required\n* Maximum 20 photos allowed\n* Recommended size: 1200x800 pixels',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildStep5() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'How would you like to be contacted?',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 20),
          SwitchListTile(
            title: Text('Show Contact Information'),
            subtitle: Text('Display your contact details on the listing'),
            value: _showContactInfo,
            onChanged: (value) => setState(() => _showContactInfo = value),
          ),
          SizedBox(height: 20),
          if (_showContactInfo) ...[
            TextFormField(
              controller: _contactNameController,
              decoration: InputDecoration(
                labelText: 'Contact Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _contactPhoneController,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
                prefixText: '+',
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _contactEmailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            Text(
              'Preview:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _contactNameController.text.isEmpty
                          ? '[Your Name]'
                          : _contactNameController.text,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _contactPhoneController.text.isEmpty
                          ? '[Phone Number]'
                          : '+${_contactPhoneController.text}',
                    ),
                    SizedBox(height: 4),
                    Text(
                      _contactEmailController.text.isEmpty
                          ? '[Email Address]'
                          : _contactEmailController.text,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}