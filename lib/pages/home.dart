import 'package:animations/animations.dart';
import 'package:booktrackerv2/pages/estatisticas.dart';
import 'package:booktrackerv2/pages/lista_livro_home.dart';
import 'package:booktrackerv2/util/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:m3e_buttons/m3e_buttons.dart';

import '../enum/situacao_livro.dart';
import '../main.dart';
import '../redux/actions.dart';
import '../redux/build_context_extension.dart';
import '../redux/selectors.dart';
import 'historico.dart';
import 'novo_livro.dart';
import 'settings.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<SituacaoLivro> _activeDestinations = const [
    SituacaoLivro.LENDO,
    SituacaoLivro.PARA_LER,
    SituacaoLivro.LIDO,
  ];

  void _executeOnDestinationSelected(BuildContext context, SituacaoLivro selectedDestination) async {
    await store.dispatch(ChangeTabAction(selectedDestination));
    await store.dispatch(LoadListLivroAction(selectedDestination));
  }

  @override
  Widget build(BuildContext context) {
    final currentDestination = context.select((state) => selectCurrentTab(state));
    final currentTabIndex = _activeDestinations.indexOf(currentDestination);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.appNameHomePage),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_outlined),
            tooltip: "Mais opções",
            onSelected: (value) {
              if (value == 'adicionar') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => NovoLivro(),
                  ),
                );
              } else if (value == 'historico') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => const Historico(),
                  ),
                );
              } else if (value == 'estatisticas') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => const Estatisticas(),
                  ),
                );
              } else if (value == 'configuracoes') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => Configs(),
                  ),
                );
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'adicionar',
                child: Row(
                  children: [
                    Icon(Icons.add_outlined),
                    SizedBox(width: 12),
                    Text('Adicionar Livro'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'historico',
                child: Row(
                  children: [
                    Icon(Icons.history_outlined),
                    SizedBox(width: 12),
                    Text('Histórico'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'estatisticas',
                child: Row(
                  children: [
                    Icon(Icons.leaderboard_outlined),
                    SizedBox(width: 12),
                    Text('Estatísticas'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'configuracoes',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined),
                    SizedBox(width: 12),
                    Text('Configurações'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: M3EToggleButtonGroup(
              type: M3EButtonGroupType.connected,
              selectedIndex: currentTabIndex >= 0 ? currentTabIndex : 0,
              onSelectedIndexChanged: (index) {
                if (index != null && index != currentTabIndex && index < _activeDestinations.length) {
                  _executeOnDestinationSelected(context, _activeDestinations[index]);
                }
              },
              actions: _activeDestinations.map((dest) {
                return M3EToggleButtonGroupAction(
                  label: Text(dest.nome),
                  icon: Icon(dest.icon),
                  checkedIcon: Icon(dest.selectedIcon),
                  semanticLabel: dest.nome,
                );
              }).toList(),
            ),
          ),
          PageTransitionSwitcher(
            duration: const Duration(milliseconds: 450),
            transitionBuilder: (child, animation, secondaryAnimation) => SharedAxisTransition(
              animation: animation,
              secondaryAnimation: secondaryAnimation,
              transitionType: SharedAxisTransitionType.horizontal,
              fillColor: Colors.transparent,
              child: child,
            ),
            layoutBuilder: (List<Widget> entries) {
              return Stack(
                alignment: Alignment.topCenter,
                children: entries,
              );
            },
            child: ListaLivroHome(
              key: ValueKey(currentDestination.id),
              situacaoLivro: currentDestination,
            ),
          ),
        ],
      ),
    );
  }
}
