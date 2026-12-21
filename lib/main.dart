import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/auth/data/repository/auth_repository_impl.dart';
import 'package:parkzoneadmin/features/auth/data/source/admin_source.dart';
import 'package:parkzoneadmin/features/auth/domain/repository/auth_repository.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/admin_login.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/admin_logout.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/get_current_admin.dart';
import 'package:parkzoneadmin/features/auth/presentation/provider/my_auth_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/repository/headadmin_dashboard_repo_impl.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/source/headadmin_dashboard_source.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/create_parking_admin_and_location.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_admin.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_parking_location.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_users.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/add_location_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/get_users_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/location_provider.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/data/repository/parkingadmin_dashboard_repo_impl.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/data/source/parkingadmin_dashboard_source.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_bookings.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_slots.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_slot.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_slot_status.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_booking_status.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_users_by_ids.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/booking_provider.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/slot_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/dashboard_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_all_bookings.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_admin_email.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_admin_name.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_location_coordinates.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_location_name.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/create_parking_admin_and_location.dart';
import 'package:parkzoneadmin/firebase_options.dart';
import 'package:parkzoneadmin/utils/route_helper.dart';
import 'package:parkzoneadmin/utils/web_theme.dart';
import 'package:provider/provider.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //AUTH PROVIDERS
        Provider<AuthSource>(create: (context) => AuthSource()),
        Provider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(context.read<AuthSource>()),
        ),
        Provider<AdminLogin>(
          create: (context) => AdminLogin(context.read<AuthRepository>()),
        ),
        Provider<AdminLogout>(
          create: (context) => AdminLogout(context.read<AuthRepository>()),
        ),
        Provider<GetCurrentAdmin>(
          create: (context) => GetCurrentAdmin(context.read<AuthRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) {
            final provider = MyAuthProvider(
              context.read<AdminLogin>(),
              context.read<AdminLogout>(),
              context.read<GetCurrentAdmin>(),
            );
            provider.initializeAuth();
            return provider;
          },
        ),

        //HEAD ADMIN DASHBOARD PROVIDERS
        Provider<HeadAdminDashboardSource>(create: (context) => HeadAdminDashboardSource()),
        Provider<HeadAdminDashboardRepo>(
          create: (context) =>
              HeadAdminDashboardRepoImpl(context.read<HeadAdminDashboardSource>()),
        ),
        Provider<GetAllBookings>(
          create: (context) => GetAllBookings(
            context.read<HeadAdminDashboardRepo>(),
          ),
        ),
        ChangeNotifierProvider<DashboardProvider>(
          create: (context) => DashboardProvider(
            context.read<GetAllBookings>(),
          ),
        ),

        Provider<CreateParkingAdminAndLocation>(
          create: (context) =>
              CreateParkingAdminAndLocation(context.read<HeadAdminDashboardRepo>()),
        ),
        Provider<CheckAdminEmail>(
          create: (context) =>
              CheckAdminEmail(context.read<HeadAdminDashboardRepo>()),
        ),
        Provider<CheckAdminName>(
          create: (context) =>
              CheckAdminName(context.read<HeadAdminDashboardRepo>()),
        ),
        Provider<CheckLocationName>(
          create: (context) =>
              CheckLocationName(context.read<HeadAdminDashboardRepo>()),
        ),
        Provider<CheckLocationCoordinates>(
          create: (context) =>
              CheckLocationCoordinates(context.read<HeadAdminDashboardRepo>()),
        ),
        ChangeNotifierProvider(
          create: (context) => AddLocationProvider(
            context.read<CreateParkingAdminAndLocation>(),
            context.read<CheckAdminEmail>(),
            context.read<CheckAdminName>(),
            context.read<CheckLocationName>(),
            context.read<CheckLocationCoordinates>(),
          ),
        ),

        Provider<GetParkingLocation>(
          create: (context) =>
              GetParkingLocation(context.read<HeadAdminDashboardRepo>()),
        ),
        Provider<GetAdmin>(
          create: (context) =>
              GetAdmin(context.read<HeadAdminDashboardRepo>()),
        ),
        ChangeNotifierProvider(
          create: (context) => LocationProvider(
            context.read<GetParkingLocation>(),
            context.read<GetAdmin>(),
          ),
        ),

        Provider<GetUsers>(
          create: (context) =>
              GetUsers(context.read<HeadAdminDashboardRepo>()),
        ),
        ChangeNotifierProvider(
          create: (context) => GetUsersProvider(
            context.read<GetUsers>(),
          ),
        ),


        // PARKING ADMIN PROVIDER
        Provider<ParkingAdminDashboardSource>(create: (context) => ParkingAdminDashboardSource()),
        Provider<ParkingAdminDashboardRepo>(
          create: (context) =>
              ParkingAdminDashboardRepoImpl(context.read<ParkingAdminDashboardSource>()),
        ),

        Provider<GetSlots>(
          create: (context) =>
              GetSlots(context.read<ParkingAdminDashboardRepo>()),
        ),
        Provider<UpdateSlot>(
          create: (context) =>
              UpdateSlot(context.read<ParkingAdminDashboardRepo>()),
        ),
        Provider<UpdateSlotStatus>(
          create: (context) =>
              UpdateSlotStatus(context.read<ParkingAdminDashboardRepo>()),
        ),
        ChangeNotifierProvider(
          create: (context) => SlotProvider(
            context.read<GetSlots>(),
            context.read<UpdateSlot>(),
            context.read<UpdateSlotStatus>()
          ),
        ),

        Provider<GetBookings>(
          create: (context) =>
              GetBookings(context.read<ParkingAdminDashboardRepo>()),
        ),
        Provider<UpdateBookingStatus>(
          create: (context) => UpdateBookingStatus(
            context.read<ParkingAdminDashboardRepo>(),
          ),
        ),
        Provider<GetUsersByIds>(
          create: (context) => GetUsersByIds(
            context.read<ParkingAdminDashboardRepo>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => BookingProvider(
            context.read<GetBookings>(),
            context.read<UpdateBookingStatus>(),
            context.read<GetUsersByIds>(),
          ),
        ),

      ],
      child: Consumer<MyAuthProvider>(
        builder: (context, authProvider, _) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: WebTheme.lightTheme,
            routerConfig: RouteHelper.router(authProvider),
            scaffoldMessengerKey: scaffoldMessengerKey,
          );
        },
      ),
    );
  }
}
