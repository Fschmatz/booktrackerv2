class AppConstants {
  // APP PARAMETERS
  static const String useHomeGridAppParameter = "useHomeGrid";
  static const String lastBackupDateAppParameter = "lastBackupDate";
  static const String showResumePageCardAppParameter = "showResumePageCard";
  static const String expandResumePageCardAppParameter = "expandResumePageCard";
  static const String gridSizeAppParameter = "gridSize";
  static const String showPagesOnGridCoverAppParameter = "showPagesOnGridCover";

  // VARIOS
  static const double cardGridBorderRadius = 16;
  static const double cardListBorderRadius = 16;
  static const double cardResumoBorderRadius = 16;
  static const Map<int, double> mapGridSizeOptions = {
    2: 0.685,
    3: 0.66,
    4: 0.645,
    5: 0.625,
  };

  // STRINGS
  static const String versaoApp = "7.2.0";
  static const String nomeApp = "BookTracker Fschmatz";
  static const String appNameHomePage = "BookTracker";
  static const String repositoryLink = "https://github.com/Fschmatz/booktrackerv2";
  static const String backupFileName = "booktracker_backup";

  static const String changelogUltimaVersao = '''
$versaoApp
- Chip de páginas
- Observações para o livro
- Keywords para o livro
- Ajustes de interface
''';

  static const String changelogsAntigos = '''
7.1.6
- Card de resumo
- Página do histórico
- Ajustes de interface
- Opções de colunas para o grid 
- Fixes  
  
7.0.3
- Material Expressive
- Flutter 3.44 
- Alterações no Async Redux
- Nova lógica de backup
- Fixes

6.1.2
- Opção de grid para a home 
- Mudanças na UI 
- Fixes

6.0.10
- Async Redux
- Flutter 3.38
- Novo ícone 
- Mudanças na UI 
- Fixes

5.7.2
- Monet
- Backup 
- Flutter 3.19
- Mudanças na UI 
- Fixes

5.6.2
- Mudanças na UI 
- Fixes
- Lista livros
- Flutter 3.7

5.5.2
- Mudanças na UI 
- Animations
- Fixes
- Flutter 3

5.4.3
- Tema padrão do sistema
- Imprimir lista de livros lidos
- Fix da animação ao muda itens da lista
- Fixes

5.3.2
- Material 3 navbar
- Botão deletar lidos
- Hide appbar
- Fixes

5.2.2
- Lints
- Fixes
- Mudanças no tema

5.1.2
- Nova página new/edit
- Página de estatísticas alterada
- Fix estatísticas null
- Fixes

5.0.0
- Nova home
- Flutter 2.0
- Página de estatísticas

4.5.0
- Animações alteradas
- Alterações ui

4.4.4
- Removidos cards da home
- Small fix
- Nova página configs

4.3.2
- Aumentado tamanho da capa
- Add borda na capa
- Alterações tema

4.2.4
- Novo tema
- Melhorias de desempenho
- Alterações ui

4.1.2
- Fadetransition
- Melhorias de desempenho

4.0.2
- Animation fixes

4.0.1
- Correções

4.0.0
- Nova ui
- Página para ler
- Página lendo
- Página lidos

3.0.1
- Correções
- Add list animation

2.8
- Correções
- Order by name

2.7b
- Add image resizer
- Correções

2.6
- Corrigido erro provider
- Corrigido erro theme

2.5
- Correções
- Popup remover capa

2.4
- Alterações de design
- Correções

2.3
- Correções

2.2
- Corrigidas imagens piscando com setstate

2.1
- Correções
- Opção para sempre exibir lidos

2.0
- Salvando imagens no db
- Edição com imagem
- Correções

1.9 
- Correções
- Dialog de confirmação para deletar

1.8 
- Problema do sdk resolvido (aparentemente)

1.7 
- Criado novo projeto, para tentar resolver o problema do sdk
  
1.6
- Procurando o erro das permissões (que inferno!!)

1.5
- Caminhão de correções  

1.4
- Atualizar livro
- Popmenu verificando lido/não lido

1.3
- Alterações home
- Corrigido efeito do inkwell
- Correções

1.2
- Popmenu nos livros
- Marcar lido/não lido
- Excluir
- Correções
  
1.1
- Tema sendo passado pro card
- Correções
  
1.0
- Novos cards, removidos listtiles
- Correções

0.9
- DB funcional
- Salvar livro funcional

0.8
- Correções

0.7
- Save alterado para fullscreendialog
- Correções

0.6
- Save como bottomsheet
- Correções

0.5
- Add animatedswitcher

0.4
- Iniciado db

0.3
- Adicionado lidos

0.2
- Correções

0.1
- Inicio do projeto                
                            
                        
                               
      (ಠ‿ಠ)/_/  
      ''';
}
