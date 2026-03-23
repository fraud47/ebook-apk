//

import 'package:chipper/features/dashboard/presentation/providers/state/dashboard_notifier.dart';
import 'package:chipper/features/dashboard/presentation/providers/state/dashboard_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/providers/dashboard_providers.dart';



final dashboardNotifierProvider = NotifierProvider<DashboardNotifier, DashboardState>(
  DashboardNotifier.new,
);