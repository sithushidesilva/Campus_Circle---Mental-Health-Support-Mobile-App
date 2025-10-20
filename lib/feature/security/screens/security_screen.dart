import 'package:flutter/material.dart';
import 'change_password_screen.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool twoFactorEnabled = false;
  bool biometricEnabled = true;
  bool loginAlertsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildDescription(),
              const SizedBox(height: 32),
              _buildPasswordSection(),
              const SizedBox(height: 24),
              _buildTwoFactorSection(),
              const SizedBox(height: 24),
              _buildBiometricSection(),
              const SizedBox(height: 24),
              _buildLoginAlertsSection(),
              const SizedBox(height: 24),
              _buildDeviceManagementSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          padding: EdgeInsets.zero,
        ),
        const Expanded(
          child: Text(
            'Security',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: 40), // Balance the back button
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      'Manage your account security settings. Enable additional protection and monitor your account activity.',
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey[600],
        height: 1.4,
      ),
    );
  }

  Widget _buildPasswordSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Password & Authentication',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          _buildMenuTile(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Update your password regularly',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
              );
            },
          ),
          _buildDivider(),
          _buildMenuTile(
            icon: Icons.history,
            title: 'Password History',
            subtitle: 'View previous password changes',
            onTap: () {
              // Navigate to password history
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTwoFactorSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Two-Factor Authentication',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          _buildToggleTile(
            icon: Icons.security,
            title: 'Enable 2FA',
            subtitle: 'Add an extra layer of security',
            value: twoFactorEnabled,
            onChanged: (value) => setState(() => twoFactorEnabled = value),
          ),
          if (twoFactorEnabled) ...[
            _buildDivider(),
            _buildMenuTile(
              icon: Icons.smartphone,
              title: 'Authenticator App',
              subtitle: 'Use Google Authenticator or similar',
              onTap: () {
                // Setup authenticator app
              },
            ),
            _buildDivider(),
            _buildMenuTile(
              icon: Icons.backup,
              title: 'Backup Codes',
              subtitle: 'Generate recovery codes',
              onTap: () {
                // Generate backup codes
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBiometricSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Biometric Authentication',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          _buildToggleTile(
            icon: Icons.fingerprint,
            title: 'Fingerprint & Face ID',
            subtitle: 'Use biometrics to unlock app',
            value: biometricEnabled,
            onChanged: (value) => setState(() => biometricEnabled = value),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginAlertsSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Login Monitoring',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          _buildToggleTile(
            icon: Icons.notifications_active,
            title: 'Login Alerts',
            subtitle: 'Get notified of suspicious login attempts',
            value: loginAlertsEnabled,
            onChanged: (value) => setState(() => loginAlertsEnabled = value),
          ),
          _buildDivider(),
          _buildMenuTile(
            icon: Icons.device_hub,
            title: 'Active Sessions',
            subtitle: 'Manage logged in devices',
            onTap: () {
              // Show active sessions
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceManagementSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Device Management',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          _buildMenuTile(
            icon: Icons.devices,
            title: 'Trusted Devices',
            subtitle: 'Manage your trusted devices',
            onTap: () {
              // Show trusted devices
            },
          ),
          _buildDivider(),
          _buildMenuTile(
            icon: Icons.logout,
            title: 'Sign Out All Devices',
            subtitle: 'Force logout from all sessions',
            onTap: () {
              _showSignOutAllDialog();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: Colors.grey[600],
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.grey[600],
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF4CAF50),
            inactiveThumbColor: Colors.grey[400],
            inactiveTrackColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      color: Colors.grey[200],
      indent: 60,
    );
  }

  void _showSignOutAllDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign Out All Devices'),
          content: const Text(
            'This will sign you out from all devices and sessions. You will need to sign in again on each device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Signed out from all devices'),
                    backgroundColor: Color(0xFF4CAF50),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sign Out All'),
            ),
          ],
        );
      },
    );
  }
}