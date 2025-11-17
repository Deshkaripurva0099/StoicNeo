import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'topbar.dart';

class AppLayout extends StatefulWidget {
  final Widget child;
  const AppLayout({super.key, required this.child});
  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _customDrawer(),
      appBar: NavbarTop(),
      backgroundColor: Colors.grey.shade100,
      body: Column(children: [Expanded(child: widget.child)]),
    );
  }

  Widget _customDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.white),
            child: Image.asset('assets/purva.png', height: 140),
          ),
          // UserAccountsDrawerHeader(
          //   decoration: const BoxDecoration(color: Color(0xFF900603)),
          //   accountName: const Text('Purvi D', style: TextStyle(fontSize: 18)),
          //   accountEmail: const Text(
          //     'purvi@example.com',
          //     style: TextStyle(fontSize: 14),
          //   ),
          //   currentAccountPicture: CircleAvatar(
          //     backgroundColor: Colors.white,
          //     child: Text(
          //       'P',
          //       style: TextStyle(
          //         fontSize: 24,
          //         color: Color(0xFF900603),
          //         fontWeight: FontWeight.bold,
          //       ),
          //     ),
          //   ),
          // ),
          ListTile(
            leading: Icon(Icons.dashboard, color: Color(0xFF900603)),
            title: const Text('DashBoard'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pages/dashboard');
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF900603)),
            title: const Text('My Account'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/myAccount');
            },
          ),

          ListTile(
            leading: const Icon(Icons.wallet, color: Color(0xFF900603)),
            title: const Text('Deposit'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/deposit');
            },
          ),
          ListTile(
            leading: const Icon(
              LucideIcons.dollarSign,
              color: Color(0xFF900603),
            ),
            title: const Text('Loan'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/loan_cards'); // Add
            },
          ),
          ListTile(
            leading: const Icon(Icons.swap_horiz, color: Color(0xFF900603)),
            title: const Text('Money Transfer'),
            onTap: () {
              Navigator.pushNamed(context, '/pages/money_transfer_page');
            },
          ),
          ListTile(
            leading: const Icon(Icons.trending_up, color: Color(0xFF900603)),
            title: const Text('Investment'),
            onTap: () {
              Navigator.pushNamed(context, '/investment'); // route string
            },
          ),
          ListTile(
            leading: const Icon(Icons.credit_card, color: Color(0xFF900603)),
            title: const Text('Cards'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/cards');
            },
          ),
          ListTile(
            leading: const Icon(Icons.support_agent, color: Color(0xFF900603)),
            title: const Text('Services'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/services');
            },
          ),

          ListTile(
            leading: const Icon(Icons.report, color: Color(0xFF900603)),
            title: const Text('Complaints'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/complaintFeedback');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF900603)),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/pages/screens/settings_screen');
            },
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF900603)),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pushNamed(context, '/pages/profile');
            },
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'topbar.dart';

// class AppLayout extends StatefulWidget {
//   final Widget child;
//   const AppLayout({super.key, required this.child});

//   @override
//   State<AppLayout> createState() => _AppLayoutState();
// }

// class _AppLayoutState extends State<AppLayout> {
//   final Color primaryColor = const Color(0xFF900603);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: _buildDrawer(),
//       appBar: NavbarTop(),
//       backgroundColor: Colors.grey.shade100,
//       body: Column(children: [Expanded(child: widget.child)]),
//     );
//   }

//   Widget _buildDrawer() {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: const BoxDecoration(color: Colors.white),
//             child: Image.asset('assets/purva.png', height: 140),
//           ),
//           // Dashboard
//           ListTile(
//             leading: const Icon(LucideIcons.layoutDashboard,
//                 color: Color(0xFF900603)),
//             title: const Text('Dashboard'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/pages/dashboard');
//             },
//           ),

//           // My Account
//           ListTile(
//             leading: const Icon(LucideIcons.user, color: Color(0xFF900603)),
//             title: const Text('My Account'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/myAccount');
//             },
//           ),

//           // Deposit
//           ListTile(
//             leading: const Icon(LucideIcons.wallet, color: Color(0xFF900603)),
//             title: const Text('Deposit'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/deposit');
//             },
//           ),

//           // Loan
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.dollarSign, color: Color(0xFF900603)),
//             title: const Text('Loan'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/loan_cards');
//             },
//           ),

//           // Money Transfer
//           ListTile(
//             leading: const Icon(LucideIcons.arrowLeftRight,
//                 color: Color(0xFF900603)),
//             title: const Text('Money Transfer'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/pages/money_transfer_page');
//             },
//           ),

//           // Investment
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.trendingUp, color: Color(0xFF900603)),
//             title: const Text('Investment'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/investment');
//             },
//           ),

//           // Cards
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.creditCard, color: Color(0xFF900603)),
//             title: const Text('Cards'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/cards');
//             },
//           ),

//           // Services
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.headphones, color: Color(0xFF900603)),
//             title: const Text('Services'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/services');
//             },
//           ),

//           // Complaints
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.alertTriangle, color: Color(0xFF900603)),
//             title: const Text('Complaints'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/complaintFeedback');
//             },
//           ),

//           // Settings
//           ListTile(
//             leading: const Icon(LucideIcons.settings, color: Color(0xFF900603)),
//             title: const Text('Settings'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushNamed(context, '/pages/screens/settings_screen');
//             },
//           ),

//           const Divider(height: 25),

//           // Profile
//           ListTile(
//             leading:
//                 const Icon(LucideIcons.userCircle, color: Color(0xFF900603)),
//             title: const Text('Profile'),
//             onTap: () {
//               Navigator.pushNamed(context, '/pages/profile');
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
