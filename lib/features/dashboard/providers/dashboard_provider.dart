import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dashboard_repository.dart';
import '../models/dashboard_model.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository();
});

class DashboardNotifier extends StateNotifier<DashboardModel?> {
  DashboardNotifier(this.ref) : super(null);

  final Ref ref;

  Future<String?> loadDashboard() async {
    try {
      final response = await ref
          .read(dashboardRepositoryProvider)
          .getDashboard();

      // print({"response":response});
      state = DashboardModel.fromJson(
        response.data["data"],
      );
      // print({"state":state});
      return null;
    } on DioException catch (e) {
      // print({"Err":e});
      if (e.response != null) {
        return e.response?.data["message"] ??
            "Unable to load dashboard.";
      }

      return "Unable to connect to the server.";
    } catch (_err) {
      print({"Err":_err});
      return "Something went wrong.";
    }
  }
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardModel?>((ref) {
  return DashboardNotifier(ref);
});