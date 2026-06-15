import 'package:flutter/material.dart';
import 'package:news_flutter/src/pages/tab1_page.dart';
import 'package:news_flutter/src/pages/tab2_page.dart';
import 'package:news_flutter/src/services/news_service.dart';
import 'package:provider/provider.dart';

class TabsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => new _NavegacionModel(),
        child: Scaffold(body: _Paginas(), bottomNavigationBar: _Navegacion()));
  }
}

class _Paginas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);

    return PageView(
      controller: navegacionModel.pageController,
      // physics: BouncingScrollPhysics(),
      physics: NeverScrollableScrollPhysics(), // deactivates horizontal scroll
      children: <Widget>[
        Tab1Page(),

        // Container(
        // color: Colors.red,
        // ),
        Tab2Page()
        // Container(
        //   color: Colors.green,
        // )
      ],
    );
  }
}

class _Navegacion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // se obtiene el provider de algún lugar del context...
    final navegacionModel = Provider.of<_NavegacionModel>(context);
    // final newsService = Provider.of<NewsService>(context); //debe disparar la creaciń de la clase, y se podrá ver en consola si existe algún log
    // NAVEGACIÓN
    return BottomNavigationBar(
        onTap: (i) => navegacionModel.paginaActual = i,
        currentIndex: navegacionModel.paginaActual,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.ac_unit_sharp), label: 'Para Mi'),
          BottomNavigationBarItem(
              icon: Icon(Icons.public), label: 'Encabezados'),
        ]);
  }
}

// Para implementación de Provider como manejador de estado
// estructura de modelo de provider básico
class _NavegacionModel with ChangeNotifier {
  int _paginaActual = 0;

  // para navegación
  PageController _pageController = new PageController(initialPage: 0);

  // se expone esta propiedrad, y retorna la página actual
  // nada de mágico
  int get paginaActual => this._paginaActual;

  set paginaActual(int valor) {
    this._paginaActual = valor;

    // permite la navegación
    _pageController.animateToPage(valor,
        duration: Duration(milliseconds: 250), curve: Curves.easeInCubic);

    /// Se puede disparar aquí un procediimento para informar del cambio, se implementa ChangeNotifier
    notifyListeners();
    // Ahorra trabajar con future builders, stream builders u otras cosas para notificar el estado a otro componente hijo
  }

  PageController get pageController => this._pageController;
}
