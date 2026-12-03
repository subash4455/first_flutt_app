import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Root application widget (Stateless).
/// Equivalent to the root HTML/layout wrapper with global theme context.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateless UI Showcase',
      debugShowCheckedModeBanner: true,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Tailwind Indigo-500
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC), // Tailwind Slate-50
      ),
      home: const StatelessShowcasePage(),
    );
  }
}

/// The main showcase screen (100% Stateless).
class StatelessShowcasePage extends StatelessWidget {
  const StatelessShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless Design Patterns'),
        centerTitle: false,
        elevation: 30,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F172A), // Slate-900
        actions: [
          IconButton(
            icon: const Icon(Icons.palette_outlined),
            onPressed: () {},
            tooltip: 'Pure UI - No mutable state',
          ),
        ],
      ),
      // SingleChildScrollView + Padding = container with overflow-y-auto p-4
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section 1: Concept Banner (CSS Relative + Absolute -> Stack + Positioned)
            const ConceptBannerCard(
              title: 'Welcome to Stateless Architecture',
              description:
                  'StatelessWidgets are immutable blueprints. They render purely based on constructor arguments and inherited BuildContext.',
            ),

            const SizedBox(height: 28), // CSS: my-7 / gap-7

            // Section 2: Metric Cards (CSS Flex Row + Expanded / flex-1)
            const SectionHeader(
              title: '1. Layout & Flex (Row + Expanded)',
              subtitle: 'Equivalent to: flex flex-row gap-3',
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: MetricStatCard(
                    title: 'Active Users',
                    value: '12,450',
                    change: '+14.2%',
                    isPositive: true,
                    icon: Icons.people_outline,
                  ),
                ),
                SizedBox(width: 12), // CSS: gap-3 / space-x-3
                Expanded(
                  child: MetricStatCard(
                    title: 'Render Time',
                    value: '1.2ms',
                    change: '-0.4ms',
                    isPositive: true,
                    icon: Icons.speed_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Section 3: Atomic Badges (CSS flex flex-wrap gap-2)
            const SectionHeader(
              title: '2. Atomic Badges (shadcn / Tailwind)',
              subtitle: 'Container + BoxDecoration + Text',
            ),
            const SizedBox(height: 12),
            const Wrap(
              spacing: 8.0, // CSS: gap-x-2
              runSpacing: 8.0, // CSS: gap-y-2
              children: [
                AppBadge(label: 'Default', variant: BadgeVariant.primary),
                AppBadge(label: 'Success', variant: BadgeVariant.success),
                AppBadge(label: 'Warning', variant: BadgeVariant.warning),
                AppBadge(label: 'Destructive', variant: BadgeVariant.danger),
                AppBadge(label: 'Neutral', variant: BadgeVariant.neutral),
              ],
            ),

            const SizedBox(height: 28),

            // Section 4: Slots & Inversion of Control (Component with slots)
            const SectionHeader(
              title: '3. Slots & Composition Pattern',
              subtitle: 'Passing leading, trailing, and children widgets as slots',
            ),
            const SizedBox(height: 12),
            const UserProfileCard(
              name: 'Sarah Connor',
              handle: '@sconnor',
              role: 'Lead Architect',
              tags: ['Flutter', 'Dart', 'Tailwind', 'Impeller'],
              trailing: AppBadge(
                label: 'Verified',
                variant: BadgeVariant.success,
              ),
            ),
            const SizedBox(height: 12),
            const UserProfileCard(
              name: 'Alex Rivera',
              handle: '@arivera',
              role: 'UI/UX Designer',
              tags: ['Figma', 'shadcn', 'Design Systems'],
              trailing: AppBadge(
                label: 'Pro Member',
                variant: BadgeVariant.primary,
              ),
            ),

            const SizedBox(height: 28),

            // Section 5: Reusable Action Buttons
            const SectionHeader(
              title: '4. Atomic Buttons with Material Ripple',
              subtitle: 'Material + InkWell (Handles tap ripple without state)',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Primary Action',
                    icon: Icons.check_circle_outline,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Primary button tapped!'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: 'Secondary',
                    icon: Icons.bookmark_border,
                    isOutlined: true,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Secondary button tapped!'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// ATOMIC / REUSABLE STATELESS WIDGETS
// ============================================================================

/// Section Header Pattern (Typography + Subtitle)
class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A), // Slate-900
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF64748B), // Slate-500
          ),
        ),
      ],
    );
  }
}

