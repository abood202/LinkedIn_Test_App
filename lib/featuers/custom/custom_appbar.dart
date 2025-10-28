import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
class CustomAppbar extends StatelessWidget  {
  const CustomAppbar({super.key, this.onPressed});
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.notifications_none,size: 35,),
          SizedBox(width: 10,),
          Icon(Icons.message_outlined,size: 30,),
          SizedBox(width: 10,),
          Icon(Icons.shopping_bag_outlined,size: 30,),
          SizedBox(width: 10,),
          Icon(Icons.people_alt_outlined,size: 30,),
          SizedBox(width: 10,),
          Icon(Icons.home_outlined,size: 30,),
          SizedBox(width: 10,),
          Icon(Icons.search,size: 30,),
          SizedBox(width: 10,),
          IconButton(
            onPressed: onPressed,
            icon: Icon(Ionicons.logo_linkedin,
              size: 30,
              color: Colors.blue.shade800,
            ),
          ),
        ],
      );
  }
}
