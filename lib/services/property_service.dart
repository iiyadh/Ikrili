import '../database/database_helper.dart';
import '../models/property_model.dart';
import '../models/favorite_model.dart';

class PropertyService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Create a new property
  Future<Map<String, dynamic>> createProperty(Property property) async {
    try {
      final now = DateTime.now();
      final propertyToCreate = property.copyWith(
        createdAt: now,
        updatedAt: now,
      );
      final id = await _db.createProperty(propertyToCreate);
      
      return {
        'success': true,
        'message': 'Property created successfully',
        'propertyId': id
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to create property: $e'};
    }
  }

  // Get property by ID
  Future<Property?> getPropertyById(int id) async {
    try {
      final property = await _db.getPropertyById(id);
      if (property != null) {
        // Increment view count
        await _db.incrementPropertyViewCount(id);
      }
      return property;
    } catch (e) {
      return null;
    }
  }

  // Get all properties
  Future<List<Property>> getAllProperties() async {
    try {
      return await _db.getAllProperties();
    } catch (e) {
      return [];
    }
  }

  // Get properties by owner
  Future<List<Property>> getPropertiesByOwner(int ownerId) async {
    try {
      return await _db.getPropertiesByOwner(ownerId);
    } catch (e) {
      return [];
    }
  }

  // Get featured properties
  Future<List<Property>> getFeaturedProperties() async {
    try {
      return await _db.getFeaturedProperties();
    } catch (e) {
      return [];
    }
  }

  // Search properties with filters
  Future<List<Property>> searchProperties({
    String? location,
    String? type,
    double? minPrice,
    double? maxPrice,
    int? minBedrooms,
    int? maxBedrooms,
  }) async {
    try {
      return await _db.searchProperties(
        location: location,
        type: type,
        minPrice: minPrice,
        maxPrice: maxPrice,
        minBedrooms: minBedrooms,
        maxBedrooms: maxBedrooms,
      );
    } catch (e) {
      return [];
    }
  }

  // Update property
  Future<Map<String, dynamic>> updateProperty(Property property) async {
    try {
      final updatedProperty = property.copyWith(updatedAt: DateTime.now());
      await _db.updateProperty(updatedProperty);
      
      return {'success': true, 'message': 'Property updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update property: $e'};
    }
  }

  // Delete property
  Future<Map<String, dynamic>> deleteProperty(int id) async {
    try {
      await _db.deleteProperty(id);
      
      return {'success': true, 'message': 'Property deleted successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to delete property: $e'};
    }
  }

  // Toggle property availability
  Future<Map<String, dynamic>> toggleAvailability(Property property) async {
    try {
      final updated = property.copyWith(
        isAvailable: !property.isAvailable,
        updatedAt: DateTime.now(),
      );
      await _db.updateProperty(updated);
      
      return {'success': true, 'message': 'Availability updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update availability: $e'};
    }
  }

  // Add property to favorites
  Future<Map<String, dynamic>> addToFavorites(int userId, int propertyId) async {
    try {
      // Check if already favorited
      final isFav = await _db.isFavorite(userId, propertyId);
      if (isFav) {
        return {'success': false, 'message': 'Property already in favorites'};
      }

      final favorite = Favorite(
        userId: userId,
        propertyId: propertyId,
        createdAt: DateTime.now(),
      );
      await _db.addFavorite(favorite);
      
      return {'success': true, 'message': 'Added to favorites'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to add to favorites: $e'};
    }
  }

  // Remove property from favorites
  Future<Map<String, dynamic>> removeFromFavorites(int userId, int propertyId) async {
    try {
      await _db.removeFavorite(userId, propertyId);
      
      return {'success': true, 'message': 'Removed from favorites'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to remove from favorites: $e'};
    }
  }

  // Check if property is favorited
  Future<bool> isFavorite(int userId, int propertyId) async {
    try {
      return await _db.isFavorite(userId, propertyId);
    } catch (e) {
      return false;
    }
  }

  // Get user's favorite properties
  Future<List<Property>> getFavoriteProperties(int userId) async {
    try {
      return await _db.getFavoriteProperties(userId);
    } catch (e) {
      return [];
    }
  }
}
