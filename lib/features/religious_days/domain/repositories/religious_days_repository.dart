import '../entities/religious_day_event.dart';

abstract class ReligiousDaysRepository {
  Future<ReligiousDaysCalendar> getCalendar();
}
