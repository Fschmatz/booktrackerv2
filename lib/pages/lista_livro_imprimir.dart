import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../class/livro.dart';
import '../enum/situacao_livro.dart';
import '../main.dart';
import '../redux/selectors.dart';
import '../service/livro_service.dart';
import '../util/toast_utils.dart';

class ListaLivroImprimir extends StatefulWidget {
  final bool onlyLidos;
  final String? ano;

  const ListaLivroImprimir({Key? key, required this.onlyLidos, this.ano}) : super(key: key);

  @override
  State<ListaLivroImprimir> createState() => _ListaLivroImprimirState();
}

class _ListaLivroImprimirState extends State<ListaLivroImprimir> {
  bool _loading = true;
  String _listaFormatada = '';

  @override
  void initState() {
    super.initState();

    _loadLivros();
  }

  Future<void> _loadLivros() async {
    List<Livro> livrosLendo = [];
    List<Livro> livrosParaLer = [];
    List<Livro> livrosLidos = [];

    if (widget.ano != null) {
      livrosLidos = await LivroService().queryLivrosLidosByAno(widget.ano!);
    } else {
      await LivroService().loadAllLivrosParaEstatisticas();

      livrosLidos = selectListLivroByPaginaAtual(store.state, SituacaoLivro.LIDO);
    }

    if (!widget.onlyLidos) {
      livrosLendo = selectListLivroByPaginaAtual(store.state, SituacaoLivro.LENDO);
      livrosParaLer = selectListLivroByPaginaAtual(store.state, SituacaoLivro.PARA_LER);
    }

    final texto = _gerarTextoFormatado(
      livrosLendo: livrosLendo,
      livrosParaLer: livrosParaLer,
      livrosLidos: livrosLidos,
    );

    if (mounted) {
      setState(() {
        _listaFormatada = texto;
        _loading = false;
      });
    }
  }

  String _gerarTextoFormatado({
    required List<Livro> livrosLendo,
    required List<Livro> livrosParaLer,
    required List<Livro> livrosLidos,
  }) {
    final buffer = StringBuffer();

    if (!widget.onlyLidos) {
      _adicionarSecao(buffer, 'Lendo', livrosLendo);
      _adicionarSecao(buffer, 'Para Ler', livrosParaLer);
    }

    final tituloLidos = widget.ano != null ? 'Lidos em ${widget.ano}' : 'Lidos';

    _adicionarSecao(
      buffer,
      tituloLidos,
      livrosLidos,
      incluirData: widget.ano != null,
    );

    return buffer.toString().trim();
  }

  void _adicionarSecao(
    StringBuffer buffer,
    String titulo,
    List<Livro> livros, {
    bool incluirData = false,
  }) {
    if (livros.isEmpty) return;

    final qtdLivros = livros.length;
    final labelLivros = qtdLivros == 1 ? '1 livro' : '$qtdLivros livros';
    final totalPaginas = livros.fold<int>(0, (sum, l) => sum + (l.numPaginas ?? 0));
    final labelPaginas = totalPaginas == 1 ? '1 página' : '${totalPaginas} páginas';

    if (buffer.isNotEmpty) {
      buffer.write('\n');
    }

    buffer.writeln('# $titulo ($labelLivros • $labelPaginas)');

    for (final livro in livros) {
      buffer.writeln(_formatarLinhaLivro(livro, incluirData: incluirData));
    }
  }

  String _formatarLinhaLivro(Livro livro, {bool incluirData = false}) {
    final partesInfo = <String>[];

    if (incluirData) {
      final dataFormatada = livro.finalizadoEm;

      if (dataFormatada != null && dataFormatada.isNotEmpty) {
        partesInfo.add(dataFormatada);
      }
    }

    if (livro.numPaginas != null && livro.numPaginas! > 0) {
      partesInfo.add('${livro.numPaginas!}p');
    }

    if (partesInfo.isNotEmpty) {
      return '- ${livro.nome} (${partesInfo.join(', ')})';
    }

    return '- ${livro.nome}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ano != null ? '${widget.ano}' : 'Lista'),
        actions: [
          TextButton(
            child: const Text('Copiar'),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _listaFormatada));
              ToastUtils.show('Lista copiada!');
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 75),
              children: [
                SelectableText(
                  _listaFormatada.isEmpty ? 'Nenhum livro encontrado.' : _listaFormatada,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
    );
  }
}
