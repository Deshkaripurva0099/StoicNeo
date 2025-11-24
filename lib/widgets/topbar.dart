import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class NavbarTop extends StatefulWidget implements PreferredSizeWidget {
  const NavbarTop({super.key});

  @override
  State<NavbarTop> createState() => _NavbarTopState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _NavbarTopState extends State<NavbarTop> {
  static const Color primaryRed = Color(0xFF900603);
  int notificationCount = 3;
  bool showSearchField = false;

  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: true,
      backgroundColor: Colors.white,
      elevation: 0.2,
      titleSpacing: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(Icons.menu, color: Colors.black87),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: Row(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: Image.asset(
              'assets/purva.png',
              fit: BoxFit.contain,
            ),
          ),

          // Logo
          // SizedBox(
          //   width: MediaQuery.of(context).size.width * 0.35,
          //   height: MediaQuery.of(context).size.width * 0.35,
          //   child: Image.asset('assets/logo.png', fit: BoxFit.contain),
          // ),
          const SizedBox(width: 20),

          //   width: 70,
          //   height: 70,
          //   child: Image.asset('assets/logo.png', fit: BoxFit.contain),
          // ),
          // const SizedBox(width: 2),

          // const Text(
          //   'NeoBank',
          //   style: TextStyle(
          //     color: Color.fromARGB(255, 134, 9, 0),
          //     fontSize: 18,
          //     fontWeight: FontWeight.w900,
          //   ),
          // ),

          // const SizedBox(width: 10),

          // Search icon or field

          Expanded(
            child: AnimatedSwitcher(
              duration: Duration(milliseconds: 200),
              child: showSearchField
                  ? SizedBox(
                      key: const ValueKey("searchField"),
                      height: 38,
                      child: TextField(
                        controller: searchController,
                        autofocus: true,

                        // ENTER → search
                        onSubmitted: (query) {
                          final q = query.trim();
                          if (q.isNotEmpty) {
                            Navigator.pushNamed(
                              context,
                              '/search',
                              arguments: q,
                            );
                          }
                        },

                        onChanged: (value) {
                          print("Search: $value");
                        },

                        decoration: InputDecoration(
                          hintText: "Search users, transactions.",
                          prefixIcon: Icon(Icons.search, size: 18),

                          // Search + Close
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                padding: EdgeInsets.symmetric(horizontal: 2),
                                constraints: BoxConstraints(),
                                icon: Icon(Icons.search, size: 20),
                                onPressed: () {
                                  final q = searchController.text.trim();
                                  if (q.isNotEmpty) {
                                    Navigator.pushNamed(context, '/search',
                                        arguments: q);
                                  }
                                },
                              ),
                              IconButton(
                                padding: EdgeInsets.symmetric(horizontal: 2),
                                constraints: BoxConstraints(),
                                icon: Icon(Icons.close, size: 20),
                                onPressed: () {
                                  setState(() {
                                    showSearchField = false;
                                  });
                                },
                              ),
                            ],
                          ),

                          contentPadding: EdgeInsets.zero,
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                              width: 0.8,
                            ),
                          ),
                        ),
                      ),
                    )
                  : Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        icon: Icon(Icons.search, color: Colors.grey, size: 22),
                        onPressed: () {
                          setState(() {
                            showSearchField = true;
                          });
                        },
                      ),
                    ),
            ),
          ),

          // Expanded(
          //   child: showSearchField
          //       ? Container(
          //           height: 38,
          //           margin: const EdgeInsets.only(right: 30),
          //           child: TextField(
          //             autofocus: true,
          //             onChanged: (value) {},
          //             decoration: InputDecoration(
          //               hintText: "Search users, transactions.",
          //               hintStyle: TextStyle(
          //                 color: Colors.grey.shade500,
          //                 fontSize: 14,
          //               ),
          //               prefixIcon: const Icon(
          //                 Icons.search,
          //                 size: 18,
          //                 color: Colors.grey,
          //               ),
          //               suffixIcon: IconButton(
          //                 icon: const Icon(
          //                   Icons.close,
          //                   color: Colors.grey,
          //                   size: 20,
          //                 ),
          //                 onPressed: () {
          //                   setState(() {
          //                     showSearchField = false;
          //                   });
          //                 },
          //               ),
          //               contentPadding: const EdgeInsets.symmetric(vertical: 0),
          //               filled: true,
          //               fillColor: Colors.grey.shade100,
          //               border: OutlineInputBorder(
          //                 borderRadius: BorderRadius.circular(8),
          //                 borderSide: BorderSide(
          //                   color: Colors.grey.shade300,
          //                   width: 0.8,
          //                 ),
          //               ),
          //             ),
          //           ),
          //         )
          //       : Align(
          //           alignment: Alignment.centerRight,
          //           child: IconButton(
          //             icon: const Icon(
          //               Icons.search,
          //               color: Colors.grey,
          //               size: 22,
          //             ),
          //             onPressed: () {
          //               setState(() {
          //                 showSearchField = true;
          //               });
          //             },
          //           ),
          //         ),
          // ),

          // Notification bell
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    notificationCount = 0;
                  });
                },
                icon: const Icon(
                  LucideIcons.bell,
                  color: Colors.black87,
                  size: 22,
                ),
              ),
              if (notificationCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: primaryRed,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "$notificationCount",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
