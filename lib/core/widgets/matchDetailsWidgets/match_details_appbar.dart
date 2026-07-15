import 'package:flutter/material.dart';

class MatchDetailsAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MatchDetailsAppbar({super.key, required this.title});
    final String title;

 
  
  @override
  Size get preferredSize =>  Size.fromHeight(60);

   @override
  Widget build(BuildContext context) {
    return   Container(
      width: double.infinity,
      height: 250,
      decoration: const BoxDecoration(image: DecorationImage(image: AssetImage("assets/images/england-premier-league-logo.png",),opacity: 0.3),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF3D0A4A),
            Color(0xFF6E1E72),
          ],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -50,
            right: -30,
            child: Opacity(
              opacity: 0.12,
            
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleIconButton(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  const Text(
                    'Premier League',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _CircleIconButton(
                    icon: Icons.more_vert,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});
 
  final IconData icon;
  final VoidCallback onTap;
 
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.15),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}