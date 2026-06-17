import '../story_bundle.dart';

abstract class IStoryRepository {
  Future<List<StoryBundle>> getStories();
}
