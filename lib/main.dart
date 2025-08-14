import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Mock class to replace GoogleSignInAccount for development
class MockGoogleSignInAccount {
  final String? displayName;
  final String? email;
  
  MockGoogleSignInAccount({this.displayName, this.email});
}

void main() {
  runApp(const ShamiriApp());
}

class ShamiriApp extends StatelessWidget {
  const ShamiriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shamiri Institute',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _hasAccess = true; // Toggle this to test access denied

  void _showBugReportModal() {
    showDialog(
      context: context,
      builder: (BuildContext context) => const BugReportModal(),
    );
  }

  Future<void> _handleGoogleSignIn() async {
    // Check access first
    if (!_hasAccess) {
      return; // Access denied screen will be shown
    }

    // Simulate loading
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signing in...')),
    );
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Create mock user account
    final mockAccount = MockGoogleSignInAccount(
      displayName: 'Eugene Brian',
      email: 'eugene.brian@shamiri.org',
    );
    
    // Navigate to dashboard
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => DashboardScreen(userAccount: mockAccount),
      ),
    );
  }

  Future<void> _reportBug() async {
    const String emailUrl = 'mailto:support@shamiri.org?subject=Bug Report&body=Please describe the bug you encountered:';
    if (await canLaunchUrl(Uri.parse(emailUrl))) {
      await launchUrl(Uri.parse(emailUrl));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open email client')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: _hasAccess ? _buildLoginCard() : _buildAccessDeniedCard(),
                ),
              ),
            ),
          ),
          // Report a Bug Button (Bottom Right)
          Positioned(
            bottom: 24,
            right: 24,
            child: FloatingActionButton.extended(
              onPressed: _showBugReportModal,
              backgroundColor: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              icon: const FaIcon(
                FontAwesomeIcons.bug,
                color: Color(0xFF6B7280),
                size: 16,
              ),
              label: const Text(
                'Report a Bug',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top section (logo and subtitle)
        Container(
          padding: const EdgeInsets.all(32.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              // Logo Section
              Container(
                width: 260,
                height: 50,
                child: Image.asset(
                  'assets/images/shamiri.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 10),
              // Subtitle
              const Text(
                'The platform powering the Shamiri Intervention',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        // Divider (boundary)
        const Divider(
          height: 0,
          thickness: 1,
          color: Color(0xFFE0E0E0),
        ),
        // Bottom section (dull white background)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(32, 32, 32, 32),
          decoration: const BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              // Google Sign-In Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _handleGoogleSignIn,
                  icon: const FaIcon(
                    FontAwesomeIcons.google,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: const Text(
                    'Continue with Google',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4285F4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAccessDeniedCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top section (logo and subtitle)
        Container(
          padding: const EdgeInsets.all(32.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              // Error Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline,
                  size: 40,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 20),
              // Access Denied Title
              const Text(
                'Access Denied',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 10),
              // Subtitle
              const Text(
                'You do not have permission to sign in.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        // Divider (boundary)
        const Divider(
          height: 0,
          thickness: 1,
          color: Color(0xFFE0E0E0),
        ),
        // Bottom section (dull white background)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(32, 32, 32, 32),
          decoration: const BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              // Sign In Button (disabled state)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: null, // Disabled
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE5E7EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Sign in',
                    style: TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DashboardScreen extends StatefulWidget {
  final MockGoogleSignInAccount userAccount;
  
  const DashboardScreen({super.key, required this.userAccount});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTabIndex = 0;
  DateTime _selectedDate = DateTime.now();
  DateTime? _selectedCalendarDay;
  double _zoomLevel = 1.0;
  String _schoolsSearchQuery = '';
  String _fellowsSearchQuery = '';

  void _showBugReportModal() {
    showDialog(
      context: context,
      builder: (BuildContext context) => const BugReportModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context, isSmallScreen),
      body: Transform.scale(
        scale: _zoomLevel,
        child: Container(
          width: MediaQuery.of(context).size.width / _zoomLevel,
          height: MediaQuery.of(context).size.height / _zoomLevel,
          child: _selectedTabIndex == 0 ? _buildScheduleContent() : 
                 _selectedTabIndex == 1 ? _buildSchoolsContent() :
                 _buildFellowPortalContent(),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Zoom controls
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: "zoom_in",
                  onPressed: () {
                    setState(() {
                      _zoomLevel = (_zoomLevel + 0.1).clamp(0.5, 2.0);
                    });
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.zoom_in, color: Color(0xFF6B7280)),
                ),
                const SizedBox(height: 4),
                FloatingActionButton.small(
                  heroTag: "zoom_out",
                  onPressed: () {
                    setState(() {
                      _zoomLevel = (_zoomLevel - 0.1).clamp(0.5, 2.0);
                    });
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.zoom_out, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          // Report bug button
          FloatingActionButton.extended(
            heroTag: "bug_report",
            onPressed: _showBugReportModal,
            backgroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            icon: const Icon(
              Icons.flag_outlined,
              color: Color(0xFF6B7280),
              size: 16,
            ),
            label: Text(
              isSmallScreen ? 'Bug' : 'Report a Bug',
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isSmallScreen) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      shadowColor: const Color(0x0F000000),
      toolbarHeight: isSmallScreen ? 120 : 80,
      automaticallyImplyLeading: false,
      flexibleSpace: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
          child: isSmallScreen ? _buildMobileLayout() : _buildDesktopLayout(),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        // Top row: Logo + User
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLogo(),
            _buildUserProfile(compact: true),
          ],
        ),
        const SizedBox(height: 12),
        // Bottom row: Navigation tabs
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildNavTab('Schedule', 0, Icons.schedule),
                    _buildNavTab('Schools', 1, Icons.school),
                    _buildNavTab('Fellow portal', 2, Icons.person),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            _buildUtilityIcon(Icons.more_vert, 'More'),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        _buildLogo(),
        const SizedBox(width: 32),
        Expanded(
          child: Row(
            children: [
              _buildNavTab('Schedule', 0, Icons.schedule),
              _buildNavTab('Schools', 1, Icons.school),
              _buildNavTab('Fellow portal', 2, Icons.person),
            ],
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildUtilityIcon(Icons.campaign, 'Feedback'),
            const SizedBox(width: 12),
            _buildUtilityIcon(Icons.help_outline, 'Help'),
            const SizedBox(width: 12),
            _buildUtilityIcon(Icons.notifications_outlined, 'Notifications'),
            const SizedBox(width: 16),
            _buildUserProfile(compact: false),
          ],
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          child: Image.asset(
            'assets/images/shamiri.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'Shamiri Hub',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
      ],
    );
  }

  Widget _buildUserProfile({required bool compact}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12, 
        vertical: compact ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: compact ? 12 : 16,
            backgroundColor: const Color(0xFF1D9BF0),
            child: Text(
              _getInitials(widget.userAccount.displayName ?? 'User'),
              style: TextStyle(
                color: Colors.white,
                fontSize: compact ? 10 : 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                widget.userAccount.displayName ?? 'User',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF374151),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: Color(0xFF6B7280),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNavTab(String title, int index, IconData icon) {
    final isActive = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        margin: const EdgeInsets.only(right: 24),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? const Color(0xFF1D9BF0) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isActive ? const Color(0xFF1D9BF0) : const Color(0xFF6B7280),
            ),
            const SizedBox(width: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isActive ? const Color(0xFF1D9BF0) : const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityIcon(IconData icon, String tooltip) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(
            icon,
            size: 20,
            color: const Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleContent() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;
    
    return SingleChildScrollView(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page Title and Stats
          if (isSmallScreen) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Schedule',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                _buildQuickActionButton(isSmallScreen),
              ],
            ),
            const SizedBox(height: 16),
            // Stats
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStatBox('Sessions', '25'),
                  const SizedBox(width: 12),
                  _buildStatBox('Groups', '5'),
                  const SizedBox(width: 12),
                  _buildStatBox('Students', '52'),
                ],
              ),
            ),
          ] else ...[
            // Desktop layout
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schedule Dashboard',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Text(
                      'Manage sessions and track progress',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildStatBox('Sessions', '25'),
                    const SizedBox(width: 16),
                    _buildStatBox('Groups', '5'),
                    const SizedBox(width: 16),
                    _buildStatBox('Students', '52'),
                  ],
                ),
              ],
            ),
          ],
          
          const SizedBox(height: 24),
          
          // Selected day events display
          if (_selectedCalendarDay != null) ...[
            _buildSelectedDayEvents(),
            const SizedBox(height: 16),
          ],
          
          // Calendar and Recent Activity Row
          isSmallScreen ? 
            _buildMobileScheduleLayout() : 
            _buildDesktopScheduleLayout(),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(bool isSmall) {
    return PopupMenuButton(
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: const Color(0xFF1D9BF0),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 18),
      ),
      itemBuilder: (context) => [
        const PopupMenuItem(child: Text('New Session')),
        const PopupMenuItem(child: Text('Add Group')),
        const PopupMenuItem(child: Text('Add School')),
        const PopupMenuItem(child: Text('Add Student')),
      ],
    );
  }

  Widget _buildQuickActionsPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildActionCard('Schedule Session', Icons.event_note),
                const SizedBox(width: 12),
                _buildActionCard('View Reports', Icons.analytics),
                const SizedBox(width: 12),
                _buildActionCard('Manage Groups', Icons.groups),
                const SizedBox(width: 12),
                _buildActionCard('Mark Attendance', Icons.check_circle_outline),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF6B7280)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileScheduleLayout() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Calendar - Give it a minimum height to prevent compression
          Container(
            height: 450, // Fixed minimum height for mobile calendar
            child: _buildEnhancedCalendarContainer(),
          ),
          const SizedBox(height: 16),
          // Recent Activity - Also give it a fixed height
          Container(
            height: 250,
            child: _buildRecentActivityPanel(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopScheduleLayout() {
    return Row(
      children: [
        // Calendar - takes 2/3 of space with minimum height
        Expanded(
          flex: 2,
          child: Container(
            height: 550, // Fixed minimum height for desktop calendar
            child: _buildEnhancedCalendarContainer(),
          ),
        ),
        const SizedBox(width: 20),
        // Recent Activity - takes 1/3 of space
        Expanded(
          flex: 1,
          child: Container(
            height: 550,
            child: _buildRecentActivityPanel(),
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedCalendarContainer() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;
    
    return Container(
      width: double.infinity,
      height: double.infinity, // Use all available height
      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildEnhancedCalendarHeader(isSmallScreen),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: _buildCalendarGrid(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedCalendarHeader(bool isSmallScreen) {
    return Column(
      children: [
        // Month navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_left),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(width: 8),
                Text(
                  '${_getMonthName(_selectedDate.month)} ${_selectedDate.year}',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_right),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            if (!isSmallScreen)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildViewModeButton('Month', true),
                  const SizedBox(width: 8),
                  _buildCalendarFilterButton(),
                ],
              ),
          ],
        ),
        if (isSmallScreen) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              _buildViewModeButton('Month', true),
              const SizedBox(width: 8),
              _buildCalendarFilterButton(),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCalendarFilterButton() {
    return PopupMenuButton(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD1D5DB)),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_list, size: 14, color: Color(0xFF6B7280)),
            SizedBox(width: 4),
            Text('Filter', style: TextStyle(fontSize: 12)),
            Icon(Icons.keyboard_arrow_down, size: 14),
          ],
        ),
      ),
      itemBuilder: (context) => [
        const PopupMenuItem(child: Text('All Events')),
        const PopupMenuItem(child: Text('Group Sessions')),
        const PopupMenuItem(child: Text('School Visits')),
        const PopupMenuItem(child: Text('Training')),
      ],
    );
  }

  Widget _buildSelectedDayEvents() {
    final events = _getEventsForDate(_selectedCalendarDay!);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D9BF0).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1D9BF0).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.event,
                color: const Color(0xFF1D9BF0),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Events for ${_selectedCalendarDay!.day}/${_selectedCalendarDay!.month}/${_selectedCalendarDay!.year}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1D9BF0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (events.isNotEmpty) 
            ...events.map((event) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1D9BF0),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    event,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ))
          else
            const Text(
              'No events scheduled for this day',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }

  List<String> _getEventsForDate(DateTime date) {
    final events = {
      DateTime(2025, 8, 5): ['Team Meeting - 10:00 AM', 'Session with Group A - 2:00 PM'],
      DateTime(2025, 8, 12): ['Workshop - 9:00 AM'],
      DateTime(2025, 8, 18): ['Fellow Training - 11:00 AM', 'School Visit - 3:00 PM'],
      DateTime(2025, 8, 25): ['Monthly Review - 10:00 AM'],
    };
    
    return events[DateTime(date.year, date.month, date.day)] ?? [];
  }

  Widget _buildCalendarHeader(bool isSmallScreen) {
    return Column(
      children: [
        // Month navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_left),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(width: 8),
                Text(
                  '${_getMonthName(_selectedDate.month)} ${_selectedDate.year}',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_right),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            if (!isSmallScreen)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildViewModeButton('Day', false),
                  _buildViewModeButton('Week', false),
                  _buildViewModeButton('Month', true),
                  _buildViewModeButton('List', false),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD1D5DB)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Filter', style: TextStyle(fontSize: 12)),
                        SizedBox(width: 4),
                        Icon(Icons.keyboard_arrow_down, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
        if (isSmallScreen) ...[
          const SizedBox(height: 12),
          // Mobile view controls
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildViewModeButton('Day', false),
                _buildViewModeButton('Week', false),
                _buildViewModeButton('Month', true),
                _buildViewModeButton('List', false),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFD1D5DB)),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Filter', style: TextStyle(fontSize: 12)),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, size: 14),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedStatBox(String label, String value, String trend, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          if (trend.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              trend.replaceAll('↗️ ', '').replaceAll('→ ', ''),
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecentActivityPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(fontSize: 12, color: Color(0xFF1D9BF0)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              children: [
                _buildActivityItem('Group session scheduled', 'Group A - Mindfulness', '2h ago'),
                _buildActivityItem('Attendance recorded', 'Kajiado Primary - 28/30', '4h ago'),
                _buildActivityItem('School visit completed', 'Machakos Secondary', '1d ago'),
                _buildActivityItem('Report generated', 'Weekly progress', '2d ago'),
                _buildActivityItem('Fellow onboarded', 'Alice Wanjiku', '3d ago'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String subtitle, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Color(0xFF1D9BF0),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF374151),
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewModeButton(String text, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF1D9BF0) : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isActive ? Colors.white : const Color(0xFF6B7280),
        ),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final lastDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month + 1, 0);
    final firstDayOfWeek = firstDayOfMonth.weekday % 7;
    final daysInMonth = lastDayOfMonth.day;
    final screenWidth = MediaQuery.of(context).size.width;
    final cellHeight = screenWidth < 768 ? 60.0 : 80.0;
    
    // Sample events data
    final events = {
      DateTime(2025, 8, 5): ['Team Meeting', 'Session A'],
      DateTime(2025, 8, 12): ['Workshop'],
      DateTime(2025, 8, 18): ['Fellow Training', 'School Visit'],
      DateTime(2025, 8, 25): ['Monthly Review'],
    };

    return Column(
      children: [
        // Day headers
        Row(
          children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
              .map((day) => Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        day,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
        
        // Calendar days
        ...List.generate(6, (weekIndex) {
          return Row(
            children: List.generate(7, (dayIndex) {
              final dayNumber = weekIndex * 7 + dayIndex - firstDayOfWeek + 1;
              final isValidDay = dayNumber > 0 && dayNumber <= daysInMonth;
              final currentDate = isValidDay ? DateTime(_selectedDate.year, _selectedDate.month, dayNumber) : null;
              final hasEvents = currentDate != null && events.containsKey(currentDate);
              final isToday = currentDate != null && 
                              currentDate.year == DateTime.now().year &&
                              currentDate.month == DateTime.now().month &&
                              currentDate.day == DateTime.now().day;
              
              return Expanded(
                child: GestureDetector(
                  onTap: isValidDay ? () {
                    setState(() {
                      // Toggle events display if clicking the same date
                      if (_selectedCalendarDay != null && 
                          currentDate != null &&
                          _selectedCalendarDay!.year == currentDate.year &&
                          _selectedCalendarDay!.month == currentDate.month &&
                          _selectedCalendarDay!.day == currentDate.day) {
                        // Hide events by setting selectedCalendarDay to null
                        _selectedCalendarDay = null;
                      } else {
                        // Show events for the clicked date
                        _selectedCalendarDay = currentDate;
                      }
                    });
                  } : null,
                  child: Container(
                    height: cellHeight,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _selectedCalendarDay != null && 
                               currentDate != null &&
                               _selectedCalendarDay!.year == currentDate.year &&
                               _selectedCalendarDay!.month == currentDate.month &&
                               _selectedCalendarDay!.day == currentDate.day
                          ? const Color(0xFF1D9BF0)
                          : const Color(0xFFF3F4F6),
                        width: _selectedCalendarDay != null && 
                               currentDate != null &&
                               _selectedCalendarDay!.year == currentDate.year &&
                               _selectedCalendarDay!.month == currentDate.month &&
                               _selectedCalendarDay!.day == currentDate.day
                          ? 2.0
                          : 0.5,
                      ),
                    ),
                    child: isValidDay ? Container(
                      padding: const EdgeInsets.all(2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Day number
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: isToday ? const Color(0xFF1D9BF0) : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                dayNumber.toString(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: isToday ? Colors.white : const Color(0xFF374151),
                                ),
                              ),
                            ),
                          ),
                          // Events
                          if (hasEvents) 
                            Expanded(
                              child: Column(
                                children: events[currentDate]!.take(2).map((event) => 
                                  Container(
                                    margin: const EdgeInsets.only(top: 1),
                                    padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1D9BF0).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: Text(
                                      event,
                                      style: const TextStyle(
                                        fontSize: 7,
                                        color: Color(0xFF1D9BF0),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ).toList(),
                              ),
                            ),
                        ],
                      ),
                    ) : null,
                  ),
                ),
              );
            }),
          );
        }),
      ],
    );
  }

  Widget _buildSchoolsContent() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;
    
    return Padding(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page Title and Stats
          if (isSmallScreen) ...[
            const Text(
              'Schools',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStatBox('Sessions', '25'),
                  const SizedBox(width: 12),
                  _buildStatBox('Groups', '5'),
                  const SizedBox(width: 12),
                  _buildStatBox('Students', '52'),
                ],
              ),
            ),
          ] else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Schools',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                Row(
                  children: [
                    _buildStatBox('Sessions', '25'),
                    const SizedBox(width: 16),
                    _buildStatBox('Groups', '5'),
                    const SizedBox(width: 16),
                    _buildStatBox('Students', '52'),
                  ],
                ),
              ],
            ),
          ],
          
          const SizedBox(height: 24),
          
          // Search Controls
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFD1D5DB)),
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _schoolsSearchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search schools...',
                prefixIcon: Icon(Icons.search, size: 20, color: Color(0xFF6B7280)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                hintStyle: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Schools Display - Responsive
          Expanded(
            child: isSmallScreen ? _buildMobileSchoolsList() : _buildDesktopSchoolsTable(),
          ),
          
          // Footer
          const SizedBox(height: 16),
          const Center(
            child: Text(
              '© Copyright 2025 Shamiri Institute Inc. Terms of Use • Privacy Policy',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getSchoolsData() {
    return [
      {
        'name': 'Kajiado Primary School',
        'county': 'Kajiado',
        'expected': 1100,
        'supervisor': 'JOHN KIMANI',
        'dateAdded': '21/05/2025',
        'type': 'County',
        'status': 'Active',
        'lastVisit': '2 days ago',
        'completion': 0.85,
        'sessions': 12,
      },
      {
        'name': 'Machakos Secondary School',
        'county': 'Machakos',
        'expected': 650,
        'supervisor': 'MARY WANJIKU',
        'dateAdded': '22/05/2025',
        'type': 'Sub-county',
        'status': 'Active',
        'lastVisit': '1 week ago',
        'completion': 0.92,
        'sessions': 8,
      },
      {
        'name': 'Nairobi Academy',
        'county': 'Nairobi',
        'expected': 350,
        'supervisor': 'PETER OCHIENG',
        'dateAdded': '23/05/2025',
        'type': 'National',
        'status': 'Pending',
        'lastVisit': 'Never',
        'completion': 0.0,
        'sessions': 0,
      },
      {
        'name': 'Mombasa High School',
        'county': 'Mombasa',
        'expected': 1320,
        'supervisor': 'SARAH MUTHONI',
        'dateAdded': '24/05/2025',
        'type': 'County',
        'status': 'Active',
        'lastVisit': '5 days ago',
        'completion': 0.78,
        'sessions': 15,
      },
      {
        'name': 'Kisumu Technical College',
        'county': 'Kisumu',
        'expected': 750,
        'supervisor': 'DAVID KIPROTICH',
        'dateAdded': '25/05/2025',
        'type': 'Sub-county',
        'status': 'Inactive',
        'lastVisit': '3 weeks ago',
        'completion': 0.45,
        'sessions': 6,
      },
    ];
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'County':
        return const Color(0xFF059669);
      case 'Sub-county':
        return const Color(0xFFD97706);
      case 'National':
        return const Color(0xFF7C3AED);
      default:
        return const Color(0xFF6B7280);
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return const Color(0xFF059669);
      case 'Pending':
        return const Color(0xFFD97706);
      case 'Inactive':
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFF6B7280);
    }
  }

  Widget _buildFellowPortalContent() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 768;
    
    return Padding(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page Title
          const Text(
            'Fellow Portal',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Search Controls
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFD1D5DB)),
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _fellowsSearchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search fellows...',
                prefixIcon: Icon(Icons.search, size: 20, color: Color(0xFF6B7280)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                hintStyle: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Fellows Display - Responsive
          Expanded(
            child: isSmallScreen ? _buildMobileFellowsList() : _buildDesktopFellowsTable(),
          ),
          
          // Footer
          const SizedBox(height: 16),
          const Center(
            child: Text(
              '© Copyright 2025 Shamiri Institute Inc. Terms of Use • Privacy Policy',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFellowsData() {
    return [
      {
        'name': 'Alice Wanjiku',
        'attended': 21,
        'total': 25,
        'mpesa': '+254 712 345678',
        'status': 'Active',
        'location': 'Kajiado',
        'joinDate': '15/03/2025',
        'lastSession': '2 days ago',
      },
      {
        'name': 'Brian Ochieng',
        'attended': 18,
        'total': 25,
        'mpesa': '+254 723 456789',
        'status': 'Active',
        'location': 'Machakos',
        'joinDate': '20/03/2025',
        'lastSession': '1 week ago',
      },
      {
        'name': 'Catherine Njeri',
        'attended': 25,
        'total': 25,
        'mpesa': '+254 734 567890',
        'status': 'Completed',
        'location': 'Nairobi',
        'joinDate': '10/03/2025',
        'lastSession': 'Yesterday',
      },
      {
        'name': 'David Kiprotich',
        'attended': 15,
        'total': 25,
        'mpesa': '+254 745 678901',
        'status': 'At Risk',
        'location': 'Mombasa',
        'joinDate': '25/03/2025',
        'lastSession': '2 weeks ago',
      },
      {
        'name': 'Grace Muthoni',
        'attended': 22,
        'total': 25,
        'mpesa': '+254 756 789012',
        'status': 'Active',
        'location': 'Kisumu',
        'joinDate': '18/03/2025',
        'lastSession': '3 days ago',
      },
    ];
  }

  Color _getProgressColor(double progress) {
    if (progress >= 0.8) {
      return const Color(0xFF059669); // Green
    } else if (progress >= 0.6) {
      return const Color(0xFFD97706); // Orange
    } else {
      return const Color(0xFFDC2626); // Red
    }
  }

  // Mobile-friendly Schools List
  Widget _buildMobileSchoolsList() {
    final filteredSchools = _getFilteredSchools();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                const Text(
                  'Schools',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Spacer(),
                Text(
                  '${filteredSchools.length} results',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          
          // School Cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredSchools.length,
              itemBuilder: (context, index) {
                final school = filteredSchools[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // School name and type
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              school['name'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _getTypeColor(school['type']).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              school['type'],
                              style: TextStyle(
                                fontSize: 12,
                                color: _getTypeColor(school['type']),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Status and basic info
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: _getStatusColor(school['status']).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              school['status'],
                              style: TextStyle(
                                fontSize: 10,
                                color: _getStatusColor(school['status']),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${school['sessions']} sessions',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'County',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  school['county'],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Expected',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  school['expected'].toString(),
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Progress bar
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Completion Progress',
                                style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                              ),
                              Text(
                                '${(school['completion'] * 100).round()}%',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _getProgressColor(school['completion']),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: school['completion'],
                            backgroundColor: const Color(0xFFE5E7EB),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _getProgressColor(school['completion']),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Supervisor',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  school['supervisor'],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Last Visit',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  school['lastVisit'],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Action button
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          ),
                          child: const Text(
                            'View Details',
                            style: TextStyle(fontSize: 12, color: Color(0xFF1D9BF0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Desktop Schools Table
  Widget _buildDesktopSchoolsTable() {
    final filteredSchools = _getFilteredSchools();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  child: Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                const Expanded(
                  flex: 3,
                  child: Text('School name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const Expanded(
                  flex: 2,
                  child: Text('County', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const Expanded(
                  flex: 2,
                  child: Text('Expected number', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const Expanded(
                  flex: 2,
                  child: Text('Point supervisor', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const Expanded(
                  flex: 2,
                  child: Text('Date added', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const Expanded(
                  flex: 1,
                  child: Text('Type', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                const SizedBox(width: 24),
              ],
            ),
          ),
          
          // Table Body
          Expanded(
            child: ListView.builder(
              itemCount: filteredSchools.length,
              itemBuilder: (context, index) {
                final school = filteredSchools[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: index % 2 == 0 ? Colors.white : const Color(0xFFF9FAFB),
                    border: const Border(
                      bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        child: Checkbox(
                          value: false,
                          onChanged: (value) {},
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          school['name'],
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          school['county'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          school['expected'].toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          school['supervisor'],
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          school['dateAdded'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: _getTypeColor(school['type']).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            school['type'],
                            style: TextStyle(
                              fontSize: 10,
                              color: _getTypeColor(school['type']),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      PopupMenuButton(
                        icon: const Icon(Icons.more_vert, size: 16),
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            child: Text('View school'),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // Pagination
          _buildPagination(filteredSchools.length),
        ],
      ),
    );
  }

  // Mobile-friendly Fellows List
  Widget _buildMobileFellowsList() {
    final filteredFellows = _getFilteredFellows();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                const Text(
                  'Fellows',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Spacer(),
                Text(
                  '${filteredFellows.length} results',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          
          // Fellow Cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredFellows.length,
              itemBuilder: (context, index) {
                final fellow = filteredFellows[index];
                final progress = fellow['attended'] / fellow['total'];
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fellow name and status
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              fellow['name'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: _getStatusColor(fellow['status']).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              fellow['status'],
                              style: TextStyle(
                                fontSize: 10,
                                color: _getStatusColor(fellow['status']),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Location and Join Date
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 14, color: Color(0xFF6B7280)),
                          const SizedBox(width: 4),
                          Text(
                            fellow['location'],
                            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.calendar_today, size: 14, color: Color(0xFF6B7280)),
                          const SizedBox(width: 4),
                          Text(
                            fellow['joinDate'],
                            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Sessions progress
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Session Attendance',
                            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                '${fellow['attended']}/${fellow['total']}',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: LinearProgressIndicator(
                                  value: progress,
                                  backgroundColor: const Color(0xFFE5E7EB),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _getProgressColor(progress),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${(progress * 100).round()}%',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _getProgressColor(progress),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // MPESA Number and Last Session
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'MPESA Number',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  fellow['mpesa'],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Last Session',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  fellow['lastSession'],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Action button
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          ),
                          child: const Text(
                            'View History',
                            style: TextStyle(fontSize: 12, color: Color(0xFF1D9BF0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Desktop Fellows Table
  Widget _buildDesktopFellowsTable() {
    final filteredFellows = _getFilteredFellows();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: const Row(
              children: [
                SizedBox(width: 24), // Space for expand icon
                Expanded(
                  flex: 3,
                  child: Text('Name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                Expanded(
                  flex: 2,
                  child: Text('Sessions Attended', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                Expanded(
                  flex: 2,
                  child: Text('MPESA Number', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
                SizedBox(width: 24), // Space for actions
              ],
            ),
          ),
          
          // Table Body
          Expanded(
            child: ListView.builder(
              itemCount: filteredFellows.length,
              itemBuilder: (context, index) {
                final fellow = filteredFellows[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: index % 2 == 0 ? Colors.white : const Color(0xFFF9FAFB),
                    border: const Border(
                      bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Expand icon
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: const Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 8),
                      
                      // Name
                      Expanded(
                        flex: 3,
                        child: Text(
                          fellow['name'],
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      
                      // Sessions progress
                      Expanded(
                        flex: 2,
                        child: Row(
                          children: [
                            Text(
                              '${fellow['attended']}/${fellow['total']}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: LinearProgressIndicator(
                                value: fellow['attended'] / fellow['total'],
                                backgroundColor: const Color(0xFFE5E7EB),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _getProgressColor(fellow['attended'] / fellow['total']),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // MPESA Number
                      Expanded(
                        flex: 2,
                        child: Text(
                          fellow['mpesa'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      
                      // Actions menu
                      PopupMenuButton(
                        icon: const Icon(Icons.more_vert, size: 16),
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            child: Text('Session attendance history'),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // Pagination
          _buildPagination(filteredFellows.length),
        ],
      ),
    );
  }

  // Common pagination widget
  Widget _buildPagination(int totalItems) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFFF9FAFB),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: null,
                icon: const Icon(Icons.chevron_left, size: 16),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D9BF0),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  '1',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              IconButton(
                onPressed: null,
                icon: const Icon(Icons.chevron_right, size: 16),
              ),
              const SizedBox(width: 16),
              Text(
                'Page 1 of 1 ($totalItems items)',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          Row(
            children: [
              const Text('Show', style: TextStyle(fontSize: 12)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD1D5DB)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('10', style: TextStyle(fontSize: 12)),
                    Icon(Icons.keyboard_arrow_down, size: 14),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Filter schools based on search query
  List<Map<String, dynamic>> _getFilteredSchools() {
    final schools = _getSchoolsData();
    if (_schoolsSearchQuery.isEmpty) return schools;
    
    return schools.where((school) {
      return school['name'].toString().toLowerCase().contains(_schoolsSearchQuery.toLowerCase()) ||
             school['county'].toString().toLowerCase().contains(_schoolsSearchQuery.toLowerCase()) ||
             school['supervisor'].toString().toLowerCase().contains(_schoolsSearchQuery.toLowerCase());
    }).toList();
  }

  // Filter fellows based on search query
  List<Map<String, dynamic>> _getFilteredFellows() {
    final fellows = _getFellowsData();
    if (_fellowsSearchQuery.isEmpty) return fellows;
    
    return fellows.where((fellow) {
      return fellow['name'].toString().toLowerCase().contains(_fellowsSearchQuery.toLowerCase()) ||
             fellow['mpesa'].toString().toLowerCase().contains(_fellowsSearchQuery.toLowerCase());
    }).toList();
  }

  String _getInitials(String name) {
    final names = name.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return names[0][0].toUpperCase();
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  String _getFormattedDate(DateTime date) {
    const weekdays = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    
    return '${weekdays[date.weekday % 7]}, ${months[date.month - 1]} ${date.day}';
  }

  int _getActiveSessions() {
    // Return number of active sessions today
    return 3;
  }

  int _getMonthEventCount() {
    // Return total events in current month
    return 12;
  }
}

class BugReportModal extends StatefulWidget {
  const BugReportModal({super.key});

  @override
  State<BugReportModal> createState() => _BugReportModalState();
}

class _BugReportModalState extends State<BugReportModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedFile;

  void _pickFile() {
    // Simulate file picker
    setState(() {
      _selectedFile = 'screenshot.png';
    });
  }

  void _submitBugReport() {
    if (_formKey.currentState!.validate()) {
      // Simulate sending to Sentry
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bug report submitted successfully!'),
          backgroundColor: Color(0xFF6C4DF7),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 500,
        height: 600,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and Sentry logo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Report a Bug',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                Tooltip(
                  message: 'Powered by Sentry',
                  child: InkWell(
                    onTap: () {
                      launchUrl(Uri.parse('https://sentry.io/'));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        'assets/images/sentry.svg',
                        width: 32,
                        height: 32,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Scrollable form content
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name field
                      const Text(
                        'Name (Optional)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Your name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF6C4DF7)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Email field
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          hintText: 'your.email@example.org',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF6C4DF7)),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Description field
                      const Text(
                        'Description *',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: 'Describe the bug and expected behavior...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFF6C4DF7)),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Description is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Screenshot upload
                      const Text(
                        'Add a Screenshot',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: _pickFile,
                        child: Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFFD1D5DB),
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.upload_file,
                                color: Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _selectedFile ?? 'Click to upload screenshot',
                                style: const TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _submitBugReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C4DF7),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Send Bug Report',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}