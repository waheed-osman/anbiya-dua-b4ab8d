import '../models/prophet_dua.dart';
import 'prophets_data.dart';

class AppDatabase {
  static List<ProphetInfo> get prophets => ProphetsData.prophets;
  static List<ProphetDua> get allDuas => ProphetsData.allDuas;
}
