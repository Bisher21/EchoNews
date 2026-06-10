
import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/core/models/source.dart';

import '../models/article_model.dart';
import '../utils/app_constants.dart';

class HiveStorage {
  static void initHive()  {
    Hive.initFlutter();
    Hive.registerAdapter(ArticleAdapter());
    Hive.registerAdapter(SourceAdapter());

  }
  Future<void> saveData<T>( String key, T value) async {
    var box = await Hive.openBox(AppConstants.localBox);
    await box.put(key, value);
  }

  Future<T> getData<T>(String key) async {
    var box = await Hive.openBox(AppConstants.localBox);
    return box.get(key);
  }

  Future<void> deleteData( String key) async {
    var box = await Hive.openBox(AppConstants.localBox);
    await box.delete(key);
  }
}
