import 'package:booktrackerv2/util/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

import '../class/livro.dart';
import '../enum/situacao_livro.dart';
import '../service/livro_service.dart';
import '../util/utils_functions.dart';
import '../widgets/livro_form.dart';

class NovoLivro extends StatefulWidget {
  NovoLivro({
    Key? key,
  }) : super(key: key);

  @override
  State<NovoLivro> createState() => _NovoLivroState();
}

class _NovoLivroState extends State<NovoLivro> {
  BorderRadius _capaBorder = BorderRadius.circular(12);
  int _situacaoLivroSelecionado = 1;
  TextEditingController _controllerNomeLivro = TextEditingController();
  TextEditingController _controllerPaginas = TextEditingController();
  TextEditingController _controllerAutor = TextEditingController();
  TextEditingController _controllerObservacao = TextEditingController();
  TextEditingController _controllerKeywords = TextEditingController();
  bool _nomeValido = true;
  final _imagePicker = ImagePicker();
  Uint8List? _capa;

  pickGallery() async {
    final pickedFile = await _imagePicker.pickImage(source: ImageSource.gallery);
    Uint8List? compressedFile = await FlutterImageCompress.compressWithFile(pickedFile!.path, quality: 90, minWidth: 325, minHeight: 475);

    if (compressedFile == null) {
      return 0;
    } else {
      setState(() {
        _capa = compressedFile;
      });
    }
  }

  void _inserir() async {
    final String dataAtual = UtilsFunctions.getDataAtualAsString();
    Livro novoLivro = Livro(
      nome: _controllerNomeLivro.text,
      numPaginas: _controllerPaginas.text.isEmpty ? 0 : int.parse(_controllerPaginas.text),
      autor: _controllerAutor.text,
      situacaoLivro: _situacaoLivroSelecionado,
      capa: _capa,
      criadoEm: dataAtual,
      lendoEm: _situacaoLivroSelecionado == SituacaoLivro.LENDO.id ? dataAtual : "",
      finalizadoEm: _situacaoLivroSelecionado == SituacaoLivro.LIDO.id ? dataAtual : "",
      observacao: _controllerObservacao.text,
      keywords: _controllerKeywords.text,
    );

    await LivroService().inserir(novoLivro);
    ToastUtils.show("Livro adicionado com sucesso!");
  }

  bool validarTextFields() {
    if (_controllerNomeLivro.text.isEmpty) {
      _nomeValido = false;
      return false;
    }
    return true;
  }

  void removerCapa() {
    setState(() {
      _capa = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Livro'),
      ),
      body: LivroForm(
        capa: _capa,
        capaBorder: _capaBorder,
        onPickCapa: pickGallery,
        onRemoveCapa: removerCapa,
        situacaoSelecionada: _situacaoLivroSelecionado,
        onSituacaoChanged: (v) => setState(() => _situacaoLivroSelecionado = v),
        nomeController: _controllerNomeLivro,
        autorController: _controllerAutor,
        paginasController: _controllerPaginas,
        observacaoController: _controllerObservacao,
        keywordsController: _controllerKeywords,
        nomeValido: _nomeValido,
        onSalvar: () {
          if (validarTextFields()) {
            _inserir();
            Navigator.pop(context);
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (validarTextFields()) {
            _inserir();
            Navigator.pop(context);
          }
        },
        icon: const Icon(Icons.save_outlined),
        label: const Text('Salvar'),
      ),
    );
  }
}
