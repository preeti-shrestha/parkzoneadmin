import 'package:go_router/go_router.dart';
import 'package:parkzoneadmin/features/auth/presentation/pages/login_page.dart';
import 'package:parkzoneadmin/features/auth/presentation/pages/splash_page.dart';
import 'package:parkzoneadmin/features/auth/presentation/provider/my_auth_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/dashboard/dashboard_page.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/head_admin_dashboard_main.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/location/add_location_page.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/location/location_page.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/users/unverified_users_page.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/users/verified_users_page.dart';

import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/booking/completed_booking_page.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/booking/current_booking_page.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/booking/upcoming_booking_page.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/dashboard/parking_dashboard_page.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/parking_admin_dashboard_main.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/slots/update_slot_page.dart';
import 'package:parkzoneadmin/main.dart';

class RouteHelper {
  static GoRouter router(MyAuthProvider authProvider) {
    return GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: '/',
      refreshListenable: authProvider,
      redirect: (context, state) {
        final initialized = authProvider.initialized;
        final admin = authProvider.adminEntity;
        final currentPath = state.matchedLocation;

        final isSplash = currentPath == '/';
        final isLogin = currentPath == '/login';

        if (!initialized) {
          return isSplash ? null : '/';
        }

        if (admin == null) {
          return isLogin ? null : '/login';
        }

        final role = admin.adminRole;
        if (isLogin || isSplash) {
          if (role == 'headadmin') {
            return '/head-admin/dashboard';
          }
          if (role == 'parkingadmin') {
            return '/parking-admin/dashboard';
          }
        }
        if (role == 'headadmin' && currentPath.startsWith('/parking-admin')) {
          return '/head-admin/dashboard';
        }
        if (role == 'parkingadmin' && currentPath.startsWith('/head-admin')) {
          return '/parking-admin/dashboard';
        }

        return null;
      },

      routes: [
        //AUTH
        GoRoute(path: '/', builder: (context, state) => SplashPage()),
        GoRoute(path: '/login', builder: (context, state) => LoginPage()),

        // HEAD ADMIN DASHBOARD
        ShellRoute(
          builder: (context, state, child) {
            return HeadAdminDashboardMain(child: child);
          },
          routes: [
            GoRoute(
              path: '/head-admin',
              redirect: (_, _) => '/head-admin/dashboard',
            ),
            GoRoute(
              path: '/head-admin/dashboard',
              builder: (context, state) => DashboardPage(),
            ),
            GoRoute(
              path: '/head-admin/location',
              builder: (context, state) => LocationPage(),
            ),
            GoRoute(
              path: '/head-admin/add-location',
              builder: (context, state) => AddLocationPage(),
            ),
            GoRoute(
              path: '/head-admin/verified-users',
              builder: (context, state) => VerifiedUsersPage(),
            ),
            GoRoute(
              path: '/head-admin/unverified-users',
              builder: (context, state) => UnverifiedUsersPage(),
            ),
          ],
        ),

        // PARKING ADMIN DASHBOARD
        ShellRoute(
          builder: (context, state, child) {
            return ParkingAdminDashboardMain(child: child);
          },
          routes: [
            GoRoute(
              path: '/parking-admin',
              redirect: (_, _) => '/parking-admin/dashboard',
            ),
            GoRoute(
              path: '/parking-admin/dashboard',
              builder: (context, state) => ParkingDashboardPage(),
            ),
            GoRoute(
              path: '/parking-admin/current-booking',
              builder: (context, state) => CurrentBookingPage(),
            ),
            GoRoute(
              path: '/parking-admin/upcoming-booking',
              builder: (context, state) => UpcomingBookingPage(),
            ),
            GoRoute(
              path: '/parking-admin/completed-booking',
              builder: (context, state) => CompletedBookingPage(),
            ),
            GoRoute(
              path: '/parking-admin/update-slot',
              builder: (context, state) => UpdateSlotPage(),
            ),
          ],
        ),
      ],
    );
  }
}
