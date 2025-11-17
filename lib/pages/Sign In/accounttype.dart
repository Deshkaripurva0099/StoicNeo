import 'package:flutter/material.dart';
import 'customerid.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  String? _selectedAccount;

  final List<Map<String, dynamic>> accountTypes = [
    {
      "type": "savings",
      "icon": "💰",
      "title": "Savings Account",
      "description": "For personal banking and daily transactions",
      "features": ["4% interest p.a.", "Free debit card", "No minimum balance"],
    },
    {
      "type": "current",
      "icon": "💼",
      "title": "Current Account",
      "description": "For business and professional needs",
      "features": [
        "Unlimited transactions",
        "Overdraft facility",
        "Business tools"
      ],
    },
    {
      "type": "business",
      "icon": "🏢",
      "title": "Business Account",
      "description": "For enterprises and large businesses",
      "features": ["Multi-user access", "API integration", "Priority support"],
    },
  ];

  void _onSelect(String type) {
    setState(() {
      _selectedAccount = type;
    });

    // Navigate to Customer ID Screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CustomerIDScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF900603), Color(0xFF0f172a), Color(0xFF900603)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1100),
                padding:
                    const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                      ),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          size: 18),
                      label: const Text(
                        "Back",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Header
                    const Center(
                      child: Column(
                        children: [
                          Text(
                            "Choose Account Type",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Select the account that best fits your needs",
                            style: TextStyle(
                              color: Color(0xFFFFE6E6),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Progress Bar
                    Row(
                      children: List.generate(
                          4,
                          (index) => Expanded(
                                child: Container(
                                  height: 4,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF9999),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              )),
                    ),

                    const SizedBox(height: 32),

                    // Account Types Grid
                    LayoutBuilder(
                      builder: (context, constraints) {
                        int crossAxisCount = 3;
                        if (constraints.maxWidth < 600) {
                          crossAxisCount = 1;
                        } else if (constraints.maxWidth < 992) {
                          crossAxisCount = 2;
                        }

                        return GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 24,
                            mainAxisSpacing: 24,
                            childAspectRatio: 0.98,
                          ),
                          itemCount: accountTypes.length,
                          itemBuilder: (context, index) {
                            final account = accountTypes[index];
                            return _AccountTypeCard(
                              icon: account["icon"],
                              title: account["title"],
                              description: account["description"],
                              features: List<String>.from(account["features"]),
                              isSelected: _selectedAccount == account["type"],
                              onSelect: () => _onSelect(account["type"]),
                            );
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // Footer Note
                    const Center(
                      child: Text(
                        "You can upgrade or change your account type anytime from settings",
                        style: TextStyle(
                          color: Color(0xFFFFB3B3),
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccountTypeCard extends StatefulWidget {
  final String icon;
  final String title;
  final String description;
  final List<String> features;
  final bool isSelected;
  final VoidCallback onSelect;

  const _AccountTypeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.features,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  State<_AccountTypeCard> createState() => _AccountTypeCardState();
}

class _AccountTypeCardState extends State<_AccountTypeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onHover(bool isHovering) {
    if (isHovering) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: InkWell(
          onTap: widget.onSelect,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? Colors.white.withOpacity(0.15)
                  : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.isSelected
                    ? const Color(0xFFFF9999)
                    : Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon
                Text(
                  widget.icon,
                  style: const TextStyle(fontSize: 36),
                ),
                const SizedBox(height: 16),

                // Title
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),

                // Description
                Text(
                  widget.description,
                  style: const TextStyle(
                    color: Color(0xFFFFE6E6),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),

                // Features
                Column(
                  children: widget.features
                      .map((feature) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin:
                                      const EdgeInsets.only(right: 8, top: 6),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFF9999),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    feature,
                                    style: const TextStyle(
                                      color: Color(0xFFFFE6E6),
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ),

                const Spacer(),

                // Select Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.isSelected ? "Selected" : "Select",
                      style: TextStyle(
                        color: widget.isSelected
                            ? const Color(0xFFFFB3B3)
                            : const Color(0xFFFF9999),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: widget.isSelected
                          ? const Color(0xFFFFB3B3)
                          : const Color(0xFFFF9999),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
