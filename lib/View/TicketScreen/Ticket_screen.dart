import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Column(spacing: 10,mainAxisAlignment: .center,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
  Image.asset('asset/tick.png'),
  
  Text("Booking Successful", style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700),)
  ,Text("for avengers", style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700),),
    Image.asset('asset/ticket.png')

],),
    );
  }
}
