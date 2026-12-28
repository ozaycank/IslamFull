import '../../domain/entities/religious_day_event.dart';
import '../../domain/repositories/religious_days_repository.dart';
import '../datasources/religious_days_local_data_source.dart';

class ReligiousDaysRepositoryImpl implements ReligiousDaysRepository {
  ReligiousDaysRepositoryImpl(this._localDataSource);

  final ReligiousDaysLocalDataSource _localDataSource;

  @override
  Future<ReligiousDaysCalendar> getCalendar() {
    return _localDataSource.loadCalendar();
  }
}
