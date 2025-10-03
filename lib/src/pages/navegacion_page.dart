import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class NavegacionPage extends StatelessWidget {
  const NavegacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _NotificationModel(),
      child: Scaffold(
        
         appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Text('Notifications Page', style: TextStyle( color: Colors.white )),
         ),
      
         floatingActionButton: BotonFlotante(),
      
         bottomNavigationBar: BottomNavigation(),
        
      ),
    );
  }
}

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {

    final int numero = Provider.of<_NotificationModel>(context).numero;

    return BottomNavigationBar(
      currentIndex: 0,
      items: [

        BottomNavigationBarItem(
          label: 'Bone',
          icon: FaIcon(
            FontAwesomeIcons.bone
          )
        ),

        BottomNavigationBarItem(
          label: 'Notifications',
          icon: Stack(
            children: <Widget>[
              FaIcon(
                FontAwesomeIcons.bell
              ),
              Positioned(
                top: 0,
                right: 0.0,
                child: BounceInDown(
                  from: 10,
                  animate: ( numero > 0 ) ? true : false,
                  child: Bounce(
                    from: 10,
                    controller: (controller) => Provider.of<_NotificationModel>(context).bounceController = controller,
                    child: Container(
                      alignment: Alignment.center,
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle
                      ),
                      child: Text('$numero', style: TextStyle( color: Colors.white, fontSize: 7 )),
                    ),
                  ),
                ),
                /* child: Icon(
                  Icons.brightness_1,
                  size: 8,
                  color: Colors.redAccent,
                ), */
              )
            ], 
          )
        ),

        BottomNavigationBarItem(
          label: 'My cat',
          icon: FaIcon(
            FontAwesomeIcons.cat
          )
        ),

      ],
    );
  }
}

class BotonFlotante extends StatelessWidget {
  const BotonFlotante({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        // Usa listen: false en TODOS los Provider.of aquí
        final notificationModel =
            Provider.of<_NotificationModel>(context, listen: false);

        int numero = notificationModel.numero;
        numero++;

        notificationModel.numero = numero;

        if (numero >= 2) {
          final controller = notificationModel.bounceController;
          controller.forward(from: 0.0);
        }

      },
      backgroundColor: Colors.pink,
      child: FaIcon(
        FontAwesomeIcons.play,
        color: Colors.white,
      ),
    );
  }
}

class _NotificationModel extends ChangeNotifier {
  int _numero = 0;
  late AnimationController _bounceController;

  int get numero => _numero;

  set numero ( int valor ){
    _numero = valor;
    notifyListeners();
  }

  AnimationController get bounceController => _bounceController;

  set bounceController( AnimationController controller ){
    _bounceController = controller;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

}