/// Concept Banner using Stack (Relative + Absolute positioning)
/// Stack = position: relative
/// Positioned = position: absolute
class ConceptBannerCard extends StatelessWidget {
  final String title;
  final String description;

  const ConceptBannerCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)], // Indigo to Violet
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4F46E5).withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background decorative circle (position: absolute top-right)
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'KEY TAKEAWAY',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Metric Dashboard Card (CSS Card with border, rounded-xl, padding, icon)
class MetricStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final IconData icon;

  const MetricStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)), // Slate-200
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
              Icon(icon, size: 18, color: const Color(0xFF94A3B8)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                size: 13,
                color: isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444),
              ),
              const SizedBox(width: 4),
              Text(
                change,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Badge Variants Enum (shadcn style variant prop)
enum BadgeVariant { primary, success, warning, danger, neutral }

/// Atomic Badge (shadcn / Tailwind <Badge /> equivalent)
class AppBadge extends StatelessWidget {
  final String label;
  final BadgeVariant variant;

  const AppBadge({
    super.key,
    required this.label,
    this.variant = BadgeVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, border, text) = switch (variant) {
      BadgeVariant.primary => (
        const Color(0xFFEEF2FF), // Indigo-50
        const Color(0xFFC7D2FE), // Indigo-200
        const Color(0xFF4338CA), // Indigo-700
      ),
      BadgeVariant.success => (
        const Color(0xFFECFDF5), // Emerald-50
        const Color(0xFFA7F3D0), // Emerald-200
        const Color(0xFF047857), // Emerald-700
      ),
      BadgeVariant.warning => (
        const Color(0xFFFFFBEB), // Amber-50
        const Color(0xFFFDE68A), // Amber-200
        const Color(0xFFB45309), // Amber-700
      ),
      BadgeVariant.danger => (
        const Color(0xFFFEF2F2), // Red-50
        const Color(0xFFFECACA), // Red-200
        const Color(0xFFB91C1C), // Red-700
      ),
      BadgeVariant.neutral => (
        const Color(0xFFF1F5F9), // Slate-100
        const Color(0xFFCBD5E1), // Slate-300
        const Color(0xFF334155), // Slate-700
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999), // rounded-full
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: text,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// User Profile Card showcasing Composition & Slot Pattern
class UserProfileCard extends StatelessWidget {
  final String name;
  final String handle;
  final String role;
  final List<String> tags;
  final Widget? trailing; // Slot: allows caller to pass any widget (Badge, Button, Menu)

  const UserProfileCard({
    super.key,
    required this.name,
    required this.handle,
    required this.role,
    required this.tags,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFFEEF2FF),
                child: Text(
                  name.isNotEmpty ? name[0] : '?',
                  style: const TextStyle(
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // User Details (flex-1)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      '$handle · $role',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              // Optional Trailing Slot (if passed)
              ?trailing,
            ],
          ),
          const SizedBox(height: 14),
          // Tags (CSS flex flex-wrap gap-1.5)
          Wrap(
            spacing: 6.0,
            runSpacing: 6.0,
            children: tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF475569),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Atomic Custom Button with InkWell Material Ripple
class AppButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool isOutlined;

  const AppButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF4F46E5);

    // Material + InkWell gives the native ripple/splash effect on tap
    return Material(
      color: isOutlined ? Colors.white : primaryColor,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: isOutlined ? Border.all(color: const Color(0xFFCBD5E1)) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: isOutlined ? const Color(0xFF334155) : Colors.white,
                ),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isOutlined ? const Color(0xFF334155) : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
