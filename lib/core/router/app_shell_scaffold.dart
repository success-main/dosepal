import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/dosepal_colors.dart';
import '../theme/dosepal_spacing.dart';
import '../widgets/dosepal_logo.dart';
import 'app_routes.dart';

class _NavDestination {
  const _NavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.route,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String route;
}

const _primaryDestinations = <_NavDestination>[
  _NavDestination(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
    route: AppRoutes.home,
  ),
  _NavDestination(
    label: 'Medications',
    icon: Icons.medication_outlined,
    selectedIcon: Icons.medication_rounded,
    route: AppRoutes.medications,
  ),
  _NavDestination(
    label: 'Schedule',
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month_rounded,
    route: AppRoutes.schedule,
  ),
  _NavDestination(
    label: 'Reports',
    icon: Icons.analytics_outlined,
    selectedIcon: Icons.analytics_rounded,
    route: AppRoutes.reports,
  ),
  _NavDestination(
    label: 'Profile',
    icon: Icons.person_outline_rounded,
    selectedIcon: Icons.person_rounded,
    route: AppRoutes.profile,
  ),
];

const _secondaryDestinations = <_NavDestination>[
  _NavDestination(
    label: 'VoiceCall™',
    icon: Icons.ring_volume_outlined,
    selectedIcon: Icons.ring_volume_rounded,
    route: AppRoutes.voiceCallSettings,
  ),
  _NavDestination(
    label: 'Health Profile',
    icon: Icons.favorite_outline_rounded,
    selectedIcon: Icons.favorite_rounded,
    route: AppRoutes.healthProfile,
  ),
  _NavDestination(
    label: 'Inventory',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2_rounded,
    route: AppRoutes.inventory,
  ),
  _NavDestination(
    label: 'Caregivers',
    icon: Icons.group_outlined,
    selectedIcon: Icons.group_rounded,
    route: AppRoutes.caregivers,
  ),
  _NavDestination(
    label: 'Notifications',
    icon: Icons.notifications_outlined,
    selectedIcon: Icons.notifications_rounded,
    route: AppRoutes.notifications,
  ),
  _NavDestination(
    label: 'Privacy & Security',
    icon: Icons.shield_outlined,
    selectedIcon: Icons.shield_rounded,
    route: AppRoutes.privacySecurity,
  ),
  _NavDestination(
    label: 'Help Centre',
    icon: Icons.help_outline_rounded,
    selectedIcon: Icons.help_rounded,
    route: AppRoutes.helpCentre,
  ),
];

/// Responsive DosePal shell:
/// - Mobile: 5-tab bottom navigation + prominent Add Medication action.
/// - Tablet/Desktop/Web: Collapsible sidebar with primary & secondary modules.
class AppShellScaffold extends ConsumerStatefulWidget {
  const AppShellScaffold({
    super.key,
    required this.location,
    required this.onNavigate,
    required this.child,
  });

  final String location;
  final void Function(String route) onNavigate;
  final Widget child;

  @override
  ConsumerState<AppShellScaffold> createState() => _AppShellScaffoldState();
}

class _AppShellScaffoldState extends ConsumerState<AppShellScaffold> {
  bool _sidebarExpanded = true;

