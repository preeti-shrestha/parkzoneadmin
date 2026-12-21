import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parkzoneadmin/features/auth/presentation/provider/my_auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:sidebarx/sidebarx.dart';

class HeadAdminDashboardMain extends StatefulWidget {
  final Widget child;
  const HeadAdminDashboardMain({super.key, required this.child});

  @override
  State<HeadAdminDashboardMain> createState() => _HeadAdminDashboardMainState();
}

class _HeadAdminDashboardMainState extends State<HeadAdminDashboardMain> {
  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  void _go(String path){
    context.go(path);
  }
  int _getIndexFromLocation(String location){
    if(location.contains('/dashboard')) return 0;
    if(location.contains('/location')) return 1;
    if(location.contains('/add-location')) return 2;
    if(location.contains('/verified-users')) return 3;
    if(location.contains('/unverified-users')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;

    final location=GoRouterState.of(context).uri.toString();
    final selectedIndex = _getIndexFromLocation(location);
    _controller.selectIndex(selectedIndex);
    if (width < 1000 && _controller.extended) {
      _controller.setExtended(false);
    } else if (width >= 1000 && !_controller.extended) {
      _controller.setExtended(true);
    }
    return Scaffold(
      body: Row(
        children: [
          SidebarX(
            controller: _controller,
            theme: SidebarXTheme(
              width: 72,
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                border: Border(right: BorderSide(color: scheme.outlineVariant)),
              ),
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: scheme.outline),
              selectedTextStyle: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: scheme.onPrimaryContainer),
              iconTheme: IconThemeData(
                color: scheme.onSurfaceVariant,
                size: 22,
              ),
              selectedIconTheme: IconThemeData(
                color: scheme.onPrimaryContainer,
                size: 22,
              ),
              hoverIconTheme: IconThemeData(color: scheme.primary, size: 22),
              hoverTextStyle: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: scheme.primary),
              itemPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              selectedItemDecoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12)
              ),
              hoverColor: scheme.surfaceContainerHighest,
              selectedItemTextPadding: EdgeInsets.all(10),
              itemTextPadding: const EdgeInsets.only(left: 12),
              // selectedItemPadding: const EdgeInsets.only(left: 12),
            ),
            extendedTheme: SidebarXTheme(width: 250),
            footerDivider: Divider(color: scheme.onPrimaryContainer),
            headerBuilder: (context, extended) {
              return Container(
                height: 100,
                alignment: extended
                    ? Alignment.centerLeft
                    : Alignment.center
                ,
                child: Image.asset(
                  extended
                      ? 'assets/images/logo/fulllogohorizontal.png'
                      : 'assets/images/logo/halflogo.png',
                  height: extended ? 70 : 40,
                ),
              );
            },
            items: [
              SidebarXItem(
                icon: Icons.dashboard_outlined,
                label: 'Dashboard',
                onTap: () => _go('/head-admin/dashboard'),
              ),
              SidebarXItem(
                icon: Icons.location_on_outlined,
                label: 'Location',
                onTap: () => _go('/head-admin/location'),
              ),
              SidebarXItem(
                icon: Icons.add_location_outlined,
                label: 'Add Location',
                onTap: () => _go('/head-admin/add-location'),
              ),
              SidebarXItem(
                icon: Icons.account_circle_outlined,
                label: 'Verified Users',
                onTap: () => _go('/head-admin/verified-users'),
              ),
              SidebarXItem(
                icon: Icons.no_accounts_outlined,
                label: 'Unverified Users',
                onTap: () => _go('/head-admin/unverified-users'),
              ),
              SidebarXItem(
                icon: Icons.logout_outlined,
                label: 'LogOut',
                onTap: () => context.read<MyAuthProvider>().signOut(),
              ),
            ],
          ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
