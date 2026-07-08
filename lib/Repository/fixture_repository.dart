import 'package:flive/services/fixture_service.dart';
import '../models/fixture_model.dart';

class FixtureRepository {
  // The repository uses the service to retrieve data from the API.
  final FixtureService _fixtureService = FixtureService();

  /// Retrieves all fixtures scheduled for the given date.

  Future<List<FixtureModel>> getFixtures({required DateTime date}) async {
    /// Fetches data from the API.
    final response = await _fixtureService.getFixtures(data: date);
    
    /// Extract the fixtures list from the JSON response.
    final fixtures = response.data['response'] as List;
  
    // 3- Map each JSON object to a FixtureModel.
    return fixtures
        .map(
          (fixture) => FixtureModel.fromJson(fixture as Map<String, dynamic>),
        )
        .toList();
  }
}