  int get _selectedPrimaryIndex {
    for (var i = 0; i < _primaryDestinations.length; i++) {
      if (widget.location == _primaryDestinations[i].route) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final useSidebar = width >= DosePalSpacing.tabletBreakpoint;

    if (useSidebar) {
      final expanded =
          width >= DosePalSpacing.desktopBreakpoint ? _sidebarExpanded : false;
      return Scaffold(
        body: Row(
          children: [
            _DosePalSidebar(
              expanded: expanded,
              showToggle: width >= DosePalSpacing.desktopBreakpoint,
              location: widget.location,
              onToggle: () =>
                  setState(() => _sidebarExpanded = !_sidebarExpanded),
              onNavigate: widget.onNavigate,
            ),
            Expanded(
              child: SafeArea(
                child: widget.child,
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: SafeArea(child: widget.child),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add Medication',
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: DosePalColors.white,
        onPressed: () => widget.onNavigate(AppRoutes.addMedication),
        child: const Icon(Icons.add_rounded, size: 28),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: context.dpColors.border),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedPrimaryIndex,
          onDestinationSelected: (idx) =>
              widget.onNavigate(_primaryDestinations[idx].route),
          destinations: _primaryDestinations
              .map(
                (d) => NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: d.label,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _DosePalSidebar extends StatelessWidget {
  const _DosePalSidebar({
    required this.expanded,
    required this.showToggle,
    required this.location,
    required this.onToggle,
    required this.onNavigate,
  });

  final bool expanded;
  final bool showToggle;
  final String location;
  final VoidCallback onToggle;
  final void Function(String route) onNavigate;

  @override
  Widget build(BuildContext context) {
    final colors = context.dpColors;
    final theme = Theme.of(context);
    final width = expanded
        ? DosePalSpacing.sidebarWidthExpanded
        : DosePalSpacing.sidebarWidthCollapsed;

    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      width: width,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(right: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: expanded ? DosePalSpacing.md : 0,
                vertical: DosePalSpacing.md,
              ),
              child: Row(
                mainAxisAlignment: expanded
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.center,
                children: [
                  if (expanded)
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: DosePalLogo(size: 36, showWordmark: true),
                      ),
                    )
                  else
                    const DosePalLogo(size: 36, showWordmark: false),
                  if (showToggle && expanded)
                    IconButton(
                      tooltip: 'Collapse sidebar',
                      icon: const Icon(Icons.chevron_left_rounded),
                      onPressed: onToggle,
                    ),
                ],
              ),
            ),
            if (showToggle && !expanded)
              IconButton(
                tooltip: 'Expand sidebar',
                icon: const Icon(Icons.chevron_right_rounded),
                onPressed: onToggle,
              ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: expanded ? DosePalSpacing.md : DosePalSpacing.sm,
              ),
              child: SizedBox(
                width: double.infinity,
                child: expanded
                    ? FilledButton.icon(
                        onPressed: () => onNavigate(AppRoutes.addMedication),
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: const Text('Add Medication'),
                      )
                    : IconButton.filled(
                        tooltip: 'Add Medication',
                        onPressed: () => onNavigate(AppRoutes.addMedication),
                        icon: const Icon(Icons.add_rounded),
                      ),
              ),
            ),
            const SizedBox(height: DosePalSpacing.md),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: expanded ? DosePalSpacing.sm : DosePalSpacing.xs,
                ),
                children: [
                  for (final d in _primaryDestinations)
                    _SidebarTile(
                      destination: d,
                      selected: location == d.route,
                      expanded: expanded,
                      onTap: () => onNavigate(d.route),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: DosePalSpacing.sm,
                      horizontal: DosePalSpacing.xs,
                    ),
                    child: Divider(color: colors.border),
                  ),
                  if (expanded)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                      child: Text(
                        'CARE & SETTINGS',
                        style: theme.textTheme.labelSmall?.copyWith(
                          letterSpacing: 0.9,
                        ),
                      ),
                    ),
                  for (final d in _secondaryDestinations)
                    _SidebarTile(
                      destination: d,
                      selected: location == d.route,
                      expanded: expanded,
                      onTap: () => onNavigate(d.route),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarTile extends StatelessWidget {
  const _SidebarTile({
    required this.destination,
    required this.selected,
    required this.expanded,
    required this.onTap,
  });

  final _NavDestination destination;
  final bool selected;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.dpColors;
    final fg = selected ? theme.colorScheme.primary : colors.textSecondary;

    final child = Material(
      color: selected ? theme.colorScheme.primaryContainer : Colors.transparent,
      borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(DosePalSpacing.radiusMd),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: expanded ? DosePalSpacing.sm : 0,
            vertical: 11,
          ),
          child: Row(
            mainAxisAlignment:
                expanded ? MainAxisAlignment.start : MainAxisAlignment.center,
            children: [
              Icon(
                selected ? destination.selectedIcon : destination.icon,
                color: fg,
                size: 21,
              ),
              if (expanded) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    destination.label,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: fg,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: expanded ? child : Tooltip(message: destination.label, child: child),
    );
  }
}
