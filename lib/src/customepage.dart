import 'package:flutter/material.dart';

class CustomePage extends StatelessWidget {
  const CustomePage({super.key, required this.icon, required this.text, required this.onPressed});
  final IconData icon;
  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            // Icons.wifi_off_outlined,
            color: Colors.red,
            size: 60,
          ),
          SizedBox(
            height: 10,
          ),
          Text(text),
          SizedBox(
            height: 10,
          ),
          MaterialButton(
            color: Theme.of(context).primaryColor,
            onPressed: onPressed,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Rrload',
                  style: TextStyle(color: Colors.white),
                ),
                Icon(
                  Icons.replay_10,
                  color: Colors.white,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
