import 'package:flutter/material.dart';
import '../admin/admin_splash.dart';

class StatusScreen extends StatefulWidget {
  final String userName;

  const StatusScreen({super.key, required this.userName});

  @override
  State<StatusScreen> createState() => _StatusScreenState();

  static Widget statusCard({
    required BuildContext context,
    required String icon,
    required String title,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Text(
            icon,
            style: const TextStyle(fontSize: 26),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: "Lato",
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 1.31,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusScreenState extends State<StatusScreen> {
  int tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 38,
                      width: 38,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(
                          BorderSide(color: Colors.orange),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 18,
                        color: Colors.orange,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  GestureDetector(
                    onTap: () {
                      tapCount++;
                      if (tapCount == 5) {
                        tapCount = 0;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdminSplashScreen(),
                          ),
                        );
                      }
                    },

                    child: Text(
                      "Hello, ${widget.userName}",
                      style: const TextStyle(
                        fontFamily: "Yeon Sung",
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        height: 1.0,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              StatusScreen.statusCard(
                context: context,
                icon: "😔",
                title: "Your order has been Canceled Successfully.",
                color: Colors.red,
              ),

              StatusScreen.statusCard(
                context: context,
                icon: "🚚",
                title: "Order has been taken by the driver",
                color: Colors.orange,
              ),

              StatusScreen.statusCard(
                context: context,
                icon: "✅",
                title: "Congrats Your Order Placed",
                color: const Color(0xFF15BE77),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
